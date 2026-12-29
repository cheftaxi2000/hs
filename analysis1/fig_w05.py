from plot import *

# Differential: exakter Fehler (auf der Kurve) gegen linearisierten Fehler (auf der Tangente)
f = lambda x: 0.2 * x ** 2 + 0.6
df = lambda x: 0.4 * x
x0, x1 = 1.8, 3.8
p = Plot(10.0, 6.2, (0, 6.3), (0, 4.1), xt=[], yt=[])
p.f(f, 0.0, 4.15, c=B)
p.f(lambda x: f(x0) + df(x0) * (x - x0), 0.4, 4.5, c=R, lw=1.1)
for x in (x0, x1): p.vline(x, a=0, b=f(x))
p.seg((x0, f(x0)), (5.2, f(x0)), c=GREY, dash=(2, 2), lw=0.6)
tan = f(x0) + df(x0) * (x1 - x0)
p.seg((x1, f(x1)), (5.2, f(x1)), c=GREY, dash=(2, 2), lw=0.6); p.seg((x1, tan), (4.45, tan), c=GREY, dash=(2, 2), lw=0.6)
p.arrow((4.3, f(x0)), (4.3, tan), c=R, lw=1.1); p.text(4.2, (f(x0) + tan) / 2, r"$\mathrm{d}f$", c=R, ha="right", va="center", size=9)
p.arrow((5.05, f(x0)), (5.05, f(x1)), c=B, lw=1.1); p.text(5.15, (f(x0) + f(x1)) / 2, r"$\Delta f$", c=B, ha="left", va="center", size=9)
p.dot((x0, f(x0))); p.dot((x1, f(x1)), c=B); p.dot((x1, tan), c=R)
p.arrow((x0, 0.45), (x1, 0.45), c=INK, lw=0.8); p.text((x0 + x1) / 2, 0.55, r"$\Delta x = \mathrm{d}x$", ha="center", va="bottom", size=9)
p.text(x0, -0.08, r"$x_0$", ha="center", va="top"); p.text(x1, -0.08, r"$x_0+\Delta x$", ha="center", va="top")
p.text(3.45, 3.55, "Kurve", c=B, ha="right", va="center", size=8.5); p.text(2.85, 1.78, "Tangente", c=R, ha="left", va="top", size=8.5)
p.save("w05_differential")
