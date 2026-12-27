# Usage:
#   S=OpenSCAD/reflow-enclosure-compact-v14_0-x1c.scad
#   for p in bottom lid front_panel display_test_coupon oven_socket_coupon iec_test_coupon kp200_test_coupon iec_trim_plate drok_meter_coupon pilot_hole_coupon heatsink_bar side_clamp wago_bar ct_jaw ct_bar lead_clamp retainers; do
#     openscad -o OUT/$p.stl -D "part=\"$p\"" $S > OUT/$p.log 2>&1; done
#   grep -h "KO|" OUT/bottom.log | sed "s/ECHO: //" > OUT/keepouts.txt
#   python3 tools/verify_enclosure.py OUT $S [CROW_STEP_PARTS_DIR]
# CROW_STEP_PARTS_DIR (optional): one STL per solid of RockBase's
# "3D_NM-CYD-C5-3D.step" (github.com/RockBase-lab/NM-CYD-C5, Documention/2-sch),
# named sNNN.stl in STEP order (see tools/step_parts.py). Enables check 5
# (real board vs printed parts). v13.3: was Elecrow's CrowPanel STEP.
# Needs: trimesh, numpy, scipy, manifold3d, shapely, rtree, networkx.
"""Verification for the enclosure.

Checks, all on freshly rendered meshes:
  1. Mesh health: weld, watertight, consistent winding, bed fit (X1C 256 x 256).
  2. Supports: every downward surface steeper than 45 degrees above the bed,
     per part in print orientation. Flat ceilings (bridges) and sloped faces
     are clustered separately, so a flat roof that joins a chamfer is still
     reported as a bridge with its span.
  2b. Slicer warning: Bambu Studio's "floating cantilever" rule, re-implemented
     from its source (TreeSupport::detect_overhangs), run on 0.2 mm slices.
  3. Interference: shell, installed lid and installed front panel vs every
     component keepout box and vs each other; keepout-vs-keepout overlaps.
  3b. Retention: every component must be screwed, clipped or captive with the
     lid off; the add-on-held ones are pushed 3 mm each way on the model.
  4. Probe rays: straight rigid probes through every lid outlet slot, front
     intake slot, the USB-C slot and the thermocouple hole; the first thing
     each ray hits must not be a live part.
  5. (optional) RockBase's NM-CYD-C5 STEP board, placed by the SCAD transform, vs the
     printed parts.
"""
import re, sys, glob, itertools, math, warnings
import numpy as np
import trimesh
from shapely.geometry import Polygon, MultiPolygon, Point
from shapely.ops import unary_union

D = sys.argv[1]
SRC = open(sys.argv[2]).read()
STEP_DIR = sys.argv[3] if len(sys.argv) > 3 else None

# The six loose clamps (print files), and the same parts installed in one mesh
ADDONS = ["heatsink_bar", "side_clamp", "wago_bar", "ct_jaw", "ct_bar", "lead_clamp"]

log = open(f"{D}/bottom.log").read()
m = re.search(r"Box: ([\d.]+) x ([\d.]+) x ([\d.]+) mm; shell ([\d.]+)", log)
BOX_W, BOX_D, BOX_H, SHELL_H = map(float, m.groups())
m = re.search(r"CrowPanel centre X/Z ([\d.]+)/([\d.]+);.*PCB front Y ([\d.]+)", log)
CROW_CX, CROW_CZ, PCB_FRONT_Y = map(float, m.groups())


def param(name):
    return float(re.search(rf"^{name}\s*=\s*([-0-9.]+)", SRC, re.M).group(1))


WALL, FLOOR, LID_T, FP_T = param("wall_t"), param("floor_t"), param("lid_t"), param("fp_t")
FP_IN = BOX_D - FP_T


def load(name):
    m = trimesh.load(f"{D}/{name}.stl")
    m.merge_vertices()
    return m


def box(lo, hi):
    lo, hi = np.array(lo, float), np.array(hi, float)
    b = trimesh.creation.box(extents=hi - lo)
    b.apply_translation((lo + hi) / 2)
    return b


def inter_vol(a, b):
    r = trimesh.boolean.intersection([a, b])
    return 0.0 if r is None or r.is_empty else float(r.volume)


# ---------------------------------------------------------------- 1 + 2
parts = ["bottom", "lid", "front_panel", "display_test_coupon", "oven_socket_coupon",
         "iec_test_coupon", "kp200_test_coupon", "iec_trim_plate", "drok_meter_coupon", "pilot_hole_coupon"] + ADDONS
print(f"Box {BOX_W} x {BOX_D} x {BOX_H}, shell {SHELL_H}")
print("== 1. Mesh health and bed fit ==")
ok1 = True
meshes = {}
for p in parts:
    mm = load(p)
    meshes[p] = mm
    fit = mm.extents[0] <= 256 and mm.extents[1] <= 256 and mm.extents[2] <= 256
    good = mm.is_watertight and mm.is_winding_consistent and fit
    ok1 &= good
    print(f"{p:22s} extents {np.round(mm.extents, 2).tolist()} watertight {mm.is_watertight} "
          f"winding {mm.is_winding_consistent} bed-fit {fit} -> {'PASS' if good else 'FAIL'}")
print(f"-> {'PASS' if ok1 else 'FAIL'}")

print("\n== 2. Downward surfaces in print orientation (above z 0.3) ==")
for p in parts:
    mm = meshes[p]
    z0 = mm.bounds[0][2]
    nz = mm.face_normals[:, 2]
    cz = mm.triangles_center[:, 2] - z0
    idx = np.where((nz < -0.7072) & (cz > 0.3))[0]
    idx45 = np.where((nz <= -0.7070) & (nz >= -0.7072) & (cz > 0.3))[0]
    if len(idx) == 0:
        print(f"{p:22s} none steeper than 45 deg ({len(idx45)} faces at exactly 45 deg)")
        continue
    rows = []
    for flat, sel in ((True, idx[nz[idx] < -0.99]), (False, idx[nz[idx] >= -0.99])):
        if len(sel) == 0:
            continue
        for c in mm.submesh([sel], append=True).split(only_watertight=False):
            if c.area < 1.0:
                continue
            b = c.bounds
            ext = b[1] - b[0]
            rows.append((b, ext, flat, min(ext[0], ext[1]), c.area))
    worst_bridge = max([max(r[1][0], r[1][1]) for r in rows if r[2]], default=0)
    steep = [r for r in rows if not r[2]]
    print(f"{p:22s} {len(rows)} regions; largest flat-bridge region dimension {worst_bridge:.1f} mm; "
          f"{len(steep)} non-flat regions steeper than 45 deg; {len(idx45)} faces at exactly 45 deg")
    for b, ext, flat, span, area in rows:
        o = mm.bounds[0]
        print(f"    {'bridge' if flat else 'STEEP':6s} x {b[0][0]-o[0]:.1f}-{b[1][0]-o[0]:.1f} "
              f"y {b[0][1]-o[1]:.1f}-{b[1][1]-o[1]:.1f} z {b[0][2]-o[2]:.1f}  size {ext[0]:.1f} x {ext[1]:.1f}  area {area:.0f} mm2")

# ---------------------------------------------------------------- 2b
# Bambu Studio warns "floating cantilever" when supports are off and
# TreeSupport::detect_overhangs finds, on some layer, an overhang area
# (layer minus the layer below grown by layer_height / tan(30 deg)) that has
#   (a) an outline or a hole edge with no vertex over the layer below (grown by
#       one extrusion width): e.g. a screw hole through a bridged ceiling, or
#   (b) an outline vertex more than 3 mm from the supported rim,
# and the largest such distance is over 6 mm (PrintObject::is_support_necessary).
# Only the polygon VERTICES are tested, so a plain straight bridge edge passes.
def _slice(m, z):
    sec = m.section(plane_origin=[0, 0, z], plane_normal=[0, 0, 1])
    if sec is None:
        return MultiPolygon()
    p2d, T = sec.to_2D()
    out = []
    for poly in p2d.polygons_full:
        def tr(coords):
            a = np.asarray(coords)
            return (T @ np.c_[a, np.zeros(len(a)), np.ones(len(a))].T).T[:, :2]
        out.append(Polygon(tr(poly.exterior.coords), [tr(h.coords) for h in poly.interiors]))
    return unary_union(out)


def cantilever_scan(m, lh=0.2, thr_deg=30.0, ext_w=0.45):
    off = lh / math.tan(math.radians(thr_deg))
    z0 = m.bounds[0][2]
    found, lower = [], None
    for i in range(int(round(m.extents[2] / lh))):
        cur = _slice(m, z0 + (i + 0.5) * lh)
        if lower is not None and not cur.is_empty and not lower.is_empty:
            over = cur.difference(lower.buffer(off, join_style=2))
            thresh = lower.buffer(ext_w, join_style=2)
            rim = lower.buffer(max(ext_w, off) + 0.1, join_style=2)
            for g in (over.geoms if hasattr(over, "geoms") else [over]):
                if g.geom_type != "Polygon" or g.area < 1e-3:
                    continue
                g = g.simplify(0.001)          # Clipper drops collinear vertices
                hit = None
                for k, ring in enumerate([g.exterior] + list(g.interiors)):
                    pts = [Point(c) for c in ring.coords]
                    if not any(thresh.contains(q) for q in pts):
                        hit = ("outline" if k == 0 else "hole edge") + " in mid-air", max(thresh.distance(q) for q in pts)
                        break
                if hit is None:
                    base = g.intersection(rim)
                    if base.is_empty:
                        continue
                    d = max(base.distance(Point(c)) for c in g.exterior.coords)
                    if d > 3:
                        hit = "edge far from support", d
                if hit:
                    found.append((i * lh, g.bounds, hit[0], hit[1]))
        lower = cur
    return found


print("\n== 2b. Bambu Studio 'floating cantilever' rule (0.2 mm layers, supports off) ==")
ok2b = True
with warnings.catch_warnings():
    warnings.simplefilter("ignore")
    for p in parts:
        mm = meshes[p]
        found = cantilever_scan(mm)
        worst = max([f[3] for f in found], default=0.0)
        warn = worst > 6.0
        ok2b &= not warn
        print(f"{p:22s} {len(found)} flagged area(s); largest distance {worst:.1f} mm -> "
              f"{'slicer WARNS' if warn else 'no slicer warning'}")
        o = mm.bounds[0]
        for z, b, why, d in found:
            if d > 3:
                print(f"    z {z:.1f}  x {b[0]-o[0]:.1f}-{b[2]-o[0]:.1f} y {b[1]-o[1]:.1f}-{b[3]-o[1]:.1f}  {why}, {d:.1f} mm")
print(f"-> {'PASS' if ok2b else 'FAIL'}")

# ---------------------------------------------------------------- 3
print("\n== 3. Interference (installed orientation) ==")
ko = {}
for line in open(f"{D}/keepouts.txt"):
    f = line.strip().strip('"').split("|")
    ko[f[1]] = (list(map(float, f[2:5])), list(map(float, f[5:8])))
shell = meshes["bottom"]
lid = meshes["lid"].copy()
T = trimesh.transformations.rotation_matrix(np.pi, [1, 0, 0])
T[:3, 3] = [0, BOX_D, BOX_H]
lid.apply_transform(T)                 # translate([0, box_d, box_h]) rotate([180, 0, 0])
panel = meshes["front_panel"].copy()
T = trimesh.transformations.rotation_matrix(np.pi / 2, [1, 0, 0])
T[:3, 3] = [0, BOX_D, 0]
panel.apply_transform(T)               # translate([0, box_d, 0]) rotate([90, 0, 0])
print(f"installed lid   bounds {np.round(lid.bounds, 2).tolist()}")
print(f"installed panel bounds {np.round(panel.bounds, 2).tolist()}")
solids = {"shell": shell, "lid": lid, "panel": panel, "retainers": load("retainers")}
fail3 = 0
for (an, a), (bn, b) in itertools.combinations(solids.items(), 2):
    v = inter_vol(a, b)
    flag = v > 0.05
    fail3 += flag
    print(f"{an:5s} vs {bn:5s}: {v:9.3f} mm3 {'FAIL' if flag else 'ok'}")
for k, (lo, hi) in ko.items():
    b = box(lo, hi)
    vols = {sn: inter_vol(b, s) for sn, s in solids.items()}
    bad = [sn for sn, v in vols.items() if v > 0.05]
    fail3 += len(bad)
    print(f"{k:22s} " + "  ".join(f"{sn} {v:8.3f}" for sn, v in vols.items()) + f"  {'FAIL ' + ','.join(bad) if bad else 'ok'}")
print("keepout vs keepout (positive-volume overlaps only):")
for (a, (la, ha)), (b_, (lb, hb)) in itertools.combinations(ko.items(), 2):
    ov = np.minimum(ha, hb) - np.maximum(la, lb)
    if np.all(ov > 1e-6):
        fail3 += 1
        print(f"   FAIL {a} x {b_}: overlap {float(np.prod(ov)):.1f} mm3")
print(f"-> {'PASS' if fail3 == 0 else 'FAIL'} ({fail3} problems)")

# ---------------------------------------------------------------- 3b
print("\n== 3b. Retention: what holds each part, with the lid OFF ==")
# Every component needs an entry. "tie", "loose", "lid-held" or a missing entry
# fails. Parts marked "moved" are also tested on the model: their box is pushed
# 3 mm in all six directions, and something printed or screwed must stop it.
RETENTION = {
    "display board":  ("screw", "4 x M3x6 into the front panel's standoffs", None),
    "heatsink":       ("screw", "bar over its front edge, 2 x M3x10 into the front posts", "heatsink"),
    "SSR":            ("screw", "its own screws into the heatsink", None),
    "KP200":          ("screw", "2 screws into the lid's bosses", None),
    "Shelly":         ("screw", "side clamp, 1 x M3x10", "shelly"),
    "DROK meter":     ("clip", "its own snap clips in the lid cutout", None),
    "inlet":          ("clip", "its own snap clips in the rear wall", None),
    "oven socket":    ("clip", "its own snap clips in the side wall", None),
    "5 V module":     ("screw", "side clamp, the same M3x10", "psu_5v"),
    "MAX6675":        ("screw", "M3x6 through its hole into the pedestal", "max6675"),
    "Wago 415 (1)":   ("screw", "bay + bar, 1 x M3x10 for all four", "wago_415_1"),
    "Wago 415 (2)":   ("screw", "bay + bar", "wago_415_2"),
    "Wago 415 (3)":   ("screw", "bay + bar", "wago_415_3"),
    "Wago 413":       ("screw", "bay + bar", "wago_413"),
    "meter CT":       ("screw", "bar through its window, 2 x M3x16; jaw 1 x M3x10", "ct"),
}
held = trimesh.boolean.union([shell, panel, solids["retainers"]])
bx0, bx1 = ko["max6675"]                     # its board has a hole with a screw through it
hx, hz = param("ma_end_x") - param("ma_hole_from_end"), (bx0[2] + bx1[2]) / 2


def rod(d, y0, y1):
    c = trimesh.creation.cylinder(radius=d / 2, height=y1 - y0, sections=32)
    c.apply_transform(trimesh.transformations.rotation_matrix(np.pi / 2, [1, 0, 0]))
    c.apply_translation([hx, (y0 + y1) / 2, hz])
    return c


board = trimesh.boolean.difference([box(bx0, [bx1[0], bx0[1] + 1.6, bx1[2]]), rod(3.2, bx0[1] - 1, bx0[1] + 3)])
screw = trimesh.boolean.union([rod(2.9, bx0[1] - 4, bx0[1] + 1.7), rod(5.5, bx0[1] + 1.65, bx0[1] + 3.6)])
held = trimesh.boolean.union([held, screw])
# The CT as one body: its keepouts leave the window open, which is where the bar sits
ct_parts = [ko[k] for k in ("ct_lower", "ct_side_r", "ct_side_f", "ct_cap")]
ct_body = trimesh.boolean.union([box(np.array(lo) - 0.03, np.array(hi) + 0.03) for lo, hi in ct_parts])
ct_move = trimesh.boolean.union([box(np.array(lo) - [0, 0, 0.0], np.array(hi) + [0, 0, 0.03]) for lo, hi in ct_parts])   # clear of its seat by 0.02
fail3b = []
for name, (how, what, key) in RETENTION.items():
    bad = how not in ("screw", "clip", "captive")
    note = ""
    if key:
        free = []
        for ax, sg in itertools.product(range(3), (-1, 1)):
            d = np.zeros(3); d[ax] = 3.0 * sg
            b = board.copy() if key == "max6675" else ct_body.copy() if key == "ct" else box(*ko[key])
            b.apply_translation(d)
            if inter_vol(b, held) < 0.5:
                free.append("-+"[sg > 0] + "XYZ"[ax])
        note = "  stopped in all 6 directions" if not free else "  FREE toward " + " ".join(free)
        bad |= bool(free)
    if bad:
        fail3b.append(name)
    print(f"{name:14s} {how:8s} {what}{note}{'  FAIL' if bad else ''}")
# The CT's depth is not measured, so its jaw slides: check both ends of the slot
wt, jl = param("ct_x0"), param("ct_jaw_l")
for dep in (float(re.search(r"ct_dep_min = ([0-9.]+)", SRC).group(1)), float(re.search(r"ct_dep_max = ([0-9.]+)", SRC).group(1))):
    jaw = meshes["ct_jaw"].copy()
    jaw.apply_translation([wt + dep - jaw.bounds[0][0], 16 - jaw.bounds[0][1], param("ct_z0") - jaw.bounds[0][2]])
    others = trimesh.boolean.union([shell, box(*ko["inlet"]), box(*ko["drok_terminals"])])
    hit = inter_vol(jaw, others)
    lo, hi = np.array(ko["ct_lower"][0], float), np.array(ko["ct_cap"][1], float)      # CT of that depth, window ignored
    lo[2] += 0.02; hi[0] = wt + dep - 0.02; hi[2] = 24
    hit += inter_vol(box(lo, hi), shell) + inter_vol(box(lo, hi), jaw)
    print(f"CT jaw set for a {dep:.0f} mm deep CT: overlap with shell, inlet, meter terminals {hit:.2f} mm3{'  FAIL' if hit > 0.05 else '  ok'}")
    if hit > 0.05:
        fail3b.append(f"CT jaw at {dep:.0f} mm")
vol = sum(float(meshes[p].volume) for p in ADDONS)
overlap = vol - float(solids["retainers"].volume)
if abs(overlap) > 1.0:
    fail3b.append("clamps overlap each other")
print(f"clamps overlapping each other: {overlap:.2f} mm3")
print(f"-> {'PASS' if not fail3b else 'FAIL: ' + ', '.join(fail3b)}")

m_vent_x = float(re.search(r"Vent centre X/Y ([\d.]+)/", log).group(1))

# ---------------------------------------------------------------- 3c
print("\n== 3c. Assembly in order, straight down with the lid and front panel off; adjustment ranges ==")
fail3c = []


def way_in(name, m, waypoints, others=()):
    """Move m along straight legs of offsets, ending installed at 0,0,0."""
    obs = trimesh.boolean.union([shell, *others]) if others else shell
    pts = [np.array(waypoints[0], float)]
    for a, b in zip(waypoints, waypoints[1:]):
        n = max(2, int(np.ceil(np.abs(np.subtract(b, a)).max() / 0.75)) + 1)
        pts += [np.array(a) + (np.array(b) - np.array(a)) * t for t in np.linspace(0, 1, n)[1:]]
    worst, at = 0.0, None
    for d in pts:
        c = m.copy(); c.apply_translation(d)
        w = inter_vol(c, obs)
        if w > worst:
            worst, at = w, d.round(1).tolist()
    print(f"way in, {name}: worst overlap {worst:.2f} mm3" + (f"  FAIL at offset {at}" if worst > 0.1 else "  ok"))
    if worst > 0.1:
        fail3c.append("way in, " + name)


def installed(x, y, z):
    """The installed clamp whose bounds hold this point and are the smallest."""
    c = [b for b in solids["retainers"].split(only_watertight=False)
         if np.all(b.bounds[0] <= [x, y, z]) and np.all(b.bounds[1] >= [x, y, z])]
    return min(c, key=lambda b: np.prod(b.extents))


def kbox(k):
    return box(np.array(ko[k][0]) + 0.02, np.array(ko[k][1]) - 0.02)


hs = trimesh.boolean.union([kbox("heatsink"), box(np.array(ko["ssr"][0]) + 0.02, np.array(ko["ssr"][1]) + [0, 1, 0])])
shy, mod = kbox("shelly"), kbox("psu_5v")
wagos = trimesh.util.concatenate([kbox(k) for k in ("wago_415_1", "wago_415_2", "wago_415_3", "wago_413")])
hbar, clamp, wbar = installed(47, 132, 55), installed(130, 95, 30), installed(160, 30, 34)
jaw_, bar_, cap_ = installed(80, 30, 10), installed(60, 21, 30), installed(175, 111, 5)
socket = box(*ko["oven_socket"]); inlet = box(*ko["inlet"])
UP = [(0, 0, 80), (0, 0, 0)]
way_in("CT, jaw and bar", trimesh.util.concatenate([ct_move, jaw_, bar_]), UP, [socket, inlet])
way_in("four Wagos", wagos, UP, [inlet])
way_in("Wago bar", wbar, [(0, 2.2, 80), (0, 2.2, 0.3), (0, 0, 0.3), (0, 0, 0)], [wagos, inlet])
way_in("5 V module", mod, UP, [inlet])
way_in("Shelly", shy, UP, [mod])
way_in("5 V and Shelly clamp", clamp, UP, [mod, shy])
way_in("heatsink with SSR", hs, UP, [ct_move, bar_, jaw_])
way_in("heatsink bar", hbar, UP, [hs])
way_in("probe lead clamp", cap_, [(0, 0, 40), (0, 0, 0)])
# Service: each part comes out with every other part still in place
rest = {"heatsink with SSR": hs, "Shelly": shy, "5 V module": mod, "CT": ct_move, "Wagos": wagos}
for nm, own in (("heatsink with SSR", (hbar,)), ("Shelly", (clamp,)), ("5 V module", (clamp,)), ("CT", (bar_, jaw_)), ("Wagos", (wbar,))):
    others = [m for k, m in rest.items() if k != nm] + [m for m in (hbar, clamp, wbar, bar_, jaw_) if not any(m is q for q in own)]
    way_in(f"service, {nm} out alone", rest[nm], UP, others)
# Adjustment: what the part has to cover against what it does cover
hf = solids["retainers"]
i0 = m_vent_x - (int(param("intake_slot_count")) - 1) * param("intake_slot_gap") / 2
clear = 0
areas = []
for i in range(int(param("intake_slot_count"))):
    c = box([i0 + i * param("intake_slot_gap") - param("intake_slot_w") / 2, FP_IN - 9.5, FLOOR + 3],
            [i0 + i * param("intake_slot_gap") + param("intake_slot_w") / 2, FP_IN + FP_T, param("intake_z1")])
    sec = trimesh.boolean.intersection([c, hf])
    covered = 0.0
    if len(sec.faces):
        t = sec.triangles[sec.face_normals[:, 1] > 0.5]
        covered = unary_union([Polygon(q[:, [0, 2]]).buffer(0) for q in t]).area
    areas.append(1 - covered / (param("intake_slot_w") * (param("intake_z1") - FLOOR - 3)))
print("front intake slots, share left open in front of the heatsink: " + " ".join(f"{a * 100:.0f}%" for a in areas))
if min(areas) < 0.8:
    fail3c.append("intake slots covered")
lo, hi = ko["shelly_wires"]
over = inter_vol(box(lo, hi), hf) + inter_vol(box(lo, hi), shell)
print(f"Shelly wire entries (faces less the 3.4 mm solid ends, 12 mm out), clamp over them: {over:.2f} mm3{'  FAIL' if over > 0.05 else '  ok'}")
if over > 0.05:
    fail3c.append("Shelly terminals covered")
adj = [float(q) for q in re.search(r"ma_adj = \[([\d.]+), ([\d.]+)\]", SRC).groups()]
for dx in (-adj[0], 0, adj[1]):
    c = rod(2.95, bx0[1] - 4.5, bx0[1] - 0.05); c.apply_translation([dx, 0, 0])
    bite = inter_vol(c, shell)
    print(f"MAX6675 screw {dx:+.1f} mm from the estimated hole: thread bites {bite:.1f} mm3 of plastic{'  ok' if bite > 2 else '  FAIL'}")
    if bite <= 2:
        fail3c.append("MAX6675 slot")
print(f"-> {'PASS' if not fail3c else 'FAIL: ' + ', '.join(fail3c)}")

# ---------------------------------------------------------------- 3e
print("\n== 3e. One-sided clamps: largest and smallest published part, and can a part tilt out? ==")
fail3e = []
# [size at its largest], [at its smallest]; seated as in the keepout, against floor and stop
SPREAD = {"shelly": ([16.5, 37.5, 42.5], [15.5, 36.5, 41.5]), "psu_5v": ([46.2, 22.0, 25.9], [45.2, 21.0, 24.9]),
          "wago_415_1": ([18.8, 8.6, 30.0], [18.6, 8.3, 29.9]), "wago_413": ([18.8, 8.6, 18.7], [18.6, 8.3, 18.6])}
fixed = trimesh.boolean.union([shell, solids["retainers"]])
steps = [-0.6, -0.3, 0.0, 0.3, 0.6]
for k, (big, small) in SPREAD.items():
    lo, hi = np.array(ko[k][0]), np.array(ko[k][1])
    mid = (lo + hi) / 2
    fits = False
    for dx, dy in itertools.product(steps, steps):
        c = mid + [dx, dy, 0]
        b = box([c[0] - big[0] / 2, c[1] - big[1] / 2, lo[2] + 0.01], [c[0] + big[0] / 2, c[1] + big[1] / 2, lo[2] + big[2]])
        if inter_vol(b, fixed) < 0.05:
            fits = True; break
    s = np.array(small)
    b0 = box([mid[0] - s[0] / 2, mid[1] - s[1] / 2, lo[2] + 0.01], [mid[0] + s[0] / 2, mid[1] + s[1] / 2, lo[2] + s[2]])
    free = []
    for ax, sg in itertools.product(range(3), (-1, 1)):
        d = np.zeros(3); d[ax] = 3.0 * sg
        b = b0.copy(); b.apply_translation(d)
        if inter_vol(b, fixed) < 0.5:
            free.append("-+"[sg > 0] + "XYZ"[ax])
    ok = fits and not free
    print(f"{k:12s} largest {big} {'fits' if fits else 'DOES NOT FIT'}; smallest {small} " + ("held in all 6 directions" if not free else "FREE toward " + " ".join(free)) + ("" if ok else "  FAIL"))
    if not ok:
        fail3e.append(k)
for nm, k, axis, sg in (("5 V module, DC end up", "psu_5v", 1, 1), ("Shelly, top toward the rear", "shelly", 0, 1),
                        ("heatsink, SSR side up", "heatsink", 0, -1), ("heatsink, socket end up", "heatsink", 1, 1)):
    lo, hi = map(np.array, ko[k])
    body_ = box(lo, hi)
    ax = np.eye(3)[axis]
    out = None
    for other in itertools.product((-3, -2, -1, 0, 1, 2, 3), (0, 1, 2, 3, 4, 5, 6)):
        c = body_.copy()
        c.apply_transform(trimesh.transformations.rotation_matrix(np.radians(8 * sg), ax, (lo + hi) / 2))
        d = np.zeros(3); d[1 - axis] = other[0]; d[2] = lo[2] - c.bounds[0][2] + other[1]
        c.apply_translation(d)
        if inter_vol(c, fixed) < 0.5:
            out = other; break
    print(f"tilt 8 degrees, {nm}: " + ("blocked" if out is None else f"FREE at {out}  FAIL"))
    if out is not None:
        fail3e.append(nm)
print(f"-> {'PASS' if not fail3e else 'FAIL: ' + ', '.join(fail3e)}")

# ---------------------------------------------------------------- 3d
print("\n== 3d. Can a screwdriver reach every mount screw, and does each part come out alone? ==")
# A 6.5 mm shaft, 90 mm long, straight out from each screw head. The lid (KP200,
# DROK meter) is off for the "up" screws, the front panel (display) for the "front" ones.
# 6 mm shaft, 90 mm long, straight out from each head ("up5": leaning 5 degrees
# toward the open front, past the pocket's sloped wall). The lid (with KP200 and
# meter) is off for "up", the front panel (with the display) for "front". Loose
# wires and lugs are pushed aside and not counted.
fail3d = []
LID_OR_PANEL = ("kp200", "drok", "crow", "usb")
SOFT = ("ct_wire", "wago_wires", "max6675_lugs", "max6675_plugs", "leads", "wiring", "channel", "wire_zone", "wires")
solid_ko = {k: v for k, v in ko.items() if not k.startswith(LID_OR_PANEL) and not any(q in k for q in SOFT)}
for nm, x, y, z, way, size in re.findall(r"DRV\|([^|]+)\|([-\d.]+)\|([-\d.]+)\|([-\d.]+)\|(\w+)\|([^\"]+)", log):
    c = trimesh.creation.cylinder(radius=3.0, height=90, sections=32)
    c.apply_translation([0, 0, 45.15])
    lean = {"front": -90, "up5": -5}.get(way, 0)
    c.apply_transform(trimesh.transformations.rotation_matrix(np.radians(lean), [1, 0, 0]))
    c.apply_translation([float(x), float(y), float(z)])
    hits = {"shell": inter_vol(c, shell), "clamps": inter_vol(c, solids["retainers"])}
    hits.update({k: inter_vol(c, box(*v)) for k, v in solid_ko.items()})
    hits = {k: round(v, 1) for k, v in hits.items() if v > 0.5}
    print(f"{nm:26s} {size:10s} driver from {way:5s} " + ("clear" if not hits else f"BLOCKED by {hits}  FAIL"))
    if hits:
        fail3d.append(nm)
print(f"-> {'PASS' if not fail3d else 'FAIL: ' + ', '.join(fail3d)}")

# ---------------------------------------------------------------- 4
print("\n== 4. Probe rays through every opening ==")
vent_w, vent_len, vent_n, vent_gap = param("vent_slot_w"), param("vent_slot_len"), int(param("vent_slot_count")), param("vent_slot_gap")
in_w, in_n, in_gap, in_z1 = param("intake_slot_w"), int(param("intake_slot_count")), param("intake_slot_gap"), param("intake_z1")
in_z0 = FLOOR + 3
m = re.search(r"Vent centre X/Y ([\d.]+)/([\d.]+)", log)
vcx, vcy = map(float, m.groups())   # lid slots and front intakes share vent_center_x
ssr = ko["ssr"]; inl = ko["inlet"]; osk = ko["oven_socket"]; sh = ko["shelly"]
live = {
    "SSR terminal face": ([ssr[0][0], ssr[0][1] - 0.5, ssr[0][2]], [ssr[1][0], ssr[0][1] + 3, ssr[1][2]]),
    "inlet terminals": ([inl[0][0], WALL + 20, inl[0][2]], inl[1]),
    "oven socket terminals": ([20, osk[0][1], osk[0][2]], osk[1]),
    "Shelly terminals": sh,
}
# v13 additions: the meter's terminals, the Wagos, and the KP200's
# side screw terminals (3 mm slabs on its two long sides) count as live too.
for _name, _key in [("meter terminals", "drok_terminals"), ("Wago wires", "wago_wires"), ("CT oven wire", "ct_wire"),
                     ("Wago 1", "wago_415_1"), ("Wago 2", "wago_415_2"), ("Wago 3", "wago_415_3"), ("Wago 413", "wago_413"),
                     ("5 V module (AC pins)", "psu_5v"), ("5 V module AC leads", "psu_5v_leads_ac"),
                     ("5 V module DC leads", "psu_5v_leads_dc")]:
    if _key in ko:
        live[_name] = ko[_key]
kp = ko["kp200_body"]
live["KP200 side terminals (-X)"] = ([kp[0][0] - 3, kp[0][1], kp[0][2]], [kp[0][0], kp[1][1], kp[1][2]])
live["KP200 side terminals (+X)"] = ([kp[1][0], kp[0][1], kp[0][2]], [kp[1][0] + 3, kp[1][1], kp[1][2]])
block = {
    "heatsink (grounded)": ko["heatsink"],
    "SSR body (insulating)": ([ssr[0][0], ssr[0][1] + 3, ssr[0][2]], ssr[1]),
    "KP200 body": ko["kp200_body"],
    "CrowPanel PCB": (np.min([v[0] for k, v in ko.items() if k.startswith("crow_pcb")], axis=0),
                      np.max([v[1] for k, v in ko.items() if k.startswith("crow_pcb")], axis=0)),
}
scene, labels = [], []
for name, mesh in solids.items():
    scene.append(mesh); labels += [name] * len(mesh.faces)
for name, (lo, hi) in {**{f"LIVE:{k}": v for k, v in live.items()}, **block}.items():
    b = box(lo, hi); scene.append(b); labels += [name] * len(b.faces)
S = trimesh.util.concatenate(scene)
labels = np.array(labels)
ray = trimesh.ray.ray_triangle.RayMeshIntersector(S)


def slot_rays(p_out_fn, p_in_fn, n_u, n_v):
    us = np.linspace(0.05, 0.95, n_u); vs = np.linspace(0.02, 0.98, n_v)
    A = np.array([p_out_fn(u, v) for u in us for v in vs])
    B = np.array([p_in_fn(u, v) for u in us for v in vs])
    o = np.repeat(A, len(B), axis=0); t = np.tile(B, (len(A), 1))
    d = t - o; d /= np.linalg.norm(d, axis=1)[:, None]
    return o - d * 0.05, d


origins, dirs, tags = [], [], []
span = (vent_n - 1) * vent_gap
for i in range(vent_n):
    y0 = vcy - span / 2 + i * vent_gap - vent_w / 2
    x0 = vcx - vent_len / 2
    po = lambda u, v, y0=y0, x0=x0: [x0 + v * vent_len, y0 + u * vent_w, BOX_H]
    pi = lambda u, v, y0=y0, x0=x0: [x0 + v * vent_len, y0 + u * vent_w, SHELL_H]
    o, d = slot_rays(po, pi, 4, 12); origins.append(o); dirs.append(d); tags += [f"lid slot {i+1}"] * len(o)
span = (in_n - 1) * in_gap
for i in range(in_n):
    x0 = vcx - span / 2 + i * in_gap - in_w / 2
    po = lambda u, v, x0=x0: [x0 + u * in_w, BOX_D, in_z0 + v * (in_z1 - in_z0)]
    pi = lambda u, v, x0=x0: [x0 + u * in_w, FP_IN, in_z0 + v * (in_z1 - in_z0)]
    o, d = slot_rays(po, pi, 4, 12); origins.append(o); dirs.append(d); tags += [f"intake slot {i+1}"] * len(o)
m = re.search(r"USB-C slot centre Y/Z ([\d.]+)/([\d.]+)", log)
ucy, ucz = map(float, m.groups())
uy, uz = param("usb_slot_along_y"), param("usb_slot_along_z")
po = lambda u, v: [BOX_W, ucy - uy / 2 + u * uy, ucz - uz / 2 + v * uz]
pi = lambda u, v: [BOX_W - WALL, ucy - uy / 2 + u * uy, ucz - uz / 2 + v * uz]
o, d = slot_rays(po, pi, 6, 10); origins.append(o); dirs.append(d); tags += ["USB-C slot"] * len(o)
tcd, tcy, tcz = param("tc_gland_dia"), param("tc_gland_y"), param("tc_gland_z")
po = lambda u, v: [BOX_W, tcy + (u - 0.5) * tcd * 0.7, tcz + (v - 0.5) * tcd * 0.7]
pi = lambda u, v: [BOX_W - WALL, tcy + (u - 0.5) * tcd * 0.7, tcz + (v - 0.5) * tcd * 0.7]
o, d = slot_rays(po, pi, 5, 5); origins.append(o); dirs.append(d); tags += ["thermocouple hole"] * len(o)
origins = np.vstack(origins); dirs = np.vstack(dirs); tags = np.array(tags)
first = np.concatenate([ray.intersects_first(origins[i:i + 1500], dirs[i:i + 1500])
                        for i in range(0, len(origins), 1500)])
hit = np.where(first >= 0, labels[np.clip(first, 0, None)], "escaped")
live_hits = np.char.startswith(hit.astype(str), "LIVE:")
print(f"{len(origins)} rays")
for group in ["lid slot", "intake slot", "USB-C slot", "thermocouple hole"]:
    sel = np.char.startswith(tags.astype(str), group)
    names, counts = np.unique(hit[sel], return_counts=True)
    print(f"   {group:18s} " + ", ".join(f"{n} {c}" for n, c in zip(names, counts)))
print(f"-> {'PASS: no straight probe reaches a live part' if live_hits.sum() == 0 else 'FAIL'} "
      f"({live_hits.sum()} rays reach live parts)")
if live_hits.sum():
    for t in sorted(set(tags[live_hits])):
        print("     from", t)

# ---------------------------------------------------------------- 5
if STEP_DIR:
    print("\n== 5. NM-CYD-C5 STEP board (convex hull per solid) vs printed parts ==")
    # STEP: PCB X 0..86, Y 10..60, display on -Z, PCB front face at Z = 0.
    # board frame -> box: x = cx + 43 - X, y = (PCB front Y) - Z, z = cz + 35 - Y
    M = np.eye(4)
    M[:3, :3] = [[-1, 0, 0], [0, 0, -1], [0, -1, 0]]
    M[:3, 3] = [CROW_CX + 43, PCB_FRONT_Y, CROW_CZ + 35]
    assert abs(np.linalg.det(M[:3, :3]) - 1) < 1e-9
    board = []
    for f in sorted(glob.glob(f"{STEP_DIR}/s*.stl")):
        i = int(f[-7:-4])
        s = trimesh.load(f)
        if len(s.faces) < 4 or s.volume < 1e-3:
            continue
        s.apply_transform(M)
        board.append((i, s.convex_hull))
    lcm = box(*ko["crow_lcm"])
    board.append(("LCM (drawing)", lcm))
    fail5 = 0
    pcb = [b for i, b in board if i == 0][0]
    print(f"PCB placed at x {pcb.bounds[0][0]:.2f}-{pcb.bounds[1][0]:.2f} y {pcb.bounds[0][1]:.2f}-{pcb.bounds[1][1]:.2f} "
          f"z {pcb.bounds[0][2]:.2f}-{pcb.bounds[1][2]:.2f}")
    for i, b in board:
        for sn, s in solids.items():
            v = inter_vol(b, s)
            if v > 0.05:
                fail5 += 1
                print(f"   FAIL solid {i} vs {sn}: {v:.3f} mm3  bounds {np.round(b.bounds, 2).tolist()}")
    # the hulls of hole-bearing solids (PCB) cover the holes, so the standoff
    # tops must only TOUCH the PCB: report the gap between standoff tops and PCB
    print(f"   {len(board)} board solids checked")
    print(f"-> {'PASS' if fail5 == 0 else 'FAIL'} ({fail5} intersections)")
