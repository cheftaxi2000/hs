"""Abbildungen zu den ausführlicheren Erklärungen (Kapitel 3, 10, 12, 14)."""
from figlib import *

def vv(f, p, q, label, off=(0, 0)):
    f.arrow(p, q, c=V, lw=1.4); f.text(np.array(q) + P(*off), label, c=V, size=8.5)

def kurbel():
    f = Fig(13.0, 6.2)
    s = 14.0                                   # cm je Meter
    O = P(1.2, 1.6); B = O + s * P(0.1, 0.17321); A = O + s * P(0.46056, 0.0)
    f.line(O - P(0.3, 0), O + P(8.4, 0), c=GREY, lw=0.6, dash=(5, 3))
    f.pin(O, size=0.3, gw=0.9)
    f.line(O, B, lw=3.0, cap="round", z=3); f.line(B, A, lw=3.0, cap="round", z=3)
    f.rect((A[0] - 0.45, A[1] - 0.28), (A[0] + 0.45, A[1] + 0.28))
    f.hatch((A[0] - 0.9, A[1] - 0.30), (A[0] + 0.9, A[1] - 0.30))
    for p in (B, A): f.circle(p, 0.09, fc="white", z=6)
    f.text(O + P(-0.4, 0.15), "$O$"); f.text(B + P(-0.1, 0.4), "$B$"); f.text(A + P(0.35, 0.5), "$A$")
    f.angle(O, 0.8, 0, 60, label=r"$60^\circ$")
    f.moment(O, 1.1, 80, 125, label=r"$\omega$")
    vv(f, B, B + 1.1 * P(-1.7321, 1.0), r"$\mathbf{v}_B$", (-0.25, 0.2))
    vv(f, A, A + 1.1 * P(-2.2125, 0.0), r"$\mathbf{v}_A$", (0.1, 0.35))
    f.text((O + B) / 2 + P(0.35, -0.12), "$r$"); f.text((B + A) / 2 + P(0.25, 0.3), "$l$")
    f.axes2(P(9.4, 3.6), 1.0, 1.0, "x", "y", neg=0)
    f.save("v_kurbel")

def balken():
    f = Fig(15.8, 4.6)
    L, a = 5.2, 2.0
    def lager(x0, y):
        f.text((x0 - 0.45, y + 0.25), "$A$"); f.text((x0 + L + 0.45, y + 0.25), "$B$")
    # links: System
    x0, y = 0.9, 2.1
    f.beam((x0, y), (x0 + L, y)); f.pin((x0, y), size=0.3, gw=0.8); f.roller((x0 + L, y), size=0.3, gw=0.8); lager(x0, y)
    f.arrow((x0 + a, y + 1.3), (x0 + a, y + 0.08), c=F, lw=1.6); f.text((x0 + a + 0.3, y + 1.2), "$F$", c=F)
    f.dim((x0, y - 0.9), (x0 + a, y - 0.9), "$a$", off=-0.2); f.dim((x0, y - 1.5), (x0 + L, y - 1.5), "$L$", off=-0.2)
    f.cap((x0 + L / 2, 4.35), "System", size=8.6)
    # rechts: Lager B gelöst
    x1 = 9.2; ang = 0.24
    f.line((x1, y), (x1 + L, y), c=GREY, lw=1.0, dash=(4, 3))
    end = P(x1 + L, y + L * ang)
    f.beam((x1, y), end); f.pin((x1, y), size=0.3, gw=0.8); lager(x1, y)
    pa = P(x1 + a, y + a * ang)
    f.arrow(pa + P(0, 1.2), pa + P(0, 0.08), c=F, lw=1.6); f.text(pa + P(0.3, 1.1), "$F$", c=F)
    vv(f, pa + P(-0.18, -a * ang), pa + P(-0.18, 0.0), r"$\tilde\omega a$", (-0.45, -0.25))
    vv(f, P(x1 + L + 0.2, y), P(x1 + L + 0.2, y + L * ang), r"$\tilde\omega L$", (0.55, -0.45))
    f.arrow(end + P(0, -1.1), end + P(0, -0.05), c=F, lw=1.6); f.text(end + P(-0.35, -0.85), "$B$", c=F)
    f.moment((x1, y), 0.75, 20, 80, label=r"$\tilde\omega$")
    f.cap((x1 + L / 2, 4.35), "Lager in B gelöst, als Kraft B angetragen", size=8.6)
    f.save("v_pdvl_balken")

def gerber():
    f = Fig(15.8, 7.6)
    u = 1.45; x0 = 1.2
    X = lambda x: x0 + u * x
    def punkte(y, names=True):
        for x, n in ((0, "A"), (4, "B"), (5, "G"), (8, "C")): f.text((X(x), y - 0.75), f"${n}$", size=9)
    # System
    y = 6.2
    f.beam((X(0), y), (X(8), y)); f.pin((X(0), y), size=0.28, gw=0.8); f.roller((X(4), y), size=0.28, gw=0.8); f.roller((X(8), y), size=0.28, gw=0.8)
    f.circle((X(5), y), 0.11, fc="white", z=6); punkte(y)
    f.arrow((X(6.5), y + 1.0), (X(6.5), y + 0.08), c=F, lw=1.6); f.text((X(6.5) + 0.3, y + 0.9), "$F$", c=F)
    f.text((X(8) + 1.5, y), "System", size=8.6)
    # C gelöst: nur Teil 2 dreht um G
    y = 3.9; k = 0.22
    f.line((X(5), y), (X(8), y), c=GREY, lw=1.0, dash=(4, 3))
    f.beam((X(0), y), (X(5), y)); end = P(X(8), y + 3 * u * k)
    f.beam((X(5), y), end); f.pin((X(0), y), size=0.28, gw=0.8); f.roller((X(4), y), size=0.28, gw=0.8)
    f.circle((X(5), y), 0.11, fc="white", z=6)
    p = P(X(6.5), y + 1.5 * u * k)
    f.arrow(p + P(0, 0.8), p + P(0, 0.06), c=F, lw=1.6); f.text(p + P(0.3, 0.7), "$F$", c=F)
    f.arrow(end + P(0, -0.8), end + P(0, -0.04), c=F, lw=1.6); f.text(end + P(0.3, -0.7), "$C$", c=F)
    punkte(y); f.text((X(8) + 1.5, y + 0.4), "C gelöst", size=8.6)
    # B gelöst: beide Teile bewegen sich
    y = 1.3; k = 0.13
    f.line((X(0), y), (X(8), y), c=GREY, lw=1.0, dash=(4, 3))
    g = P(X(5), y + 5 * u * k)
    f.beam((X(0), y), g); f.beam(g, (X(8), y)); f.pin((X(0), y), size=0.28, gw=0.8); f.roller((X(8), y), size=0.28, gw=0.8)
    f.circle(g, 0.11, fc="white", z=6)
    b = P(X(4), y + 4 * u * k)
    f.arrow(b + P(0, -0.8), b + P(0, -0.04), c=F, lw=1.6); f.text(b + P(0.3, -0.62), "$B$", c=F)
    p = P(X(6.5), y + 2.5 * u * k)
    f.arrow(p + P(0, 0.85), p + P(0, 0.06), c=F, lw=1.6); f.text(p + P(0.3, 0.75), "$F$", c=F)
    punkte(y); f.text((X(8) + 1.5, y + 0.4), "B gelöst", size=8.6)
    f.dim((X(0), 0.35), (X(4), 0.35), "$4a$", off=-0.1); f.dim((X(4), 0.35), (X(5), 0.35), "$a$", off=-0.1)
    f.dim((X(5), 0.35), (X(6.5), 0.35), "$1.5a$", off=-0.1); f.dim((X(6.5), 0.35), (X(8), 0.35), "$1.5a$", off=-0.1)
    f.save("v_pdvl_gerber")

def bereich():
    f = Fig(15.8, 5.2)
    al = 30
    def szene(x0, fr_up, titel, flab):
        o = P(x0, 0.7); e = pol(o, 6.0, al)
        f.poly([o, (e[0], o[1]), e], fc=LIGHT)
        f.angle(o, 1.1, 0, al, label=r"$\alpha$")
        u = unit(e - o); n = nrm(u)
        c = o + u * 3.0 + n * 0.55
        f.poly([c - u * 0.6 - n * 0.5, c + u * 0.6 - n * 0.5, c + u * 0.6 + n * 0.5, c - u * 0.6 + n * 0.5], fc="white", z=3)
        f.arrow(c - u * 2.0, c - u * 0.65, c=F, lw=1.6); f.text(c - u * 2.0 + P(-0.1, 0.3), "$F$", c=F)
        f.arrow(c, c + P(0, -1.5), c=F, lw=1.4); f.text(c + P(0.3, -1.3), "$G$", c=F)
        f.arrow(c - n * 0.5 + u * 0.2, c + n * 1.1 + u * 0.2, c=F, lw=1.4); f.text(c + n * 1.35 + u * 0.2, "$N$", c=F)
        q = c - n * 0.66 + u * (0.55 if fr_up else 1.9)
        a, b = (q, q + u * 1.35) if fr_up else (q, q - u * 1.35)
        f.arrow(a, b, c=V, lw=1.5); f.text((a + b) / 2 - n * 0.42, "$F_R$", c=V)
        f.cap((x0 + 2.6, 4.95), titel, size=8.8); f.cap((x0 + 2.6, 4.5), flab, size=8.4)
    szene(0.5, True, "F klein: Klotz will abwärts", "Reibung zeigt hangaufwärts")
    szene(8.9, False, "F gross: Klotz will aufwärts", "Reibung zeigt hangabwärts")
    f.save("v_reib_bereich")

def verlauf():
    f = Fig(13.0, 10.6)
    u = 2.4; x0 = 1.6
    X = lambda x: x0 + u * x
    y = 8.9
    f.beam((X(0), y), (X(4), y)); f.pin((X(0), y), size=0.3, gw=0.8); f.roller((X(4), y), size=0.3, gw=0.8)
    f.dload(X(0), X(2), y + 0.06, 0.7, n=8); f.text((X(1), y + 1.05), r"$q_0 = 5$ kN/m", c=F, size=8.6)
    f.arrow((X(3), y + 1.2), (X(3), y + 0.08), c=F, lw=1.6); f.text((X(3) + 0.75, y + 1.1), r"$F = 8$ kN", c=F, size=8.6)
    f.text((X(0) - 0.45, y + 0.2), "$A$"); f.text((X(4) + 0.45, y + 0.2), "$B$")
    for x in (0, 1, 2, 3, 4):
        f.text((X(x), y - 0.75), f"${x}$" + (" m" if x == 4 else ""), size=8)
    # Querkraft
    yq = 5.2; k = 0.17
    pts = [(0, -9.5), (2, 0.5), (3, 0.5), (3, 8.5), (4, 8.5)]
    f.poly([(X(0), yq)] + [(X(x), yq + k * q) for x, q in pts] + [(X(4), yq)], fc="#dfe9f4", ec=V, lw=1.1, z=1)
    f.line((X(0), yq), (X(4), yq), c=GREY, lw=0.6); f.text((X(0) - 0.8, yq), "$Q_y$", size=9)
    f.text((X(0) + 0.5, yq - 1.75), "$-9.5$", c=V, size=8.4); f.text((X(2.5), yq + 0.38), "$0.5$", c=V, size=8.4); f.text((X(3.5), yq + 1.75), "$8.5$", c=V, size=8.4)
    f.text((X(1.9) - 0.1, yq + 0.5), "Nullstelle 1.9", size=8)
    # Moment
    ym = 1.0; k = 0.24
    xs = np.linspace(0, 2, 50)
    pts = [(x, 10 - 0.5 * x - 2.5 * (2 - x) ** 2) for x in xs] + [(3, 8.5), (4, 0)]
    f.poly([(X(0), ym)] + [(X(x), ym + k * m) for x, m in pts] + [(X(4), ym)], fc="#dff0e8", ec=M, lw=1.1, z=1)
    f.line((X(0), ym), (X(4), ym), c=GREY, lw=0.6); f.text((X(0) - 0.8, ym), "$M_z$", size=9)
    f.text((X(1.75), ym + 2.6), r"$M_{\max} = 9.03$ kNm", c=M, size=8.4); f.text((X(3) + 0.45, ym + 2.3), "$8.5$", c=M, size=8.4)
    for x in (1.9, 3): f.guide((X(x), 0.6), (X(x), 8.5))
    f.save("v_schnittverlauf")

if __name__ == "__main__":
    import sys, figlib
    figlib.PNG = sys.argv[1]; os.makedirs(figlib.PNG, exist_ok=True)
    kurbel(); balken(); gerber(); bereich(); verlauf()
