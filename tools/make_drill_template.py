"""1:1 drilling template (US Letter, landscape) for the seven floor screws of the v13.6 add-on
retainers, for a v13.2-v13.5 bottom shell. Drawn as seen from UNDER the box. Writes docs/drill-template-v13_6.pdf."""
import os, re
R = os.path.join(os.path.dirname(__file__), "..")
SRC = open(f"{R}/OpenSCAD/reflow-enclosure-compact-v13_6-x1c.scad").read()
P = lambda n: float(re.search(rf"^{n}\s*=\s*([-0-9.]+)", SRC, re.M).group(1))
SCREWS = [tuple(map(float, p)) for p in re.findall(r"\[([\d.]+), ([\d.]+)\]", re.search(r"^floor_screws = (.*)$", SRC, re.M).group(1))]
assert len(SCREWS) == 7
W, D, INSET, FOOT = P("box_w"), P("box_d") - P("fp_t"), P("foot_inset"), P("foot_dia")
NAMES = ["bracket", "bracket", "post", "Wago rack", "Wago rack", "CT base", "CT base"]
K = 72 / 25.4
PW, PH = 279.4, 215.9
ox, oy = (PW - W) / 2, 38.0
c = []
X = lambda x: (ox + W - x) * K          # from below, +X is on the left
Y = lambda y: (oy + y) * K


def line(x0, y0, x1, y1): c.append(f"{x0:.3f} {y0:.3f} m {x1:.3f} {y1:.3f} l S")


def circ(x, y, d):
    r = d / 2 * K; k = .5523 * r
    c.append(f"{x+r:.3f} {y:.3f} m {x+r:.3f} {y+k:.3f} {x+k:.3f} {y+r:.3f} {x:.3f} {y+r:.3f} c {x-k:.3f} {y+r:.3f} {x-r:.3f} {y+k:.3f} {x-r:.3f} {y:.3f} c "
             f"{x-r:.3f} {y-k:.3f} {x-k:.3f} {y-r:.3f} {x:.3f} {y-r:.3f} c {x+k:.3f} {y-r:.3f} {x+r:.3f} {y-k:.3f} {x+r:.3f} {y:.3f} c S")


def text(x, y, s, size=9):
    s = s.replace("(", r"\(").replace(")", r"\)"); c.append(f"BT /F1 {size} Tf {x:.2f} {y:.2f} Td ({s}) Tj ET")


c.append("0.7 w"); c.append(f"{X(W):.3f} {Y(0):.3f} {W*K:.3f} {D*K:.3f} re S"); c.append("0.4 w")
for fx in (INSET, W - INSET):
    for fy in (INSET, D - INSET):
        circ(X(fx), Y(fy), FOOT); text(X(fx) - 9, Y(fy) - 3, "foot", 8)
for i, ((x, y), n) in enumerate(zip(SCREWS, NAMES), 1):
    line(X(x) - 14, Y(y), X(x) + 14, Y(y)); line(X(x), Y(y) - 14, X(x), Y(y) + 14); circ(X(x), Y(y), 3.4)
    text(X(x) + 8, Y(y) + 7, f"{i}  {n}", 9)
text(X(W), Y(D) + 28, "Reflow box v13.6: floor drilling template, seen from UNDER the box", 13)
text(X(W), Y(D) + 10, "FRONT edge of the bottom shell (open side, where the front panel goes)", 9)
text(X(W / 2) - 60, Y(0) - 13, "REAR edge (inlet side)", 9)
for i, t in enumerate(["Print at 100 % / actual size, never fit to page. The bar must measure exactly 100 mm.",
                       "Line the outline up with the shell's edges and the four circles with its foot recesses, tape it on, mark the seven crosses.",
                       "Box empty. Drill 3.4 mm (or 1/8 in, then 9/64 in) through the 3 mm floor, then countersink from this side until an M3 head sits flush.",
                       "v13.5 holes already drilled? Only 4, 5 and 6 are new."]):
    text(X(W), Y(0) - 32 - i * 13, t, 9)
by = Y(0) - 89
line(X(W), by, X(W) + 100 * K, by); line(X(W), by - 5, X(W), by + 5); line(X(W) + 100 * K, by - 5, X(W) + 100 * K, by + 5); text(X(W) + 100 * K + 8, by - 3, "100 mm")
body = "\n".join(c).encode("latin-1")
objs = [b"<< /Type /Catalog /Pages 2 0 R /ViewerPreferences << /PrintScaling /None >> >>", b"<< /Type /Pages /Kids [3 0 R] /Count 1 >>",
        f"<< /Type /Page /Parent 2 0 R /MediaBox [0 0 {PW*K:.2f} {PH*K:.2f}] /Contents 4 0 R /Resources << /Font << /F1 5 0 R >> >> >>".encode(),
        b"<< /Length %d >>\nstream\n" % len(body) + body + b"\nendstream", b"<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>"]
out, off = b"%PDF-1.4\n", []
for i, o in enumerate(objs, 1):
    off.append(len(out)); out += b"%d 0 obj\n" % i + o + b"\nendobj\n"
xref = len(out)
out += b"xref\n0 6\n0000000000 65535 f \n" + b"".join(b"%010d 00000 n \n" % o for o in off) + b"trailer << /Size 6 /Root 1 0 R >>\nstartxref\n%d\n%%%%EOF\n" % xref
open(f"{R}/docs/drill-template-v13_6.pdf", "wb").write(out)
