"""Abbildungen zu Woche 13 (Volumen, Oberflächen, Schwerpunkte, Trägheitsmomente; Übung 13)."""
from plot import *
from matplotlib.patches import Ellipse, Arc

# Fläche zur x-Achse (A) und zur y-Achse (B)
f = lambda x: 0.35 + 0.12 * x ** 2
p = Plot(6.6, 4.6, (-0.2, 4.6), (-0.15, 2.9), xt=[], yt=[])
x1, x2 = 1.2, 3.8
xx = np.linspace(x1, x2, 200)
p.fill(xx, f(xx), 0, c=FILL_R)
p.ax.fill_betweenx(f(xx), 0, xx, color=FILL_B, lw=0, zorder=1)
p.f(f, 0.6, 4.25, c=B)
p.vline(x1, a=0, b=f(x1)); p.vline(x2, a=0, b=f(x2)); p.hline(f(x1), a=0, b=x1); p.hline(f(x2), a=0, b=x2)
p.dot((x1, f(x1)), c=B, open_=True); p.dot((x2, f(x2)), c=B, open_=True)
p.text(x1, -0.06, "$x_1$", ha="center", va="top"); p.text(x2, -0.06, "$x_2$", ha="center", va="top")
p.text(-0.08, f(x1), "$y_1$", ha="right", va="center"); p.text(-0.08, f(x2), "$y_2$", ha="right", va="center")
p.text(2.75, 0.45, "$A$", c=R, ha="center", size=11); p.text(0.95, 1.55, "$B$", c=B, ha="center", size=11)
p.text(4.2, f(4.2) + 0.05, "$y=f(x)$", c=B, ha="right", va="bottom")
p.save("w13_achsen")

# Schalenmethode: Fläche unter f zwischen a und b, senkrechter Streifen, Drehung um die y-Achse
s = Sketch(7.2, 4.6)
cx, by, sc = 3.6, 0.7, 1.0
g = lambda x: 1.0 + 0.35 * x ** 2      # Höhe des Streifens
a_, b_ = 0.8, 2.6
# Körperumriss (Seitenansicht): gespiegelte Fläche
xs = np.linspace(a_, b_, 80)
for sg in (1, -1):
    s.curve(cx + sg * xs, by + g(xs), c=GREY, lw=0.8)
    s.seg((cx + sg * a_, by), (cx + sg * a_, by + g(a_)), c=GREY, lw=0.8)
    s.seg((cx + sg * b_, by), (cx + sg * b_, by + g(b_)), c=GREY, lw=0.8)
# Fläche rechts
s.polyfill([(cx + a_, by)] + [(cx + x, by + g(x)) for x in xs] + [(cx + b_, by)], c=FILL_B, z=1)
s.curve(cx + xs, by + g(xs), c=B, lw=1.3)
# Schale: Ellipse unten und oben am Radius x
xr = 1.9; h = g(xr)
for yy, d in ((by, None), (by + h, None)):
    s.ax.add_patch(Ellipse((cx, yy), 2 * xr, 0.55, fc="none", ec=R, lw=0.9, zorder=3))
s.seg((cx + xr, by), (cx + xr, by + h), c=R, lw=1.2); s.seg((cx - xr, by), (cx - xr, by + h), c=R, lw=1.2, dash=(3, 2))
s.polyfill([(cx + xr - 0.05, by), (cx + xr + 0.05, by), (cx + xr + 0.05, by + h), (cx + xr - 0.05, by + h)], c=R, z=4)
# Achsen
s.arrow((cx, 0.25), (cx, 4.45), lw=0.8); s.text(cx - 0.12, 4.35, "$y$", ha="right", va="top")
s.arrow((0.2, by), (7.05, by), lw=0.8); s.text(7.0, by - 0.1, "$x$", ha="right", va="top")
s.arrow((cx, by - 0.35), (cx + xr, by - 0.35), c=R, lw=0.7); s.text(cx + xr / 2, by - 0.4, "$x$", c=R, ha="center", va="top", size=8)
s.text(cx + xr + 0.12, by + h / 2, "$f(x)$", c=R, ha="left", va="center", size=8)
s.text(cx + 2.55, by + g(2.55) + 0.05, "$f$", c=B, ha="left", va="bottom")
s.text(cx - xr, by + h + 0.35, r"Umfang $2\pi x$", c=R, ha="center", va="bottom", size=7.5)
s.save("w13_schalen")

# Kugelkappe (Prüfung Sommer 2021): Kreis um (0, -y0), Bogen von A nach B um die y-Achse
r, y0 = 1.6, 0.6
p = Plot(5.6, 4.8, (-1.0, 2.3), (-2.35, 1.5), xt=[], yt=[], equal=True)
t = np.linspace(0, 2 * np.pi, 400)
p.curve(r * np.cos(t), -y0 + r * np.sin(t), c=GREY, lw=0.8)
t1 = np.arcsin(y0 / r); tt = np.linspace(t1, np.pi / 2, 100)
p.curve(r * np.cos(tt), -y0 + r * np.sin(tt), c=R, lw=1.8)
A = (r * np.cos(t1), 0); Bp = (0, r - y0); M = (0, -y0)
p.dot(A, c=R); p.dot(Bp, c=R); p.dot(M)
p.seg(M, A, c=INK, lw=0.8); p.seg(M, (r, -y0), c=GREY, lw=0.6, dash=(3, 2))
p.ax.add_patch(Arc(M, 0.9, 0.9, theta1=0, theta2=np.degrees(t1), color=INK, lw=0.7, zorder=5))
p.text(0.5, -y0 + 0.06, "$t_1$", size=7.5)
p.text(A[0] + 0.05, 0.05, "$A$"); p.text(0.07, Bp[1] + 0.05, "$B$")
p.text(0.75, -y0 + 0.4, "$r$", ha="center"); p.text(0.08, -y0 - 0.05, "$(0,-y_0)$", va="top", size=7.5)
p.text(1.2, 1.0, "Kappe", c=R, ha="left", size=8)
p.save("w13_kappe")

# Dreieck mit senkrechtem und waagrechtem Streifen
for name, mode in (("w13_dreieck_h", "h"), ("w13_dreieck_b", "b")):
    p = Plot(4.4, 3.6, (-0.3, 4.7), (-0.3, 3.6), xt=[4], yt=[3], equal=True)
    p.polyfill([(0, 0), (4, 0), (0, 3)], c=FILL_B); p.curve([0, 4, 0, 0], [0, 0, 3, 0], c=B, lw=1.1)
    if mode == "h":
        x = 2.8; hh = 3 - 0.75 * x
        p.polyfill([(x, 0), (x + 0.18, 0), (x + 0.18, 3 - 0.75 * (x + 0.18)), (x, hh)], c=FILL_R, z=2)
        p.arrow((x + 0.09, 0.05), (x + 0.09, hh - 0.05), c=R, lw=0.7); p.text(x + 0.3, hh / 2, "$H(x)$", c=R, size=7.5)
    else:
        y = 1.6; bb = 4 - 4 / 3 * y
        p.polyfill([(0, y), (bb, y), (4 - 4 / 3 * (y + 0.16), y + 0.16), (0, y + 0.16)], c=FILL_R, z=2)
        p.arrow((0.05, y + 0.08), (bb - 0.05, y + 0.08), c=R, lw=0.7); p.text(bb / 2, y + 0.25, "$B(y)$", c=R, ha="center", size=7.5)
    p.dot((4 / 3, 1)); p.text(4 / 3 + 0.1, 0.95, "$S$", va="top")
    p.save(name)

# Tetris-Stein aus vier Einheitsquadraten
p = Plot(4.2, 4.6, (-0.3, 2.6), (-0.3, 3.5), xt=[1, 2], yt=[1, 2, 3], equal=True)
for (a, b) in ((0, 0), (1, 0), (0, 1), (0, 2)):
    p.polyfill([(a, b), (a + 1, b), (a + 1, b + 1), (a, b + 1)], c=FILL_B)
    p.curve([a, a + 1, a + 1, a, a], [b, b, b + 1, b + 1, b], c=B, lw=0.8)
    p.dot((a + 0.5, b + 0.5), c=B, r=2.2)
p.dot((0.75, 1.25), c=R, r=3.2); p.text(0.85, 1.32, "$S$", c=R)
p.save("w13_tetris")

# Paraboloid mit Dichte: Achsenschnitt, Scheibe auf Höhe y
p = Plot(5.0, 3.6, (-2.6, 2.8), (-0.15, 1.35), xt=[2], yt=[1], xl="$r$")
xx = np.linspace(-2, 2, 200)
p.ax.fill_between(xx, xx ** 2 / 4, 1, color=FILL_B, lw=0, zorder=1)
p.f(lambda x: x ** 2 / 4, -2.15, 2.15, c=B)
p.hline(1, a=-2, b=2, c=B, dash=None, lw=0.9)
y = 0.5; rr = 2 * np.sqrt(y)
p.polyfill([(-rr, y), (rr, y), (rr, y + 0.05), (-rr, y + 0.05)], c=R, z=3)
p.arrow((0, y + 0.13), (rr, y + 0.13), c=R, lw=0.6); p.text(rr / 2, y + 0.16, "$r(y)$", c=R, ha="center", size=7.5)
p.text(2.15, 1.18, r"$y=r^2/4$", c=B, ha="left", va="center", size=7.5)
p.text(-2.5, 0.75, r"$\rho=2y$", c=INK, size=7.5)
p.save("w13_paraboloid")

# Zwei Zylinder: Schnitt auf Höhe z ist ein Rhombus
s = Sketch(6.4, 3.4)
c0 = np.array([3.2, 1.7]); al = np.radians(55); w = 0.75   # halbe Streifenbreite
u1 = np.array([1, 0]); u2 = np.array([np.cos(al), np.sin(al)])
n1 = np.array([0, 1]); n2 = np.array([-np.sin(al), np.cos(al)])
for u, n, fc in ((u1, n1, FILL_B), (u2, n2, FILL_R)):
    L = 3.0 if u is u1 else 1.55
    pts = [c0 - L * u - w * n, c0 + L * u - w * n, c0 + L * u + w * n, c0 - L * u + w * n]
    s.polyfill([tuple(q) for q in pts], c=fc, z=1, alpha=0.85)
    for sg in (1, -1):
        s.seg(tuple(c0 - L * u + sg * w * n), tuple(c0 + L * u + sg * w * n), c=B if u is u1 else R, lw=0.8)
# Rhombus
# Eckpunkte des Rhombus: Schnittpunkte der Randlinien
def inter(sa, sb):
    # c0 + sa*w*n1 + s*u1 = c0 + sb*w*n2 + t*u2
    M = np.column_stack([u1, -u2]); rhs = sb * w * n2 - sa * w * n1
    st = np.linalg.solve(M, rhs); return c0 + sa * w * n1 + st[0] * u1
corn = [inter(1, 1), inter(1, -1), inter(-1, -1), inter(-1, 1)]
s.ax.add_patch(Polygon([tuple(q) for q in corn], closed=True, fc="none", ec=INK, lw=1.2, hatch="////", zorder=3))
s.ax.add_patch(Arc(tuple(c0), 1.4, 1.4, theta1=0, theta2=np.degrees(al), color=INK, lw=0.7, zorder=5))
s.text(c0[0] + 0.78, c0[1] + 0.16, r"$\alpha$", size=8)
s.arrow((0.45, c0[1] - w), (0.45, c0[1] + w), lw=0.6); s.arrow((0.45, c0[1] + w), (0.45, c0[1] - w), lw=0.6)
s.text(0.32, c0[1], r"$2\sqrt{r^2-z^2}$", ha="right", va="center", size=7)
s.save("w13_steinmetz")

# Halbrundniet im Axialschnitt
s = Sketch(7.0, 3.0)
y0 = 1.5; D, k, d, l = 1.8, 0.65, 0.8, 4.2; x0 = 0.9
R_ = (k ** 2 + D ** 2 / 4) / (2 * k)
tt = np.linspace(-np.arcsin(D / 2 / R_), np.arcsin(D / 2 / R_), 100)
xc = x0 + R_                                   # Kugelmittelpunkt rechts von der Spitze
capx = xc - R_ * np.cos(tt); capy = y0 + R_ * np.sin(tt)
s.polyfill([(x, y) for x, y in zip(capx, capy)], c=FILL_B, z=1)
s.curve(capx, capy, c=B, lw=1.1); s.seg((x0 + k, y0 - D / 2), (x0 + k, y0 + D / 2), c=B, lw=1.0)
s.polyfill([(x0 + k, y0 - d / 2), (x0 + k + l, y0 - d / 2), (x0 + k + l, y0 + d / 2), (x0 + k, y0 + d / 2)], c=FILL_B, z=1)
s.curve([x0 + k, x0 + k + l, x0 + k + l, x0 + k], [y0 - d / 2, y0 - d / 2, y0 + d / 2, y0 + d / 2], c=B, lw=1.0)
s.seg((x0 - 0.3, y0), (x0 + k + l + 0.4, y0), c=GREY, lw=0.6, dash=(4, 2))
for xx_, lab in ((x0, "$0$"), (x0 + k, "$k$"), (x0 + k + l, "$k+l$")):
    s.seg((xx_, y0 - D / 2 - 0.15), (xx_, 0.35), c=GREY, lw=0.5, dash=(2, 2)); s.text(xx_, 0.3, lab, ha="center", va="top", size=7.5)
s.arrow((x0 - 0.35, y0), (x0 - 0.35, y0 + D / 2), lw=0.6); s.arrow((x0 - 0.35, y0), (x0 - 0.35, y0 - D / 2), lw=0.6)
s.text(x0 - 0.45, y0 + 0.45, "$D$", ha="right", va="center", size=8)
s.arrow((x0 + k + l + 0.3, y0), (x0 + k + l + 0.3, y0 + d / 2), lw=0.6); s.arrow((x0 + k + l + 0.3, y0), (x0 + k + l + 0.3, y0 - d / 2), lw=0.6)
s.text(x0 + k + l + 0.4, y0 + 0.25, "$d$", ha="left", va="center", size=8)
s.text(x0 + k + l + 0.55, y0 - 0.08, "$x$", ha="left", va="top", size=7.5)
s.save("w13_niet")
