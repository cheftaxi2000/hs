"""Abbildungen für das Übungsheft (uebungen_main.typ)."""
from plot import *
from matplotlib.patches import Ellipse, Circle

# Woche 3: sqrt(x^2+4x) mit Asymptoten
f = lambda x: np.sqrt(np.maximum(x * x + 4 * x, 0))
p = Plot(8.8, 4.4, (-9, 5), (-0.6, 6.8), xt=[-8, -6, -4, -2, 2, 4], yt=[2, 4, 6])
p.f(f, 0, 4.7); p.f(f, -8.7, -4)
p.f(lambda x: x + 2, -2, 4.7, c=R, dash=(5, 3), lw=1.0); p.f(lambda x: -x - 2, -8.7, -2, c=R, dash=(5, 3), lw=1.0)
p.text(2.5, 5.0, "$y=x+2$", c=R, ha="right"); p.text(-6.4, 5.0, "$y=-x-2$", c=R, ha="left")
p.text(3.1, 3.9, "$f(x)$", c=B); p.text(-7.2, 3.6, "$f(x)$", c=B, ha="right")
p.save("ue_w03")

# Woche 5: Kegel in der Kugel (Schnitt)
s = Sketch(4.4, 4.6); c = (2.1, 2.3); Rk = 1.9
h = 4 / 3 * Rk; r = Rk * np.sqrt(8) / 3; yb = c[1] + Rk - h
t = np.linspace(0, 2 * np.pi, 300); s.curve(c[0] + Rk * np.cos(t), c[1] + Rk * np.sin(t), c=INK, lw=1.0)
s.polyfill([(c[0] - r, yb), (c[0] + r, yb), (c[0], c[1] + Rk)], c=FILL_B)
for a, b in (((c[0] - r, yb), (c[0], c[1] + Rk)), ((c[0] + r, yb), (c[0], c[1] + Rk)), ((c[0] - r, yb), (c[0] + r, yb))): s.seg(a, b, c=B, lw=1.2)
s.seg((c[0], yb), (c[0], c[1] + Rk), c=GREY, dash=(4, 3), lw=0.8); s.seg(c, (c[0] + r, yb), c=R, lw=1.1)
s.dot(c, c=R); s.text(c[0] + 0.95, c[1] - 0.22, "$R$", c=R); s.text(c[0] + 0.75, yb - 0.08, "$r$", c=B, va="top")
s.text(c[0] - 0.08, c[1] - 0.42, "$h-R$", ha="right", size=8); s.text(c[0] + 0.08, c[1] + 0.8, "$R$", size=8)
s.save("ue_w05")

# Woche 6: vierte Wurzeln von -16
p = Plot(5.4, 5.4, (-2.7, 2.7), (-2.7, 2.7), xt=[-2, 2], yt=[-2, 2], xl="Re", yl="Im", equal=True)
p.curve(2 * np.cos(t), 2 * np.sin(t), c=GREY, lw=0.8)
q = [2 * np.exp(1j * (np.pi / 4 + k * np.pi / 2)) for k in range(5)]
p.curve([z.real for z in q], [z.imag for z in q], c=B, lw=0.9, dash=(4, 3))
for k, z in enumerate(q[:4]):
    p.arrow((0, 0), (z.real, z.imag), c=R); p.text(z.real * 1.22, z.imag * 1.22, f"$z_{k}$", c=R, ha="center", va="center")
p.save("ue_w06")

# Woche 8: f' (gegeben), Kubik, ln x/x^2, Kardioide
f = lambda x: x * (x - 3) ** 2 / 2
p = Plot(5.6, 4.2, (-0.75, 4.6), (-2.6, 3.4), xt=[1, 2, 3, 4], yt=[-2, 2])
p.f(f, -0.27, 4.23, c=R); p.text(1.45, 2.05, "$f'(x)$", c=R)
p.save("ue_w08a")
f = lambda x: x ** 3 - 6 * x ** 2 + 9 * x
p = Plot(6.6, 4.8, (-0.6, 4.7), (-2.2, 5.6), xt=[1, 2, 3, 4], yt=[-2, 2, 4])
p.f(f, -0.2, 4.2); p.f(lambda x: -3 * x + 8, 1.0, 3.2, c=G, lw=1.0)
for a, l, o in ((1, "Max", (0, 0.22)), (3, "Min", (0.0, 0.3)), (2, "WP", (0.22, 0.1))):
    p.dot((a, f(a)), c=R); p.text(a + o[0], f(a) + o[1], l, c=R, ha="left" if a == 2 else "center", size=8)
p.save("ue_w08b")
f = lambda x: np.log(x) / x ** 2
p = Plot(8.4, 4.6, (-0.3, 6.4), (-0.32, 0.27), xt=[1, 2, 3, 4, 5, 6], yt=[-0.2, 0.2])
p.f(f, 0.82, 6.2); e = np.e
p.hline(1 / (2 * e), c=R, a=0, b=6.2); p.text(6.2, 1 / (2 * e) + 0.012, r"$k=1/(2e)$", c=R, ha="right")
p.hline(0.1, c=G, a=0, b=6.2); p.text(6.2, 0.112, r"$0<k<1/(2e)$", c=G, ha="right")
p.hline(-0.14, c=O, a=0, b=6.2); p.text(6.2, -0.128, "$k<0$", c=O, ha="right")
p.dot((np.sqrt(e), 1 / (2 * e)), c=R); p.dot((np.exp(5 / 6), f(np.exp(5 / 6))), c=B, open_=True)
p.text(np.exp(5 / 6) + 0.1, 0.150, "WP", c=B, size=7.5)
p.save("ue_w08c")
p = Plot(5.8, 5.6, (-3.4, 3.4), (-3.2, 3.2), xt=[], yt=[], equal=True)
tt = np.linspace(0, 2 * np.pi, 500); X = 2 * np.cos(tt) - np.cos(2 * tt); Y = 2 * np.sin(tt) - np.sin(2 * tt)
p.curve(np.cos(t), np.sin(t), c=INK, lw=1.0); p.curve(X, Y, c=R, lw=1.4)
t0 = 1.05; M = (2 * np.cos(t0), 2 * np.sin(t0)); P0 = (2 * np.cos(t0) - np.cos(2 * t0), 2 * np.sin(t0) - np.sin(2 * t0))
p.curve(M[0] + np.cos(t), M[1] + np.sin(t), c=B, lw=1.0)
p.seg((0, 0), M, c=GREY, lw=0.8, dash=(4, 3)); p.seg(M, P0, c=B, lw=1.0)
p.dot(M, c=B); p.dot(P0, c=R); p.text(M[0] + 0.12, M[1] + 0.1, "$M$", c=B); p.text(P0[0] + 0.15, P0[1] - 0.05, "$P$", c=R, va="top")
a = np.linspace(0, t0, 40); p.curve(0.5 * np.cos(a), 0.5 * np.sin(a), c=INK, lw=0.7); p.text(0.52, 0.2, "$t$", size=8)
p.save("ue_w08d")

# Woche 9: Krümmungskreis an e^x, Zykloide mit Evolute
p = Plot(6.8, 6.0, (-5.2, 2.4), (-0.5, 6.2), xt=[-4, -2, 2], yt=[1, 3, 5], equal=True)
p.f(np.exp, -5.1, 1.78); rr = 2 * np.sqrt(2)
p.curve(-2 + rr * np.cos(t), 3 + rr * np.sin(t), c=G, lw=1.0)
p.seg((-2, 3), (0, 1), c=R, lw=1.0); p.dot((-2, 3), c=R); p.dot((0, 1), c=B)
p.text(-2.1, 3.1, "$M$", c=R, ha="right"); p.text(-0.95, 2.1, r"$\rho=2\sqrt{2}$", c=R); p.text(1.75, 4.6, "$e^x$", c=B)
p.save("ue_w09a")
p = Plot(11, 4.6, (-0.6, 13.2), (-2.5, 2.6), xt=[np.pi, 2 * np.pi, 3 * np.pi, 4 * np.pi], xtl=[r"$\pi$", r"$2\pi$", r"$3\pi$", r"$4\pi$"], yt=[-2, 2], equal=True)
tt = np.linspace(0, 4 * np.pi, 900)
p.curve(tt - np.sin(tt), 1 - np.cos(tt), c=B, lw=1.4); p.curve(tt + np.sin(tt), np.cos(tt) - 1, c=R, lw=1.4)
t1 = 2.2; A = (t1 - np.sin(t1), 1 - np.cos(t1)); E_ = (t1 + np.sin(t1), np.cos(t1) - 1)
p.seg(A, E_, c=G, lw=1.0); p.dot(A, c=B); p.dot(E_, c=R); p.text(2.45, 0.35, r"$\rho$", c=G)
p.text(9.6, 2.1, "Zykloide", c=B); p.text(7.9, -1.75, "Evolute", c=R, ha="right")
p.save("ue_w09b")

# Woche 11: Kardioide und Einheitskreis
p = Plot(5.2, 5.0, (-1.4, 2.5), (-1.7, 1.7), xt=[-1, 1, 2], yt=[-1, 1], equal=True)
ph = np.linspace(-np.pi / 2, np.pi / 2, 200); r = 1 + np.cos(ph)
p.polyfill(list(zip(r * np.cos(ph), r * np.sin(ph))) + list(zip(np.cos(ph[::-1]), np.sin(ph[::-1]))), c=FILL_R)
r = 1 + np.cos(t); p.curve(r * np.cos(t), r * np.sin(t), c=R, lw=1.4); p.curve(np.cos(t), np.sin(t), c=B, lw=1.0)
p.text(1.75, 1.05, r"$r=1+\cos\varphi$", c=R, ha="center"); p.text(-0.72, -0.98, "$r=1$", c=B, ha="right", va="top")
p.save("ue_w11")

# Woche 13: Torusquerschnitt, Serviettenring
s = Sketch(5.4, 3.2); y0 = 1.5; x0 = 2.7
s.arrow((x0, 0.2), (x0, 3.1), c=INK, lw=0.7); s.arrow((0.1, y0), (5.35, y0), c=INK, lw=0.7)
s.text(x0 - 0.1, 3.1, "$y$", ha="right", va="top"); s.text(5.3, y0 - 0.1, "$x$", ha="right", va="top")
for sg in (-1, 1):
    cc = (x0 + sg * 1.6, y0); a = 0.75
    s.ax.add_patch(Circle(cc, a, fc=FILL_B if sg > 0 else "#f4f4f4", ec=B if sg > 0 else GREY, lw=1.2, zorder=2))
s.seg((x0, y0), (x0 + 1.6, y0), c=R, lw=1.2); s.text(x0 + 0.5, y0 + 0.08, "$R$", c=R)
s.seg((x0 + 1.6, y0), (x0 + 1.6 + 0.75 * np.cos(1.1), y0 + 0.75 * np.sin(1.1)), c=G, lw=1.2); s.text(x0 + 1.52, y0 + 0.3, "$a$", c=G, ha="right"); s.dot((x0 + 1.6, y0), c=R)
s.save("ue_w13a")
s = Sketch(5.2, 4.6); c = (2.4, 2.3); Rk = 2.0; hh = 1.25; b = np.sqrt(Rk ** 2 - hh ** 2)
a0 = np.arcsin(hh / Rk); aa = np.linspace(-a0, a0, 80)
s.curve(c[0] + Rk * np.cos(t), c[1] + Rk * np.sin(t), c=GREY, lw=0.7, dash=(4, 3))
for sg in (-1, 1):
    pts = list(zip(c[0] + sg * Rk * np.cos(aa), c[1] + Rk * np.sin(aa))); s.polyfill(pts, c=FILL_B)
    s.curve([q[0] for q in pts], [q[1] for q in pts], c=B, lw=1.4); s.seg(pts[0], pts[-1], c=B, lw=1.2)
s.seg((c[0], 0.1), (c[0], 4.5), c=INK, lw=0.7, dash=(8, 2, 2, 2))
s.seg(c, (c[0] + b, c[1] + hh), c=R, lw=1.1); s.text(c[0] + 0.6, c[1] + 0.62, "$R$", c=R, ha="right")
s.seg(c, (c[0] + b, c[1]), c=G, lw=1.1); s.text(c[0] + 0.75, c[1] - 0.08, "$b$", c=G, va="top")
s.arrow((4.75, c[1]), (4.75, c[1] + hh), lw=0.8); s.arrow((4.75, c[1]), (4.75, c[1] - hh), lw=0.8); s.text(4.83, c[1], "$h$", va="center")
s.seg((c[0] + b, c[1] + hh), (4.85, c[1] + hh), c=GREY, lw=0.5); s.seg((c[0] + b, c[1] - hh), (4.85, c[1] - hh), c=GREY, lw=0.5)
s.save("ue_w13b")

# Woche 14: x e^{-x^2/2}
f = lambda x: x * np.exp(-x * x / 2)
p = Plot(8.2, 4.4, (-4.2, 4.4), (-0.8, 0.85), xt=[-3, -2, -1, 1, 2, 3], yt=[-0.5, 0.5])
x = np.linspace(0, 4.2, 300); p.fill(x, f(x)); p.f(f, -4, 4.2)
for a in (1, -1): p.dot((a, f(a)), c=R)
for a in (0, np.sqrt(3), -np.sqrt(3)): p.dot((a, f(a)), c=B, open_=True)
p.text(1, 0.66, "Max", c=R, ha="center", size=8); p.text(-1, -0.66, "Min", c=R, ha="center", va="top", size=8); p.text(1.85, 0.4, "WP", c=B, size=8); p.text(1.1, 0.2, "$A=1$", c=B, ha="center")
p.save("ue_w14")
