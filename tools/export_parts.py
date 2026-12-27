"""Convert freshly rendered (ASCII) STLs to binary STL and 3MF print files.
Usage: python3 tools/export_parts.py RENDER_DIR name=part[,part...] ...
One part: STL + 3MF. Several parts: laid out side by side, as one 3MF plate plus one STL each."""
import sys, os
import trimesh
R = os.path.join(os.path.dirname(__file__), "..")
D = sys.argv[1]


def load(p):
    m = trimesh.load(f"{D}/{p}.stl"); m.merge_vertices()
    assert m.is_watertight, p
    m.apply_translation(-m.bounds[0])
    return m


for a in sys.argv[2:]:
    name, parts = a.split("="); parts = parts.split(",")
    sc = trimesh.Scene(); x = y = row = 0.0
    for p in parts:
        m = load(p)
        out = name if len(parts) == 1 else f"{name.rsplit('-', 1)[0]}-{p.replace('_', '-')}"
        m.export(f"{R}/STL/{out}.stl")
        if x and x + m.extents[0] > 150:
            x, y, row = 0.0, y + row + 8, 0.0
        g = m.copy(); g.apply_translation([x, y, 0]); sc.add_geometry(g, node_name=p, geom_name=p)
        x += m.extents[0] + 8; row = max(row, m.extents[1])
    sc.export(f"{R}/3MF/{name}.3mf")
    print(name, [round(float(v), 1) for v in sc.extents])
