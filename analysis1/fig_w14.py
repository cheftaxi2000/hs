"""Abbildungen zu Woche 14 (Basisprüfung Sommer 2026, Übung 14)."""
from plot import *

# Aufgabe 1: rho = phi^2 mit Tangente in P (phi = pi/2) und Bogen bis A
p = Plot(6.4, 4.8, (-4.3, 2.4), (-0.4, 4.6), xt=[], yt=[], equal=True)
ph = np.linspace(0, 2.3, 400); r = ph ** 2
p.curve(r * np.cos(ph), r * np.sin(ph), c=B, lw=1.4)
ph2 = np.linspace(2.3, 2.6, 60); p.curve(ph2 ** 2 * np.cos(ph2), ph2 ** 2 * np.sin(ph2), c=B, lw=1.4, dash=(3, 2))
P = (0, np.pi ** 2 / 4); m = -4 / np.pi
xx = np.linspace(-0.9, 1.9, 2); p.curve(xx, m * xx + P[1], c=R, lw=1.1)
p.dot(P, c=R, open_=True); p.text(0.12, P[1] + 0.05, "$P$", c=R)
A = (2.3 ** 2 * np.cos(2.3), 2.3 ** 2 * np.sin(2.3)); p.dot(A, c=B, open_=True); p.text(A[0], A[1] + 0.12, "$A$", ha="center")
p.seg((0, 0), A, c=GREY, lw=0.6, dash=(3, 2))
from matplotlib.patches import Arc
p.ax.add_patch(Arc((0, 0), 1.6, 1.6, theta1=0, theta2=np.degrees(2.3), color=INK, lw=0.6, zorder=5))
p.text(-0.35, 0.85, r"$\varphi_A$", size=7.5, ha="right")
p.text(1.55, m * 1.55 + P[1] + 0.15, "$T$", c=R)
p.text(-2.0, 4.3, r"$\rho(\varphi)=\varphi^2$", c=B, ha="center")
p.save("w14_polar")

# STACK 1: schiefe Asymptote
f = lambda x: (2 * x ** 2 + 9 * x + 17) / (x + 1)
p = Plot(6.0, 4.0, (-0.6, 8.5), (-1, 26), xt=[2, 4, 6, 8], yt=[10, 20])
p.f(f, -0.55, 8.4, c=B, label="$f(x)$", lab_at=1.2, lab_off=(0.1, 0.25))
p.f(lambda x: 2 * x + 7, -0.6, 8.4, c=R, dash=(5, 3), lw=1.0, label="$g(x)=2x+7$", lab_at=5.5, lab_off=(0.15, -0.45), va="top")
p.save("w14_asym")

# STACK 4: Fläche von sin^2 + sin zwischen pi und 3pi/2
f = lambda x: np.sin(x) ** 2 + np.sin(x)
p = Plot(6.4, 3.2, (2.7, 5.1), (-0.45, 0.35), xt=[np.pi, 1.5 * np.pi], yt=[], xtl=[r"$\pi$", r"$3\pi/2$"])
xx = np.linspace(np.pi, 1.5 * np.pi, 300); p.fill(xx, f(xx), 0, c=FILL_R)
p.f(f, 2.75, 5.05, c=B)
x0 = 4.2; p.polyfill([(x0, 0), (x0 + 0.05, 0), (x0 + 0.05, f(x0 + 0.05)), (x0, f(x0))], c=R, z=3)
p.text(4.6, -0.3, r"$f(x)=\sin^2x+\sin x$", c=B, size=7.5)
p.save("w14_vol")

# SC 7: sin x und eine Funktion g mit g -> 0
p = Plot(6.4, 3.2, (-0.3, 13.5), (-1.4, 2.2), xt=[], yt=[1, -1], xtl=[], ytl=["$1$", "$-1$"])
p.f(np.sin, 0, 13.3, c=B, label=r"$\sin x$", lab_at=11.0, lab_off=(0.1, 0.12))
p.f(lambda x: 2.0 / (1 + 0.5 * x), 0, 13.3, c=R, label="$g$", lab_at=1.2, lab_off=(0.1, 0.05))
p.save("w14_sing")

# SC 11: zwei Kreise, die sich berühren
p = Plot(4.6, 4.6, (-1.7, 3.8), (-1.7, 3.8), xt=[2], yt=[2], xl=r"$\mathrm{Re}$", yl=r"$\mathrm{Im}$", equal=True, ytl=["$2i$"])
t = np.linspace(0, 2 * np.pi, 300); r2 = np.sqrt(2)
p.curve(2 + r2 * np.cos(t), r2 * np.sin(t), c=B); p.curve(r2 * np.cos(t), 2 + r2 * np.sin(t), c=R)
p.seg((2, 0), (0, 2), c=GREY, lw=0.6, dash=(3, 2)); p.dot((2, 0), c=B); p.dot((0, 2), c=R); p.dot((1, 1), c=INK, r=3.2)
p.text(1.12, 1.12, "$1+i$", size=8)
p.save("w14_kreise")

# SC 15: Konvergenzintervalle
s = Sketch(7.2, 2.4)
def line(y, a, b, c, lab_a, lab_b):
    X = lambda v: 1.0 + (v + 3) * 0.52
    s.arrow((0.3, y), (7.0, y), lw=0.7)
    s.seg((X(a), y), (X(b), y), c=c, lw=2.2)
    for v, l in ((a, lab_a), (b, lab_b)):
        s.dot((X(v), y), c=c, open_=True, r=3.4); s.text(X(v), y + 0.15, l, c=c, ha="center", size=7.5)
    s.seg((X(0), y - 0.08), (X(0), y + 0.08), lw=0.6); s.text(X(0), y - 0.13, "$0$", ha="center", va="top", size=7)
    s.text(6.95, y - 0.12, "$x$", ha="right", va="top", size=7.5)
line(1.7, -2, 2, B, "$-2$", "$2$"); line(0.55, -1, 7, R, "$-1$", "$7$")
X = lambda v: 1.0 + (v + 3) * 0.52
for v in (-1, 2): s.seg((X(v), 0.45), (X(v), 1.8), c=GREY, lw=0.5, dash=(2, 2))
s.save("w14_intervalle")

# SC 14: Fläche unter arcsin
p = Plot(4.6, 3.6, (-0.15, 1.35), (-0.15, 1.8), xt=[1], yt=[np.pi / 2], ytl=[r"$\pi/2$"])
xx = np.linspace(0, 1, 300); p.fill(xx, np.arcsin(xx), 0, c=FILL_B)
p.f(np.arcsin, 0, 1, c=B, n=3000); p.vline(1, a=0, b=np.pi / 2, c=B, dash=None, lw=1.0)
x0 = 0.62; p.polyfill([(x0, 0), (x0 + 0.06, 0), (x0 + 0.06, np.arcsin(x0 + 0.06)), (x0, np.arcsin(x0))], c=R, z=3)
p.arrow((0.01, 0.12), (x0 - 0.01, 0.12), c=R, lw=0.6); p.text(x0 / 2, 0.15, "$x$", c=R, ha="center", size=7.5)
p.text(0.45, 0.8, r"$\arcsin x$", c=B, ha="right", size=8)
p.save("w14_arcsin")
