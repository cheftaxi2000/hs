from figlib import *

def rot(v, ang):
    a = rad(ang); return np.array([v[0] * np.cos(a) - v[1] * np.sin(a), v[0] * np.sin(a) + v[1] * np.cos(a)])

def centroid(pts):
    pts = np.array(pts, float); x, y = pts[:, 0], pts[:, 1]; x1, y1 = np.roll(x, -1), np.roll(y, -1)
    cr = x * y1 - x1 * y; A = cr.sum() / 2
    return np.array([((x + x1) * cr).sum() / (6 * A), ((y + y1) * cr).sum() / (6 * A)])

# ==================== Kapitel 7 ====================
def mittelpunkt():
    f = Fig(15.8, 5.4)
    rel = [P(-1.6, -0.4), P(0.1, 0.8), P(1.5, -0.6)]; Fm = [1.0, 1.6, 0.7]
    S = sum(F_ * p for F_, p in zip(Fm, rel)) / sum(Fm)
    for c, ang, t in ((P(3.0, 3.0), 0, "alle Kräfte senkrecht"), (P(10.4, 3.0), 50, "alle gemeinsam um $50^\\circ$ gedreht")):
        f.potato(c, 5.2, 3.0, seed=13, fc="#f2f2f2")
        d = rot(P(0, -1), ang)
        for p, F_, i in zip(rel, Fm, (1, 2, 3)):
            A = c + p; f.dot(A, 0.06, z=6); f.arrow(A, A + d * F_ * 1.0, c=F, lw=1.4, z=5)
            f.text(A + d * F_ * 1.0, rf"$\mathbfit{{F}}_{i}$", c=F, dx=0.3, dy=0.0, size=9)
        Sp = c + S
        f.line(Sp - d * 1.4, Sp + d * 2.9, c=INK, lw=0.7, dash=(7, 3, 1.5, 3), z=4)
        f.arrow(Sp, Sp + d * 1.7, c=INK, lw=2.0, z=5); f.text(Sp + d * 1.7, r"$\mathbfit{R}$", dx=-0.35, dy=0.0, size=10)
        f.dot(Sp, 0.09, c=F, z=7); f.text(Sp, "$S$", c=F, dx=-0.3, dy=0.3)
        f.cap((c[0], 0.0), t, size=8.5)
    f.text((6.75, 3.0), r"$\Rightarrow$", size=15)
    f.save("k07_mittelpunkt")

def wippe():
    f = Fig(15.8, 4.6)
    s = 1.6; x1 = 1.6; x2 = x1 + 3 * s; xp = x1 + 1.2 * s; y = 2.0
    f.beam((x1 - 0.6, y), (x2 + 0.6, y), lw=4.5, c="#8a6a4a")
    f.pin(P(xp, y - 0.08), size=0.55, gw=1.4)
    for x, m, h in ((x1, "30 kg", 1.5), (x2, "20 kg", 1.0)):
        f.rect((x - 0.45, y + 0.1), (x + 0.45, y + 0.95), fc=LIGHT, lw=0.9, z=3); f.text((x, y + 0.53), m, size=7.8)
        f.arrow((x, y - 0.12), (x, y - 0.12 - h), c=F, lw=1.6, z=5)
    f.text((x1 - 0.45, y - 0.9), r"$G_1$", c=F, size=9); f.text((x2 + 0.45, y - 0.65), r"$G_2$", c=F, size=9)
    f.dim((x1, y - 1.45), (xp, y - 1.45), "1.2 m", off=0.0, size=8.5); f.dim((xp, y - 1.45), (x2, y - 1.45), "1.8 m", off=0.0, size=8.5)
    x0 = 12.4
    f.cap((x0, 3.4), "Kräftemittelpunkt = Drehpunkt:", size=8.8)
    f.cap((x0, 2.8), "$x_S = \\frac{0\\cdot 30 + 3\\cdot 20}{30 + 20} = 1.2$ m", size=9.2)
    f.cap((x0, 1.9), "Hebelgesetz:", size=8.8); f.cap((x0, 1.4), "1.2 m $\\cdot$ 300 N = 1.8 m $\\cdot$ 200 N", size=9)
    f.save("k07_wippe")

def aufhaengen():
    f = Fig(15.8, 5.6)
    body = [P(0, 0), P(2.6, 0), P(2.6, 0.8), P(0.8, 0.8), P(0.8, 2.6), P(0, 2.6)]
    c = centroid(body); P1, P2 = body[5], body[2]
    def hang(H, Pb, lab):
        th = np.degrees(np.arctan2(*(c - Pb)[::-1])); a = -90 - th
        pts = [H + rot(p - Pb, a) for p in body]; Sx = H + rot(c - Pb, a)
        f.poly(pts, fc=LIGHT, lw=1.0, z=2)
        f.line(H, H + P(0, 0.75), lw=0.8); f.ground(H[0] - 0.5, H[0] + 0.5, H[1] + 0.75, side=1)
        f.hinge(H, 0.07)
        f.line(H, H + P(0, -3.9), c=F, lw=0.8, dash=(5, 3), z=4)
        f.dot(Sx, 0.08, c=F, z=6); f.text(H, lab, dx=0.35, dy=0.15, size=9)
    hang(P(2.0, 4.6), P1, "$P_1$"); hang(P(6.6, 4.6), P2, "$P_2$")
    f.cap((2.0, 0.15), "an $P_1$ aufgehängt", size=8.4); f.cap((6.6, 0.15), "an $P_2$ aufgehängt", size=8.4)
    o = P(10.6, 1.4)
    pts = [o + p for p in body]; f.poly(pts, fc=LIGHT, lw=1.0, z=2)
    for Pb in (P1, P2):
        u = unit(c - Pb); f.line(o + Pb - u * 0.3, o + c + u * 1.4, c=F, lw=0.8, dash=(5, 3), z=4)
    f.dot(o + c, 0.09, c=F, z=6); f.text(o + c, "$S$", c=F, dx=0.3, dy=0.25)
    f.text(o + P1, "$P_1$", dx=-0.3, dy=0.2, size=9); f.text(o + P2, "$P_2$", dx=0.35, dy=0.15, size=9)
    f.cap((12.2, 0.6), "Lote übertragen: Schnittpunkt $= S$", size=8.4)
    f.save("k07_aufhaengen")

def trapez():
    f = Fig(15.8, 4.6)
    L = 3.6; y = 1.4; q1, q2 = 0.7, 1.7
    def beam(x0, h0, h1, lab):
        f.beam((x0, y), (x0 + L, y), lw=3.2)
        f.dload(x0, x0 + L, y + 0.05, h0, h1, n=8)
        f.cap((x0 + L / 2, 0.35), lab, size=8.3)
    beam(0.4, q1, q2, "Trapezlast")
    f.text((4.55, y + 0.7), "$=$", size=14)
    beam(5.1, q1, q1, "Rechteck: $q_1 L$ in der Mitte")
    f.arrow((5.1 + L / 2, y + 2.6), (5.1 + L / 2, y + 0.85), c=INK, lw=1.8); f.text((5.1 + L / 2, y + 2.75), r"$R_1$", size=9.5)
    f.text((9.25, y + 0.7), "$+$", size=14)
    f.dload(9.8, 9.8 + L, y + 0.05, 0.0, q2 - q1, n=8); f.beam((9.8, y), (9.8 + L, y), lw=3.2)
    f.cap((9.8 + L / 2, 0.35), "Dreieck: $(q_2 - q_1)L/2$ bei $2L/3$", size=8.3)
    xr = 9.8 + 2 * L / 3; f.arrow((xr, y + 2.6), (xr, y + 1.15), c=INK, lw=1.8); f.text((xr, y + 2.75), r"$R_2$", size=9.5)
    f.text((0.15, y + q1 / 2 + 0.1), "$q_1$", c=F, size=8.5); f.text((0.4 + L + 0.3, y + q2 / 2 + 0.2), "$q_2$", c=F, size=8.5)
    f.save("k07_trapez")

# ==================== Kapitel 8 ====================
def reibfrei():
    f = Fig(15.8, 4.2)
    for x0, rough in ((1.0, False), (9.0, True)):
        f.ground(x0 - 0.5, x0 + 5.0, 1.2)
        f.rect((x0 + 1.0, 1.2), (x0 + 3.4, 2.6), fc=LIGHT, lw=1.0)
        Z = P(x0 + 2.2, 1.2)
        if not rough:
            f.arrow(Z, Z + P(0, 1.9), c=F, lw=1.7, z=5); f.text(Z + P(0, 1.9), r"$\mathbfit{N}$", c=F, dx=0.3, dy=0.0)
            f.cap((x0 + 2.2, 0.3), "reibungsfrei: Kontaktkraft senkrecht", size=8.5)
        else:
            f.arrow(Z, Z + P(0, 1.9), c=F, lw=0.9, dash=(4, 2), z=5); f.arrow(Z, Z + P(-1.0, 0), c=F, lw=0.9, dash=(4, 2), z=5)
            f.arrow(Z, Z + P(-1.0, 1.9), c=F, lw=1.7, z=5)
            f.text(Z + P(0, 1.9), r"$\mathbfit{N}$", c=F, dx=0.3, dy=0.0, size=9); f.text(Z + P(-1.0, 0), r"$\mathbfit{F}_R$", c=F, dx=-0.15, dy=-0.35, size=9)
            f.text(Z + P(-1.0, 1.9), r"$\mathbfit{R}$", c=F, dx=-0.3, dy=0.1)
            f.cap((x0 + 2.2, 0.3), "mit Reibung: auch ein Anteil längs der Fläche", size=8.5)
    f.save("k08_reibfrei")

def zulaessig():
    f = Fig(15.8, 4.6)
    labs = [("längs der Unterlage:", "zulässig", M, P(1.3, 0)), ("in die Unterlage:", "nicht zulässig (dringt ein)", F, P(0, -1.0)),
            ("weg von der Unterlage:", "nicht zulässig (löst die Bindung)", F, P(0, 1.1))]
    for i, (t1, t2, col, v) in enumerate(labs):
        x0 = 0.6 + i * 5.2
        f.ground(x0, x0 + 4.4, 1.6); f.rect((x0 + 1.2, 1.6), (x0 + 3.2, 2.9), fc=LIGHT, lw=1.0)
        c = P(x0 + 2.2, 2.25); f.arrow(c, c + v, c=V, lw=1.8, z=6); f.text(c + v, r"$\tilde{\mathbfit{v}}$", c=V, dx=0.3, dy=0.15)
        f.dot(c, 0.06, z=7)
        f.cap((x0 + 2.2, 0.65), t1, size=8.4); f.text((x0 + 2.2, 0.2), t2, c=col, size=8.4)
    f.save("k08_zulaessig")

def innen():
    f = Fig(15.8, 5.0)
    A, B, C = P(0.9, 1.0), P(2.9, 3.6), P(5.0, 1.0)
    f.beam(A, B, lw=3.0); f.beam(B, C, lw=3.0); f.pin(A, size=0.32, gw=0.8); f.pin(C, size=0.32, gw=0.8); f.hinge(B, 0.08)
    f.potato((2.95, 2.25), 5.4, 4.1, seed=3, fc="none", ec=GREY, lw=0.7, dash=(4, 3))
    f.text(A, "$A$", dx=-0.35, dy=0.15, size=9); f.text(B, "$B$", dx=0.0, dy=0.35, size=9); f.text(C, "$C$", dx=0.35, dy=0.15, size=9)
    f.cap((2.9, 0.05), "System aus beiden Stäben", size=8.4)
    f.text((6.3, 2.4), r"$\Rightarrow$", size=15)
    # auseinander
    o = P(7.0, 0.0); A2, B1, B2, C2 = A + o + P(0.6, 0), B + o + P(0.4, 0), B + o + P(1.4, 0), C + o + P(1.4, 0)
    f.beam(A2, B1, lw=3.0); f.beam(B2, C2, lw=3.0); f.hinge(B1, 0.07); f.hinge(B2, 0.07)
    Fb = P(1.0, -0.6)
    f.arrow(B2, B2 + Fb, c=F, lw=1.6, z=5); f.text(B2 + Fb, r"$\mathbfit{F}$", c=F, dx=0.3, dy=0.0, size=9)
    f.arrow(B1, B1 - Fb, c=F, lw=1.6, z=5); f.text(B1 - Fb, r"$-\mathbfit{F}$", c=F, dx=-0.35, dy=0.0, size=9)
    v = P(0.5, 0.9)
    for p in (B1, B2): f.arrow(p, p + v, c=V, lw=1.4, z=5)
    f.text(B2 + v, r"$\tilde{\mathbfit{v}}$", c=V, dx=0.3, dy=0.05, size=9)
    f.cap((14.2, 2.6), "gleiche virtuelle", size=8.4, c=V); f.cap((14.2, 2.2), "Geschwindigkeit", size=8.4, c=V)
    f.cap((12.3, 0.4), "$\\tilde{\\mathbf{v}}\\cdot\\mathbf{F} + \\tilde{\\mathbf{v}}\\cdot(-\\mathbf{F}) = 0$", size=9.5)
    f.save("k08_innen")

# ==================== Kapitel 9 ====================
def standflaeche():
    f = Fig(15.8, 5.0)
    pts = [P(1.0, 1.4), P(1.6, 3.9), P(3.4, 4.3), P(4.6, 3.0), P(4.0, 1.1), P(2.6, 2.7), P(3.0, 1.8)]
    hull = [pts[i] for i in (0, 1, 2, 3, 4)]
    f.poly(hull, fc="#e3efe8", ec=M, lw=1.0, z=1, dash=(4, 2))
    for p in pts: f.circle(p, 0.13, fc=INK, ec=INK, z=3)
    good, bad = P(3.5, 3.45), P(5.3, 2.0)
    f.dot(good, 0.09, c=M, z=5); f.text(good, "standfest", c=M, dx=0.0, dy=-0.35, size=8.3)
    f.dot(bad, 0.09, c=F, z=5); f.text(bad, "kippt", c=F, dx=0.0, dy=-0.35, size=8.3)
    f.cap((3.0, 0.3), "Berührungspunkte (schwarz) und Standfläche:", size=8.3)
    f.cap((3.0, -0.1), "das «Gummiband» um alle Punkte", size=8.3)
    # Dreibeiniger Tisch
    c = P(11.3, 2.7); legs = [pol(c, 2.1, a) for a in (90, 210, 330)]
    f.poly(legs, fc=LIGHT, ec=INK, lw=0.9, z=1)
    for p in legs: f.circle(p, 0.14, fc=INK, ec=INK, z=3)
    e = (legs[1] + legs[2]) / 2
    pts_n = [c + (e - c) * t for t in (0.0, 0.45, 0.8, 1.0)]
    f.arrow(pts_n[0], pts_n[3] + P(0, 0.12), c=F, lw=0.8, dash=(3, 2), z=4)
    for p, t in zip(pts_n, ("$K = 0$", "", "", "Kippgrenze")):
        f.dot(p, 0.08, c=F, z=5)
    f.text(pts_n[0], "$S$", dx=0.3, dy=0.2, size=9); f.text(pts_n[3], "Kippgrenze", c=F, dy=-0.38, size=8.3)
    f.arrow(c + P(-3.1, 0.0), c + P(-2.3, 0.0), c=INK, lw=1.4); f.text(c + P(-3.0, 0.3), "$K$", size=9)
    f.cap((11.3, 0.3), "Mit wachsender Seitenkraft $K$ wandert", size=8.3); f.cap((11.3, -0.1), "der Angriffspunkt von $\\mathbf{N}$ zum Rand", size=8.3)
    f.save("k09_standflaeche")

def zapfen():
    f = Fig(15.8, 5.0)
    c = P(3.2, 2.6); Rb, Rz = 1.6, 1.05; ang = 235
    f.circle(c, 2.4, fc=MID, ec=INK, lw=1.0, z=1); f.circle(c, Rb, fc="white", ec=INK, lw=1.0, z=2)
    d = P(np.cos(rad(ang)), np.sin(rad(ang))); cz = c + d * (Rb - Rz); B = c + d * Rb
    f.circle(cz, Rz, fc=LIGHT, ec=INK, lw=1.0, z=3)
    f.line(B - d * 0.0, c - d * 1.0, c=GREY, lw=0.7, dash=(6, 3, 1, 3), z=4)
    f.arrow(B, B - d * 1.6, c=F, lw=1.8, z=6); f.text(B - d * 1.6, r"$\mathbfit{Z}$", c=F, dx=0.25, dy=-0.25)
    f.dot(c, 0.06, z=6); f.text(c, "$O$", dx=0.3, dy=0.15, size=9)
    f.dot(B, 0.07, z=6); f.text(B, "$B$", dx=-0.3, dy=-0.2, size=9)
    f.text(c + P(1.9, 1.2), "Bohrung", size=8, c=INK); f.text(cz + P(0.2, -0.45), "Zapfen", size=8)
    x0 = 11.2
    f.cap((x0, 4.0), "Spiel übertrieben gezeichnet.", size=8.7, c=GREY)
    f.cap((x0, 3.1), "Reibungsfrei: Die Kraft wirkt längs der", size=8.7)
    f.cap((x0, 2.65), "gemeinsamen Normalen in $B$ (strichpunktiert).", size=8.7)
    f.cap((x0, 1.75), "Diese Normale geht durch beide Kreismitten,", size=8.7)
    f.cap((x0, 1.3), "also durch die Gelenkmitte $O$.", size=8.7)
    f.save("k09_zapfen")

def raumlager():
    f = Fig(15.8, 5.2)
    k = 0.95
    def shaft(Q, y0, y1):
        f.line(Q(0, y0, 0), Q(0, y1, 0), c="#9a9a9a", lw=6, z=1, cap="butt")
    def vF(Q, p, v, lab, dx=0.25, dy=0.15):
        a, b = Q(*p), Q(*(np.array(p) + v)); f.arrow(a, b, c=F, lw=1.4, z=5); f.text(b, lab, c=F, dx=dx, dy=dy, size=8.5)
    def vM(Q, p, v, lab, dx=0.25, dy=0.15):
        a, b = Q(*p), Q(*(np.array(p) + v)); f.mvec(a, b, c=M, lw=1.3, z=5); f.text(b, lab, c=M, dx=dx, dy=dy, size=8.5)
    # 1 Kugelgelenk
    o = P(1.9, 2.2); Q = lambda *v: f.proj(o, *v)
    shaft(Q, 0, 2.2); f.circle(Q(0, 0, 0), 0.33, fc=LIGHT, z=3)
    f.arc(Q(0, 0, 0), 0.45, 100, 260, col=INK, lw=2.0)
    vF(Q, (0, 0, 0), np.array([1.6, 0, 0]), "$A_x$", -0.3, -0.1); vF(Q, (0, 0, 0), np.array([0, -1.3, 0]), "$A_y$", -0.05, 0.3); vF(Q, (0, 0, 0), np.array([0, 0, 1.3]), "$A_z$", 0.3, 0.05)
    f.cap((2.1, 0.35), "Kugelgelenk:", size=8.3); f.cap((2.1, -0.05), "3 Kräfte", size=8.3)
    # 2 kurzes Querlager
    o = P(5.5, 2.2); Q = lambda *v: f.proj(o, *v)
    shaft(Q, -1.0, 1.8)
    f.ell(o, (0, 0, 0), 0.45, 0, 360, plane="xz", col=INK, lw=1.6, z=3)
    vF(Q, (0, 0, 0), np.array([1.7, 0, 0]), "$A_x$", -0.3, -0.1); vF(Q, (0, 0, 0), np.array([0, 0, 1.3]), "$A_z$", 0.3, 0.05)
    f.cap((5.9, 0.35), "kurzes Querlager:", size=8.3); f.cap((5.9, -0.05), "2 Kräfte", size=8.3)
    # 3 Längslager
    o = P(9.2, 2.2); Q = lambda *v: f.proj(o, *v)
    shaft(Q, 0.0, 2.2)
    f.poly([Q(0.6, -0.08, -0.8), Q(-0.6, -0.08, -0.8), Q(-0.6, -0.08, 0.8), Q(0.6, -0.08, 0.8)], fc=MID, lw=0.9, z=2)
    vF(Q, (0, 0.05, 0), np.array([0, 1.3, 0]), "$A_y$", 0.05, 0.3)
    f.cap((9.8, 0.35), "Längslager:", size=8.3); f.cap((9.8, -0.05), "1 Kraft", size=8.3)
    # 4 Einspannung
    o = P(12.9, 2.2); Q = lambda *v: f.proj(o, *v)
    f.poly([Q(0.9, 0, -1.2), Q(-0.9, 0, -1.2), Q(-0.9, 0, 1.2), Q(0.9, 0, 1.2)], fc=MID, lw=0.9, z=0)
    shaft(Q, 0.0, 2.3)
    vF(Q, (0, 0.1, 0), np.array([1.5, 0, 0]), "", 0, 0); vF(Q, (0, 0.1, 0), np.array([0, 1.0, 0]), "", 0, 0); vF(Q, (0, 0.1, 0), np.array([0, 0, 1.0]), "", 0, 0)
    vM(Q, (0, 0.1, 0), np.array([0, 0, -1.2]), "", 0, 0); vM(Q, (0, 0.1, 0), np.array([-1.3, 0, 0]), "", 0, 0); vM(Q, (0, 0.1, 0), np.array([0, 1.8, 0]), "", 0, 0)
    f.cap((13.6, 0.35), "Einspannung: 3 Kräfte (rot),", size=8.3); f.cap((13.6, -0.05), "3 Momente (grün)", size=8.3)
    f.save("k09_raumlager")

def balken():
    f = Fig(15.8, 4.8)
    y = 2.2; xA, L, a = 0.8, 6.0, 2.2
    f.beam((xA, y), (xA + L, y), lw=3.4); f.pin(P(xA, y), size=0.36, gw=0.9); f.roller(P(xA + L, y), size=0.36, gw=0.9)
    f.arrow((xA + a, y + 1.7), (xA + a, y + 0.1), c=F, lw=1.7); f.text((xA + a, y + 1.7), r"$F$", c=F, dx=0.3, dy=0.0)
    Ay, By = (L - a) / L, a / L
    f.arrow((xA, y - 0.62 - Ay * 1.3), (xA, y - 0.62), c=F, lw=1.4); f.text((xA - 0.5, y - 1.2), r"$A_y$", c=F, size=9)
    f.arrow((xA + L, y - 0.62 - By * 1.3), (xA + L, y - 0.62), c=F, lw=1.4); f.text((xA + L + 0.5, y - 1.0), r"$B_y$", c=F, size=9)
    f.dim((xA, y + 0.5), (xA + a, y + 0.5), "$a$", off=0.0, size=8.5); f.dim((xA + a, y + 0.5), (xA + L, y + 0.5), "$b$", off=0.0, size=8.5)
    f.text((xA, y), "$A$", dx=-0.4, dy=0.3, size=9); f.text((xA + L, y), "$B$", dx=0.4, dy=0.3, size=9)
    f.cap((xA + L / 2, -0.15), "$A_y = \\frac{b}{a+b}F$ (näher an $F$: mehr Last), $B_y = \\frac{a}{a+b}F$", size=8.3)
    # Kragarm
    x0 = 9.6; L2 = 4.6
    f.clamp(P(x0, y), h=1.4); f.beam((x0, y), (x0 + L2, y), lw=3.4)
    f.dload(x0, x0 + L2, y + 0.06, 0.9, n=9); f.text((x0 + L2 + 0.35, y + 0.55), "$q_0$", c=F, size=9)
    f.arrow((x0 + L2 / 2, y + 2.4), (x0 + L2 / 2, y + 1.05), c=INK, lw=1.6); f.text((x0 + L2 / 2, y + 2.55), "$q_0 L$", size=8.5)
    f.moment(P(x0 + 0.05, y), 0.55, 200, 60, col=M); f.text((x0 - 0.75, y + 0.75), "$M_A$", c=M, size=9)
    f.arrow((x0 + 0.25, y - 1.5), (x0 + 0.25, y - 0.15), c=F, lw=1.4); f.text((x0 + 0.7, y - 1.1), "$A_y$", c=F, size=9)
    f.cap((x0 + 2.2, -0.15), "$A_y = q_0 L$, $M_A = q_0 L^2/2$", size=8.3)
    f.save("k09_balken")

def feder():
    f = Fig(15.8, 4.6)
    x0 = 1.0; y = 3.3
    f.wall(x0, y - 0.6, y + 0.6, side=1)
    f.spring((x0, y), (x0 + 3.0, y)); f.rect((x0 + 3.0, y - 0.3), (x0 + 3.6, y + 0.3), fc=LIGHT, lw=0.9)
    f.text((x0 + 1.5, y + 0.6), "ungespannt", size=8, c=GREY)
    y2 = 1.5
    f.wall(x0, y2 - 0.6, y2 + 0.6, side=1)
    f.spring((x0, y2), (x0 + 4.2, y2), n=9); f.rect((x0 + 4.2, y2 - 0.3), (x0 + 4.8, y2 + 0.3), fc=LIGHT, lw=0.9)
    f.guide((x0 + 3.6, y + 0.4), (x0 + 3.6, y2 - 0.5)); f.guide((x0 + 4.8, y2 + 0.4), (x0 + 4.8, y2 - 0.5))
    f.dim((x0 + 3.6, y2 - 0.65), (x0 + 4.8, y2 - 0.65), r"$\Delta x$", off=0.0, size=8.5)
    f.arrow((x0 + 4.8, y2), (x0 + 3.9, y2), c=F, lw=1.7, z=6); f.text((x0 + 3.5, y2 + 0.55), r"$F = k\,\Delta x$", c=F, size=9)
    f.cap((3.4, 0.2), "die Feder zieht zurück in die ungespannte Länge", size=8.3)
    # Lagerkraft / Lagerreaktion
    c = P(11.5, 1.6)
    f.beam(c + P(-2.8, 1.95), c + P(2.8, 1.95), lw=3.4)
    f.poly([c + P(0, 0.0), c + P(-0.45, -0.75), c + P(0.45, -0.75)], fc="white", lw=1.0, z=3); f.ground(c[0] - 0.8, c[0] + 0.8, c[1] - 0.75)
    f.arrow(c + P(0, 1.1), c + P(0, 1.88), c=F, lw=1.7, z=5); f.text(c + P(0.2, 1.45), "Lagerkraft (auf den Träger)", c=F, dx=1.75, size=8.2)
    f.arrow(c + P(0, 0.85), c + P(0, 0.07), c=F, lw=1.7, z=5); f.text(c + P(-0.2, 0.45), "Lagerreaktion (aufs Lager)", c=F, dx=-1.75, size=8.2)
    f.cap((11.5, 0.2), "gleich gross, entgegengesetzt (auseinandergezogen gezeichnet)", size=8.2)
    f.save("k09_feder")

# ==================== Kapitel 10 ====================
def zerlegen():
    f = Fig(15.8, 5.0)
    A, B, C = P(0.8, 0.9), P(2.7, 3.7), P(4.9, 0.9)
    f.beam(A, B); f.beam(B, C); f.pin(A, size=0.32, gw=0.8); f.pin(C, size=0.32, gw=0.8); f.hinge(B, 0.08)
    f.arrow(P(1.75, 3.6), P(1.75, 2.45), c=F, lw=1.5); f.text(P(1.75, 3.6), "$F$", c=F, dx=0.0, dy=0.25, size=9)
    for p, n, dx in ((A, "A", -0.35), (B, "B", 0.0), (C, "C", 0.35)): f.text(p, f"${n}$", dx=dx, dy=0.35 if n == "B" else 0.1, size=9)
    f.text((6.0, 2.4), r"$\Rightarrow$", size=15)
    o1, o2 = P(6.0, 0.0), P(9.4, 0.0)
    A2, B1, B2, C2 = A + o1, B + o1, B + o2, C + o2
    f.beam(A2, B1); f.beam(B2, C2)
    for p in (A2, B1, B2, C2): f.hinge(p, 0.07)
    f.arrow(P(1.75, 3.6) + o1, P(1.75, 2.45) + o1, c=F, lw=1.5)
    def comp(p, vx, vy, lx, ly, dash=None):
        f.arrow(p, p + P(vx, 0), c=F, lw=1.2, dash=dash); f.arrow(p, p + P(0, vy), c=F, lw=1.2, dash=dash)
        f.text(p + P(vx, 0), lx, c=F, dx=0.3 * np.sign(vx), dy=-0.25, size=8.5); f.text(p + P(0, vy), ly, c=F, dx=-0.3 if vx < 0 else 0.3, dy=0.2 * np.sign(vy), size=8.5)
    comp(A2, -0.8, 0.9, "$A_x$", "$A_y$"); comp(C2, 0.8, 0.9, "$C_x$", "$C_y$")
    comp(B1, 0.8, 0.8, "$B_x$", "$B_y$"); comp(B2, -0.8, -0.8, "$-B_x$", "$-B_y$")
    f.cap((12.6, 4.75), "Im Gelenk $B$: am einen Teil $B_x, B_y$,", size=8.4); f.cap((12.6, 4.35), "am anderen entgegengesetzt", size=8.4)
    f.cap((12.3, 0.2), "2 Körper $\\times$ 3 Gleichungen, 6 Unbekannte", size=8.4)
    f.save("k10_zerlegen")

def leiterpdvl():
    f = Fig(15.8, 5.6)
    L = 4.0; g = 0.8; cx = 4.4
    for b, col, lw, dash in ((25, INK, 2.6, None), (33, GREY, 1.2, (4, 3))):
        h = L * np.cos(rad(b)); w = L * np.sin(rad(b))
        Cc = P(cx, g + h); A = P(cx - w, g); B = P(cx + w, g)
        for p in (A, B):
            ln = f.line(p, Cc, c=col, lw=lw, z=3)
            if dash: ln.set_dashes(dash)
        r1, r2 = (A + Cc) / 2, (B + Cc) / 2
        ln = f.line(r1, r2, c=col, lw=0.8, z=3)
        if dash: ln.set_dashes(dash)
        if dash is None: A0, B0, C0, R1, R2 = A, B, Cc, r1, r2
        else: A1, B1, C1 = A, B, Cc
    f.ground(0.6, 8.2, g)
    f.hinge(C0, 0.08)
    f.arrow(C0 + P(0, 1.2), C0 + P(0, 0.12), c=F, lw=1.6, z=6); f.text(C0 + P(0, 1.2), "$G$", c=F, dx=0.3, dy=0.0, size=9)
    k = 3.2
    f.arrow(C0 + P(0.25, 0), C0 + P(0.25, 0) + (C1 - C0) * k, c=V, lw=1.5, z=7); f.text(C0 + P(0.25, 0) + (C1 - C0) * k, r"$\tilde{\mathbfit{v}}_C$", c=V, dx=0.38, dy=0.0, size=8.5)
    f.arrow(A0 - P(0, 0.25), A0 - P(0, 0.25) + (A1 - A0) * k, c=V, lw=1.5, z=7); f.arrow(B0 - P(0, 0.25), B0 - P(0, 0.25) + (B1 - B0) * k, c=V, lw=1.5, z=7)
    f.arrow(R1, R1 + P(0.65, 0), c=F, lw=1.3, z=6); f.arrow(R2, R2 - P(0.65, 0), c=F, lw=1.3, z=6)
    f.text(R1 + P(0.35, 0.3), "$S$", c=F, size=8.5); f.text(R2 - P(0.35, -0.3), "$S$", c=F, size=8.5)
    for p, n in ((A0, "N_A"), (B0, "N_B")):
        f.arrow(p + P(0, -0.0), p + P(0, 0.9), c=F, lw=1.0, z=6); f.text(p + P(0, 0.9), f"${n}$", c=F, dx=-0.4 if n == "N_A" else 0.4, size=8.5)
    f.text(A0, "$A$", dx=0.3, dy=0.3, size=9); f.text(B0, "$B$", dx=-0.3, dy=0.3, size=9); f.text(C0, "$C$", dx=-0.35, dy=0.2, size=9)
    x0 = 12.0
    f.cap((x0, 4.6), "gestrichelt: in Gedanken gespreizt", size=8.6, c=GREY)
    f.cap((x0, 3.85), "$C$ sinkt: $G$ leistet $+G L\\sin\\beta\\,\\dot{\\tilde\\beta}$", size=8.6, c=V)
    f.cap((x0, 3.3), "Seilenden gehen auseinander:", size=8.6, c=V)
    f.cap((x0, 2.85), "$S$ leistet $-S L\\cos\\beta\\,\\dot{\\tilde\\beta}$", size=8.6, c=V)
    f.cap((x0, 2.0), "Füsse gleiten waagrecht, $N_A, N_B$", size=8.6); f.cap((x0, 1.55), "stehen senkrecht dazu: leisten nichts", size=8.6)
    f.save("k10_leiterpdvl")

def flaschenzug():
    f = Fig(15.8, 6.6)
    O = P(3.6, 5.2); a, b = 1.1, 0.75
    f.ground(2.6, 4.6, 6.4, side=1); f.line(O, P(O[0], 6.4), lw=1.0)
    f.circle(O, a, fc=LIGHT, lw=1.0, z=2); f.circle(O, b, fc=MID, lw=1.0, z=3); f.dot(O, 0.06, z=4)
    rp = (a + b) / 2; cp = P(O[0] + (a - b) / 2, 2.5)
    f.circle(cp, rp, fc=LIGHT, lw=1.0, z=2); f.dot(cp, 0.06, z=4)
    f.line(P(O[0] + a, O[1]), P(O[0] + a, cp[1]), lw=1.2, z=3); f.line(P(O[0] - b, O[1]), P(O[0] - b, cp[1]), lw=1.2, z=3)
    f.arc(cp, rp, 180, 360, col=INK, lw=1.2)
    f.line(P(O[0] - a, O[1]), P(O[0] - a, 2.6), lw=1.2, z=3)
    f.arrow(P(O[0] - a, 2.6), P(O[0] - a, 1.5), c=F, lw=1.7); f.text(P(O[0] - a, 1.5), "$P$", c=F, dx=-0.3, dy=0.0)
    f.line(cp, cp - P(0, rp + 0.3), lw=1.0); f.rect(cp - P(0.4, rp + 1.0), cp - P(-0.4, rp + 0.3), fc=MID, lw=0.9, z=3)
    f.arrow(cp - P(0, rp + 0.65), cp - P(0, rp + 1.85), c=F, lw=1.7, z=5); f.text(cp - P(0, rp + 1.85), "$Q$", c=F, dx=0.3, dy=0.0)
    f.dim(O, O + P(a, 0), "", off=0.0) if False else None
    f.line(O, O + pol((0, 0), a, 40), c=GREY, lw=0.6); f.text(O + pol((0, 0), a * 0.6, 40), "$a$", dx=0.05, dy=0.22, size=8.5)
    f.line(O, O + pol((0, 0), b, 150), c=INK, lw=0.6); f.text(O + pol((0, 0), b * 0.6, 150), "$b$", dx=0.0, dy=0.22, size=8.5)
    f.arc(O, a + 0.35, 120, 60, col=V, lw=1.3, arrow=True); f.text(O + P(0, a + 0.65), r"$\tilde\omega$", c=V, size=9.5)
    # virtuelle Geschwindigkeiten
    def vv(x, y, d, lab, dx):
        f.arrow(P(x, y), P(x, y + d), c=V, lw=1.4, z=6); f.text(P(x, y + d / 2), lab, c=V, dx=dx, size=8.5)
    vv(O[0] + a + 0.35, 3.9, 0.9, r"$a\tilde\omega$", 0.45)
    vv(O[0] - b - 0.18, 3.9, -0.65, r"$b\tilde\omega$", -0.45)
    vv(O[0] - a - 0.35, 3.2, -0.9, r"$a\tilde\omega$", -0.45)
    vv(cp[0] + rp + 0.5, cp[1] - 0.2, 0.45, r"$\frac{a-b}{2}\tilde\omega$", 0.7)
    x0 = 11.5
    f.cap((x0, 4.8), "Die obere Doppelrolle dreht virtuell mit $\\tilde\\omega$.", size=8.6)
    f.cap((x0, 4.35), "Rechts wird Kette mit $a\\tilde\\omega$ hochgezogen,", size=8.6)
    f.cap((x0, 3.9), "links mit $b\\tilde\\omega$ abgegeben:", size=8.6)
    f.cap((x0, 3.45), "die untere Rolle steigt nur mit $\\frac{a-b}{2}\\tilde\\omega$.", size=8.6)
    f.cap((x0, 2.45), "$P\\cdot a\\tilde\\omega = Q\\cdot\\frac{a-b}{2}\\tilde\\omega$", size=9.5)
    f.cap((x0, 1.6), "$P = Q\\,\\frac{a-b}{2a}$", size=10.5)
    f.cap((x0, 0.7), "(lose Kettenschleife nicht gezeichnet)", size=8, c=GREY)
    f.save("k10_flaschenzug")

mittelpunkt(); wippe(); aufhaengen(); trapez()
reibfrei(); zulaessig(); innen()
standflaeche(); zapfen(); raumlager(); balken(); feder()
zerlegen(); leiterpdvl(); flaschenzug()
