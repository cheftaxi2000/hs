from figlib import *

# ---------- Moment bezüglich einer Achse: Definition ----------
def achsmoment():
    f = Fig(15.8, 6.6)
    o = P(5.2, 0.55)
    Q = lambda *v: f.proj(o, *v)
    zB, zB2 = 0.5, 2.75
    A3 = np.array([0.0, -3.0, 1.6]); F3 = np.array([1.9, 0.0, 0.8])
    # Ebene durch Achse und A
    f.poly([Q(0, -3.7, -0.1), Q(0, 0.9, -0.1), Q(0, 0.9, 5.5), Q(0, -3.7, 5.5)], fc="#f4f4f4", ec="none", z=0)
    f.line(Q(0, 0, -0.35), Q(0, 0, 5.9), c=GREY, lw=0.8, dash=(7, 3, 1.5, 3), z=1)
    f.text(Q(0, 0, 5.9), r"$\zeta$", dx=0.25, dy=0.1, size=10)
    f.arrow(Q(0, 0, 5.0), Q(0, 0, 5.75), c=INK, lw=1.3); f.text(Q(0, 0, 5.4), r"$\mathbfit{e}_\zeta$", dx=0.42, size=9.5)
    B, B2, A = Q(0, 0, zB), Q(0, 0, zB2), Q(*A3)
    k = 0.3
    MB = np.cross(A3 - [0, 0, zB], F3) * k; MB2 = np.cross(A3 - [0, 0, zB2], F3) * k
    # Hebel
    f.arrow(B, A, c=INK, lw=0.8); f.arrow(B2, A, c=INK, lw=0.8)
    f.text((B + A) / 2, r"$\overrightarrow{BA}$", dx=0.05, dy=-0.38, size=9)
    f.text((B2 + A) / 2, r"$\overrightarrow{B'A}$", dx=0.1, dy=0.38, size=9)
    # Kraft
    f.arrow(A, Q(*(A3 + F3)), c=F, lw=1.7); f.text(Q(*(A3 + F3)), r"$\mathbfit{F}$", c=F, dx=-0.3, dy=0.05)
    f.dot(A); f.text(A, "$A$", dx=-0.05, dy=0.35)
    # Lot vom Kraftpfeil auf die Ebene (zeigt: F steht aus der Ebene heraus)
    foot = Q(0, A3[1] + F3[1], A3[2] + F3[2])
    f.line(A, foot, c=F, lw=0.6, dash=(2, 2)); f.line(Q(*(A3 + F3)), foot, c=F, lw=0.6, dash=(2, 2))
    # Momente
    tipB = Q(*(np.array([0, 0, zB]) + MB)); tipB2 = Q(*(np.array([0, 0, zB2]) + MB2))
    pB = Q(0, 0, zB + MB[2]); pB2 = Q(0, 0, zB2 + MB2[2])
    for tp, pp in ((tipB, pB), (tipB2, pB2)): f.guide(tp, pp)
    f.mvec(B, tipB, lw=1.6); f.mvec(B2, tipB2, lw=1.6)
    f.text(tipB, r"$\mathbfit{M}_B$", c=M, dx=0.45, dy=0.05)
    f.text(tipB2, r"$\mathbfit{M}_{B'}$", c=M, dx=-0.5, dy=0.1)
    f.line(B, pB, c=M, lw=4.0, z=4); f.line(B2, pB2, c=M, lw=4.0, z=4)
    f.text((B + pB) / 2, r"$M_\zeta$", c=M, dx=0.42, dy=-0.15, size=10)
    f.text((B2 + pB2) / 2, r"$M_\zeta$", c=M, dx=0.42, dy=-0.15, size=10)
    f.dot(B); f.dot(B2); f.text(B, "$B$", dx=0.3, dy=-0.25); f.text(B2, "$B'$", dx=0.35, dy=-0.2)
    # Erklärung rechts
    x0 = 12.0
    f.text((x0, 5.7), r"$M_\zeta = \mathbfit{e}_\zeta\cdot\mathbfit{M}_B$", size=11.5)
    f.cap((x0, 4.95), "= Länge des Schattens von $\\mathbf{M}_B$", size=8.8)
    f.cap((x0, 4.5), "auf der Achse (dicke grüne Strecke)", size=8.8)
    f.cap((x0, 3.55), "Anderer Achsenpunkt $B'$: anderer Vektor,", size=8.8)
    f.cap((x0, 3.1), r"$\mathbf{M}_{B'} = \mathbf{M}_B + \overrightarrow{B'B}\times\mathbf{F}$", size=9.5)
    f.cap((x0, 2.2), "Der Zusatzterm steht senkrecht zur Achse.", size=8.8)
    f.cap((x0, 1.75), "Er ändert den Schatten nicht: beide", size=8.8)
    f.cap((x0, 1.3), "grünen Strecken sind gleich lang.", size=8.8)
    f.cap((x0, 0.45), "($\\mathbf{F}$ zeigt schräg aus der grauen Ebene heraus.)", size=8.0, c=GREY)
    f.save("k06_achsmoment")

# ---------- Moment bezüglich einer Achse: Tür ----------
def achstuer():
    f = Fig(15.8, 6.3)
    W, H, hy, hz = 2.6, 3.6, 2.2, 1.75
    texts = [("parallel zur Achse", r"$M_\zeta = 0$", False),
             ("Wirkungslinie trifft die Achse", r"$M_\zeta = 0$", False),
             ("quer zur Achse, Hebelarm $a$", r"$M_\zeta = a\,F$", True)]
    for i, ox in enumerate((1.4, 6.6, 11.8)):
        o = P(ox, 1.4); Q = lambda *v: f.proj(o, *v)
        f.poly([Q(0, 0, 0), Q(0, W, 0), Q(0, W, H), Q(0, 0, H)], fc=LIGHT, lw=1.0, z=1)
        f.poly([Q(0, W, 0), Q(-0.16, W, 0), Q(-0.16, W, H), Q(0, W, H)], fc=MID, lw=0.7, z=0)
        f.poly([Q(0, 0, H), Q(-0.16, 0, H), Q(-0.16, W, H), Q(0, W, H)], fc=MID, lw=0.7, z=0)
        f.line(Q(0, 0, -0.55), Q(0, 0, H + 0.75), c=GREY, lw=0.8, dash=(7, 3, 1.5, 3), z=2)
        f.text(Q(0, 0, H + 0.75), r"$\zeta$", dx=-0.25, dy=0.05, size=9.5)
        for zz in (0.6, 2.9): f.rect(Q(0, -0.06, zz), Q(0, 0.1, zz + 0.32), fc=INK, ec=INK, lw=0.5, z=3)
        h = Q(0, hy, hz); f.circle(h, 0.08, fc=INK, z=4)
        f.ell(o, (0, 0, 0), W, 90, 35, col=GREY, lw=0.6, dash=(3, 3))
        if i == 0:
            f.arrow(h, h + P(0, 1.35), c=F, lw=1.7); f.text(h + P(0, 1.35), r"$\mathbfit{F}$", c=F, dx=0.3, dy=0.0)
        elif i == 1:
            e = Q(0, hy - 1.35, hz); f.arrow(h, e, c=F, lw=1.7); f.text(e, r"$\mathbfit{F}$", c=F, dx=0.05, dy=0.3)
            f.line(e, Q(0, 0, hz), c=F, lw=0.8, dash=(3, 2)); f.dot(Q(0, 0, hz), 0.07, c=F)
        else:
            e = Q(1.9, hy, hz); f.arrow(h, e, c=F, lw=1.7); f.text(e, r"$\mathbfit{F}$", c=F, dx=-0.25, dy=-0.2)
            f.ell(o, (0, 0, hz), hy, 90, 45, col=F, lw=0.6, dash=(2, 2))
            f.ell(o, (0, 0, H + 0.35), 0.45, 120, 400, col=M, lw=1.3, arrow=True)
            f.dim(Q(0, 0, 0), Q(0, hy, 0), "$a$", off=-0.35, size=8.5)
        f.cap((ox + 1.1, 0.35), texts[i][0], size=8.6)
        f.text((ox + 1.1, -0.15), texts[i][1], size=9.5, c=M if texts[i][2] else INK)
        f.text(Q(0, W, H) + P(0.3, 0.45), "dreht" if texts[i][2] else "dreht nicht", c=M if texts[i][2] else GREY, size=8.5)
    f.save("k06_achstuer")

# ---------- Statische Äquivalenz: Leistungstest ----------
def aequiv():
    f = Fig(15.8, 5.3)
    a1, a2, L = 1.0, 3.1, 3.9
    y = 3.3; k = 0.36
    def panel(x0, loads, txt, ok):
        f.beam((x0, y), (x0 + L, y), c=GREY, lw=5)
        f.dot((x0, y), 0.08); f.text((x0, y), "$P$", dx=-0.1, dy=0.75, size=9)
        for xa, n in loads:
            hgt = 1.0 * n
            f.arrow((x0 + xa, y + 0.1 + hgt), (x0 + xa, y + 0.1), c=F, lw=1.6)
            f.text((x0 + xa, y + 0.1 + hgt), r"$\mathbfit{F}$" if n == 1 else r"$2\mathbfit{F}$", c=F, dx=0.0, dy=0.25, size=9)
            f.arrow((x0 + xa, y - 0.1), (x0 + xa, y - 0.1 - k * xa), c=V, lw=1.4)
        f.line((x0, y - 0.1), (x0 + L, y - 0.1 - k * L), c=V, lw=0.6, dash=(3, 2))
        f.moment(P(x0, y), 0.42, 120, -60, col=V)
        f.cap((x0 + L / 2, 1.15), "Leistung bei Drehung um $P$:", size=8.3)
        f.text((x0 + L / 2, 0.6), txt, size=9.3, c=INK)
        f.text((x0 + L / 2, 0.05), "gleich" if ok else "verschieden", size=8.5, c=M if ok else F)
    panel(0.3, [(a1, 1), (a2, 1)], r"$\omega F\,a_1 + \omega F\,a_2$", True)
    f.text((5.2, y), r"$\equiv$", size=17)
    panel(5.85, [((a1 + a2) / 2, 2)], r"$\omega\,2F\,\frac{a_1 + a_2}{2}$", True)
    f.text((10.6, y), r"$\equiv$", size=17); f.line((10.35, y - 0.38), (10.85, y + 0.38), c=F, lw=1.4, z=10)
    panel(11.4, [(a2, 2)], r"$\omega\,2F\,a_2$", False)
    f.text((1.6, y + 1.6), "", size=8)
    f.save("k06_aequiv")

# ---------- Kräftepolygon ----------
def polygon():
    f = Fig(15.8, 4.6)
    f.potato((3.2, 2.3), 5.2, 3.6, ang=6, seed=3)
    Fs = [((1.5, 1.6), (1.3, 0.5), "1"), ((3.6, 3.3), (0.3, 1.0), "2"), ((4.3, 1.4), (-0.8, 0.6), "3")]
    for p, v, n in Fs:
        f.dot(p, 0.06); f.arrow(p, P(*p) + P(*v), c=F, lw=1.5)
        f.text(P(*p) + P(*v), rf"$\mathbfit{{F}}_{n}$", c=F, dx=0.3, dy=0.22 if n == "3" else 0.1, size=9.5)
    f.text((7.2, 2.3), r"$\Rightarrow$", size=15)
    s = P(8.6, 0.8); q = s.copy()
    for p, v, n in Fs:
        f.arrow(q, q + P(*v) * 1.35, c=F, lw=1.5)
        m = q + P(*v) * 0.675; nn = nrm(P(*v))
        f.text(m - nn * 0.32, rf"$\mathbfit{{F}}_{n}$", c=F, size=9.5); q = q + P(*v) * 1.35
    f.arrow(s, q, c=INK, lw=2.2); f.text((s + q) / 2, r"$\mathbfit{R}$", dx=0.35, dy=-0.25, size=10.5)
    f.cap((13.4, 3.6), "Pfeile aneinanderhängen,", size=8.6); f.cap((13.4, 3.15), "Reihenfolge beliebig.", size=8.6)
    f.cap((13.4, 2.25), "$\\mathbf{R}$ vom Anfang des ersten", size=8.6); f.cap((13.4, 1.8), "zur Spitze des letzten Pfeils.", size=8.6)
    f.cap((13.4, 0.9), "$\\mathbf{R}$ hat (noch) keinen Angriffspunkt.", size=8.6, c=GREY)
    f.save("k06_polygon")

# ---------- Halbkreisförmiger Draht ----------
def halbkreis():
    f = Fig(15.8, 5.0)
    c, r = P(4.0, 1.2), 2.7
    f.arc(c, r, 0, 180, lw=2.6)
    for a in np.linspace(10, 170, 9):
        p = pol(c, r, a); f.arrow(p, p - (p - c) / r * 0.75, c=F, lw=1.1)
    f.dot(c, 0.09); f.text(c, "$M$", dx=0.0, dy=-0.38)
    # symmetrisches Paar
    for a, s in ((35, 1), (145, -1)):
        p = pol(c, r, a); u = -(p - c) / r * 1.5; e = p + u
        f.arrow(p, P(e[0], p[1]), c=F, lw=0.8, dash=(3, 2)); f.arrow(P(e[0], p[1]), e, c=F, lw=0.8, dash=(3, 2))
    f.arc(c, r, 62, 74, col=F, lw=4.2)
    f.text(pol(c, r + 0.4, 68), r"$r\,\mathrm{d}\varphi$", c=F, size=8.5)
    f.guide((c[0] - r, c[1]), (c[0] - r, 0.45)); f.guide((c[0] + r, c[1]), (c[0] + r, 0.45))
    f.dim((c[0] - r, 0.45), (c[0] + r, 0.45), "$2r$ (Projektion des Drahtes)", off=0.0, size=8.3)
    f.line(c, pol(c, r - 0.05, 68), c=GREY, lw=0.5, dash=(3, 2)); f.line(c, (c[0] + r, c[1]), c=GREY, lw=0.5)
    f.angle(c, 0.7, 0, 68, label=r"$\varphi$", lr=1.0, size=8.5)
    f.arrow((8.6, 3.6), (8.6, 1.6), c=F, lw=2.1); f.text((8.6, 2.6), r"$\mathbfit{R}$", c=F, dx=0.35, size=10.5)
    f.cap((12.2, 4.1), "Gestrichelt: Die waagrechten Anteile", size=8.6)
    f.cap((12.2, 3.65), "symmetrischer Paare heben sich auf.", size=8.6)
    f.cap((12.2, 2.75), "$R_x = 0, \\quad R_y = -2fr$", size=9.5)
    f.cap((12.2, 1.85), "Betrag = Kraftdichte $\\times$ Länge der", size=8.6)
    f.cap((12.2, 1.4), "Projektion senkrecht zu $\\mathbf{R}$ ($2r$)", size=8.6)
    f.save("k06_halbkreis")

# ---------- Grundverfahren der graphischen Statik ----------
def graphisch():
    f = Fig(15.8, 5.2)
    f.potato((4.6, 2.5), 8.0, 4.4, ang=-4, seed=12)
    S = P(5.6, 2.9); A1 = P(1.7, 1.6); A2 = P(7.2, 0.9)
    u1, u2 = unit(S - A1), unit(S - A2); F1, F2 = u1 * 1.45, u2 * 1.25
    f.line(A1 - u1 * 0.5, S + u1 * 1.9, c=GREY, lw=0.6, dash=(5, 3)); f.line(A2 - u2 * 0.4, S + u2 * 1.6, c=GREY, lw=0.6, dash=(5, 3))
    f.arrow(A1, A1 + F1, c=F, lw=1.6); f.text(A1 + F1, r"$\mathbfit{F}_1$", c=F, dx=-0.1, dy=0.35)
    f.arrow(A2, A2 + F2, c=F, lw=1.6); f.text(A2 + F2, r"$\mathbfit{F}_2$", c=F, dx=0.4, dy=0.0)
    f.dot(A1); f.dot(A2); f.text(A1, "$A_1$", dx=-0.1, dy=-0.38); f.text(A2, "$A_2$", dx=0.35, dy=-0.25)
    # in S verschoben
    f.arrow(S, S + F1, c=F, lw=1.1, dash=(4, 2)); f.arrow(S, S + F2, c=F, lw=1.1, dash=(4, 2))
    f.line(S + F1, S + F1 + F2, c=GREY, lw=0.6, dash=(2, 2)); f.line(S + F2, S + F1 + F2, c=GREY, lw=0.6, dash=(2, 2))
    R = F1 + F2; uR = unit(R)
    f.line(S - uR * 2.7, S + uR * 2.0, c=INK, lw=0.6, dash=(7, 3, 1.5, 3))
    f.arrow(S, S + R, c=INK, lw=2.1); f.text(S + R, r"$\mathbfit{R}$", dx=0.35, dy=0.05, size=10.5)
    f.arrow(S - uR * 2.5, S - uR * 2.5 + R, c=INK, lw=1.1, dash=(4, 2))
    f.dot(S, 0.08); f.text(S, "$S$", dx=0.35, dy=-0.2)
    x0 = 12.4
    f.cap((x0, 4.5), "1. Beide Kräfte längs ihrer", size=8.6); f.cap((x0, 4.08), "Wirkungslinien nach $S$ schieben.", size=8.6)
    f.cap((x0, 3.2), "2. In $S$ addieren (Parallelogramm).", size=8.6)
    f.cap((x0, 2.3), "3. $\\mathbf{R}$ darf längs ihrer eigenen", size=8.6); f.cap((x0, 1.88), "Wirkungslinie weiterwandern.", size=8.6)
    f.save("k06_graphisch")

# ---------- Zwei und drei Kräfte im Gleichgewicht ----------
def gleichgewicht():
    f = Fig(15.8, 5.0)
    # 1: gleiche Wirkungslinie
    f.beam((0.8, 3.0), (4.0, 3.0), c=GREY, lw=5)
    f.arrow((0.8, 3.0), (-0.3, 3.0), c=F, lw=1.6); f.arrow((4.0, 3.0), (5.1, 3.0), c=F, lw=1.6)
    f.text((-0.3, 3.0), r"$-\mathbfit{F}$", c=F, dx=0.1, dy=0.35); f.text((5.1, 3.0), r"$\mathbfit{F}$", c=F, dx=-0.1, dy=0.35)
    f.cap((2.4, 1.6), "dieselbe Wirkungslinie:", size=8.6); f.text((2.4, 1.1), "Gleichgewicht", c=M, size=9)
    # 2: versetzt
    f.potato((7.9, 3.0), 3.0, 2.0, seed=2)
    f.arrow((6.9, 2.4), (5.9, 2.4), c=F, lw=1.6); f.arrow((8.9, 3.6), (9.9, 3.6), c=F, lw=1.6)
    f.text((5.9, 2.4), r"$-\mathbfit{F}$", c=F, dx=0.05, dy=-0.35); f.text((9.9, 3.6), r"$\mathbfit{F}$", c=F, dx=-0.1, dy=0.35)
    f.guide((5.7, 2.4), (10.2, 2.4)); f.guide((5.7, 3.6), (10.2, 3.6))
    f.moment(P(7.9, 3.0), 0.45, 230, -60, col=M)
    f.cap((7.9, 1.6), "versetzt: ein Kräftepaar bleibt,", size=8.6); f.text((7.9, 1.1), "kein Gleichgewicht", c=F, size=9)
    # 3: drei Kräfte durch einen Punkt
    S = P(12.5, 3.0)
    dirs = [(-1.0, -0.55), (1.0, -0.35), (0.05, 1.0)]; mags = [1.3, 1.25, 0.0]
    v1 = unit(dirs[0]) * 1.3; v2 = unit(dirs[1]) * 1.25; v3 = -(v1 + v2)
    f.potato((12.5, 2.9), 3.6, 2.5, seed=9)
    for v, lab, back in ((v1, "1", 1.4), (v2, "2", 1.4), (v3, "3", 1.0)):
        A = S - unit(v) * back * 0.0 + unit(v) * 0.5 * 0
        st = S - unit(v) * (-0.55)
        f.guide(S - unit(v) * 0.6, S + unit(v) * 1.9)
        f.arrow(S + unit(v) * 0.55, S + unit(v) * 0.55 + v, c=F, lw=1.5)
        f.dot(S + unit(v) * 0.55, 0.05)
        f.text(S + unit(v) * 0.55 + v, rf"$\mathbfit{{F}}_{lab}$", c=F, dx=0.2 if v[0] > 0 else -0.2, dy=0.28)
    f.dot(S, 0.07); f.text(S, "$S$", dx=-0.3, dy=0.25, size=9)
    t0 = P(14.95, 4.45); t1 = t0 + v1 * 0.55; t2 = t1 + v2 * 0.55
    f.arrow(t0, t1, c=F, lw=1.0); f.arrow(t1, t2, c=F, lw=1.0); f.arrow(t2, t0, c=F, lw=1.0)
    f.cap((12.5, 1.0), "Wirkungslinien durch einen Punkt,", size=8.6); f.cap((12.5, 0.55), "Kräftedreieck (rechts oben) geschlossen", size=8.6)
    f.save("k06_gleichgewicht")

# ---------- Das Kräftepaar ist ein freier Vektor ----------
def paarfrei():
    f = Fig(15.8, 3.6)
    xs = [1.4, 4.6, 7.8, 11.0, 14.2]
    for i, x in enumerate(xs):
        f.potato((x, 1.9), 2.7, 2.2, seed=7)
        if i < 4: f.text((x + 1.6, 1.9), "$=$", size=13)
    def pair(c, b, L, ang, lab="F"):
        c = np.array(c); d = np.array([np.cos(rad(ang)), np.sin(rad(ang))]); n = nrm(d)
        p1 = c - n * b / 2 - d * L / 2; p2 = c + n * b / 2 + d * L / 2
        f.arrow(p1, p1 + d * L, c=F, lw=1.4); f.arrow(p2, p2 - d * L, c=F, lw=1.4)
    pair((1.4, 1.9), 1.2, 1.0, 90); pair((4.3, 2.2), 1.2, 1.0, 90); pair((7.8, 1.9), 1.2, 1.0, 0)
    f.arrow((10.85, 1.4), (10.85, 2.4), c=F, lw=2.2); f.arrow((11.15, 2.4), (11.15, 1.4), c=F, lw=2.2)
    f.moment(P(14.2, 1.9), 0.55, 160, -140, col=M); f.text((14.2, 1.9), "$M$", c=M, size=10)
    for x, t in zip(xs, ["$b\\,F$", "verschoben", "gedreht", "$\\frac{b}{2}\\cdot 2F$", "nur $M = bF$"]):
        f.cap((x, 0.25), t, size=8.4)
    f.save("k06_paarfrei")

achsmoment(); achstuer(); aequiv(); polygon(); halbkreis(); graphisch(); gleichgewicht(); paarfrei()
