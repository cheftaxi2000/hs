from figlib import *

def rot(v, ang):
    a = rad(ang); return np.array([v[0] * np.cos(a) - v[1] * np.sin(a), v[0] * np.sin(a) + v[1] * np.cos(a)])

# ==================== Kapitel 3 ====================
def kreiselung():
    f = Fig(15.8, 5.6)
    O = P(3.2, 0.9); f.ground(1.4, 5.0, O[1])
    ax = unit(P(0.42, 1.0)); n = nrm(ax)
    pts = [O, O + ax * 1.55 + n * 1.45, O + ax * 2.05 + n * 1.5, O + ax * 2.6 + n * 0.55, O + ax * 2.6 - n * 0.55,
           O + ax * 2.05 - n * 1.5, O + ax * 1.55 - n * 1.45]
    f.poly(pts, fc=LIGHT, lw=1.0, z=2)
    f.line(O + ax * 1.55 + n * 1.45, O + ax * 1.55 - n * 1.45, c=GREY, lw=0.5, z=2)
    f.line(O + ax * 2.6, O + ax * 3.35, lw=2.4, z=2)
    top_c = O + ax * 1.8
    # Achsen
    f.line(O - ax * 0.2, O + ax * 4.3, c=GREY, lw=0.6, dash=(5, 3), z=1)
    mu = unit(P(0.25, 1.0))
    f.line(O, O + mu * 4.5, c=M, lw=0.8, dash=(7, 3, 1.5, 3), z=3); f.text(O + mu * 4.6, r"$\mu$", c=M, size=9.5)
    f.arrow(O + mu * 3.4, O + mu * 4.3, c=M, lw=1.8, z=5); f.text(O + mu * 3.85, r"$\boldsymbol{\omega}$", c=M, dx=-0.35, size=10)
    # Punkt M auf Kugel
    Mp = O + ax * 1.8 + n * 1.47; rM = np.linalg.norm(Mp - O)
    a0 = np.degrees(np.arctan2(*(Mp - O)[::-1]))
    f.arc(O, rM, a0 - 35, a0 + 45, col=GREY, lw=0.6, dash=(3, 3))
    f.line(O, Mp, c=INK, lw=0.7, z=3)
    v = nrm(Mp - O) * 1.1; f.arrow(Mp, Mp + v, c=V, lw=1.6, z=5); f.text(Mp + v, r"$\mathbfit{v}_M$", c=V, dx=0.1, dy=0.3)
    f.dot(Mp, z=6); f.text(Mp, "$M$", dx=0.3, dy=-0.2)
    f.dot(O, 0.08); f.text(O, "$O$", dx=-0.35, dy=0.15)
    x0 = 11.0
    f.cap((x0, 4.6), "Die Spitze $O$ ruht (Kreiselzentrum).", size=8.7)
    f.cap((x0, 3.85), "Jeder Punkt $M$ bleibt auf einer Kugel", size=8.7)
    f.cap((x0, 3.4), "um $O$ (grau gestrichelt): $\\mathbf{v}_M \\perp \\overrightarrow{OM}$.", size=8.7)
    f.cap((x0, 2.45), "In jedem Augenblick gibt es eine Achse $O\\mu$", size=8.7, c=M)
    f.cap((x0, 2.0), "durch $O$, um die der Körper gerade dreht.", size=8.7, c=M)
    f.cap((x0, 1.55), "Sie wandert mit der Zeit.", size=8.7, c=M)
    f.save("k03_kreiselung")

def invarianten():
    f = Fig(15.8, 5.4)
    o = P(1.2, 2.6); Q = lambda *v: f.proj(o, *v)
    f.line(Q(0, -0.6, 0), Q(0, 8.6, 0), c=GREY, lw=0.8, dash=(7, 3, 1.5, 3)); f.text(Q(0, 8.75, 0), r"$\zeta$", size=10)
    f.arrow(Q(0, -0.4, 0), Q(0, 1.0, 0), c=M, lw=1.9); f.text(Q(0, 0.3, 0), r"$\boldsymbol{\omega}$", c=M, dy=0.35, size=10.5)
    om, vw = 0.85, 1.35
    for (yy, zz, lab) in ((1.8, 1.8, "B"), (4.6, 0.9, "B'"), (6.7, -1.2, "M")):
        p3 = np.array([0, yy, zz]); p = Q(*p3)
        vperp = np.array([om * zz, 0, 0]); vom_ = np.array([0, vw, 0])
        f.line(Q(0, yy, 0), p, c=GREY, lw=0.6, dash=(2, 2))
        f.arrow(p, Q(*(p3 + vom_)), c=V, lw=1.0, dash=(4, 2))
        f.arrow(p, Q(*(p3 + vperp)), c=V, lw=1.0, dash=(4, 2))
        f.arrow(p, Q(*(p3 + vom_ + vperp)), c=V, lw=1.7)
        f.text(Q(*(p3 + vom_ + vperp)), rf"$\mathbfit{{v}}_{{{lab}}}$", c=V, dx=0.35, dy=0.12, size=9.5)
        f.dot(p, z=6); f.text(p, f"${lab}$", dx=-0.3, dy=0.25 if zz > 0 else -0.3)
    f.cap((13.2, 4.6), "gestrichelt längs $\\zeta$: $\\mathbf{v}_\\omega$, überall gleich", size=8.6, c=V)
    f.cap((13.2, 4.15), "(2. Invariante)", size=8.6, c=V)
    f.cap((13.2, 3.2), "gestrichelt quer: Drehanteil, wächst", size=8.6)
    f.cap((13.2, 2.75), "mit dem Abstand von $\\zeta$", size=8.6)
    f.cap((13.2, 1.8), "$\\boldsymbol{\\omega}$ ist für alle Punkte dieselbe", size=8.6, c=M)
    f.cap((13.2, 1.35), "(1. Invariante)", size=8.6, c=M)
    f.save("k03_invarianten")

def eben():
    f = Fig(15.8, 5.0)
    o = P(1.6, 1.15); Q = lambda *v: f.proj(o, *v)
    for k, x in enumerate((2.2, 1.1, 0.0)):
        pts = [Q(x, 0, 0), Q(x, 3.6, 0.3), Q(x, 3.3, 2.4), Q(x, 0.4, 2.7)]
        f.poly(pts, fc="#e9e9e9" if k else LIGHT, lw=0.9, z=k + 1)
        p = Q(x, 2.6, 1.6); f.dot(p, 0.05, z=10); f.arrow(p, p + P(0.9, 0.55), c=V if k == 2 else '#7da3cf', lw=1.3, z=10)
    for (y, z) in ((0, 0), (3.6, 0.3), (3.3, 2.4), (0.4, 2.7)):
        f.line(Q(2.2, y, z), Q(0, y, z), c=GREY, lw=0.6, dash=(3, 2), z=0.5)
    f.cap((3.4, 0.15), "parallele Schnitte bewegen sich gleich", size=8.5)
    # Ebener Schnitt mit Lagekoordinaten
    o2 = P(9.0, 0.8)
    f.axes2(o2, 6.0, 3.9, neg=0.2)
    B = o2 + P(2.0, 1.4); Mm = B + P(2.4, 1.3)
    f.potato((B + Mm) / 2 + P(0.1, 0.05), 3.9, 2.3, ang=24, seed=31, fc="#f2f2f2")
    f.guide(B, P(B[0], o2[1])); f.guide(B, P(o2[0], B[1]))
    f.text(P(B[0], o2[1]), "$x_B$", dy=-0.35, size=9); f.text(P(o2[0], B[1]), "$y_B$", dx=-0.4, size=9)
    f.line(B, Mm, lw=1.4, z=4); f.line(B, B + P(3.2, 0), c=GREY, lw=0.6, dash=(3, 2))
    a = np.degrees(np.arctan2(*(Mm - B)[::-1])); f.angle(B, 0.9, 0, a, label=r"$\varphi$", lr=1.25, col=M, size=9.5)
    f.dot(B, z=6); f.dot(Mm, z=6); f.text(B, "$B$", dx=-0.25, dy=0.3); f.text(Mm, "$M$", dx=0.3, dy=0.2)
    f.cap((12.0, 0.0), "drei Zahlen: $x_B,\\ y_B,\\ \\varphi$", size=8.5)
    f.save("k03_eben")

def parallelogramm():
    f = Fig(15.8, 4.8)
    A = P(1.6, 1.0); B = A + rot(P(2.2, 0), 62); D = A + P(4.2, 0.0); C = B + (D - A)
    for p, q in ((A, B), (B, C), (C, D), (D, A)): f.beam(p, q, lw=3.0)
    f.pin(A, size=0.34, gw=0.9)
    for p, n in ((A, "A"), (B, "B"), (C, "C"), (D, "D")):
        f.hinge(p, 0.08); f.text(p, f"${n}$", dx=-0.32 if n in "AB" else 0.32, dy=0.3 if n in "BC" else -0.3)
    for p, q, lab, sgn in ((A, B, r"$\omega_1$", 1), (C, D, r"$\omega_1$", 1), (B, C, r"$\omega_2$", -1), (D, A, r"$\omega_2$", -1)):
        m = (p + q) / 2; n = nrm(q - p) * 0.55 * (1 if lab == r"$\omega_1$" else 1)
        c = m + (n if (lab == r"$\omega_1$" and p is A) or (lab == r"$\omega_2$" and p is B) else -n)
        f.moment(c, 0.3, 200, -40 if sgn > 0 else 400, col=M)
        f.text(c, lab, c=M, size=9)
    f.cap((11.4, 3.6), "gegenüberliegende Stäbe drehen", size=8.8)
    f.cap((11.4, 3.15), "gleich schnell:", size=8.8)
    f.cap((11.4, 2.4), "$\\omega_{AB} = \\omega_{CD},\\qquad \\omega_{BC} = \\omega_{DA}$", size=9.5)
    f.cap((11.4, 1.45), "weil gegenüberliegende Seiten eines", size=8.6, c=GREY)
    f.cap((11.4, 1.0), "Parallelogramms parallel bleiben", size=8.6, c=GREY)
    f.save("k03_parallelogramm")

def kollergang():
    f = Fig(15.8, 5.4)
    g = 0.7; R, L = 1.5, 3.6; X = 4.3
    O = P(X, g + R); A = P(X + L, g)
    f.ground(0.5, 8.9, g)
    f.line((X, g), (X, g + 4.2), lw=2.4, z=2)
    f.beam(O, O + P(L + 0.25, 0), lw=2.0)
    f.rect((X + L - 0.22, g), (X + L + 0.22, g + 2 * R), fc=LIGHT, lw=1.0, z=3)
    f.dot(O, 0.08, z=6); f.text(O, "$O$", dx=-0.35, dy=0.3)
    f.dot(A, 0.08, c=F, z=6); f.text(A, "$A$", c=F, dx=0.35, dy=-0.25)
    # Polkegel
    f.line(O, P(X - L, g), c=GREY, lw=0.6, dash=(4, 3)); f.line(O, A, c=GREY, lw=0.6)
    f.line(O, P(X + L, g + 2 * R), c="#6aa88a", lw=0.6, dash=(2, 2))
    u = unit(A - O)
    f.line(O - u * 1.2, A + u * 0.5, c=M, lw=0.8, dash=(7, 3, 1.5, 3), z=4)
    # Winkelgeschwindigkeiten
    k = 0.6
    w2 = P(0, 1.0) * 1.6 * k * 2; w1 = P(-L / R, 0) * 1.6 * k * 2 * 1.0 / (L / R) * (L / R) * 0.5
    w1 = P(-1, 0) * 1.6 * (L / R) * 0.42; w2 = P(0, 1) * 1.6 * 0.42 * 1.0
    w2 = P(0, 1.3); w1 = P(-1.3 * L / R, 0) * 0.5; w2 = w2 * 0.5 * 2
    w = w1 + w2
    w2 = P(0, 1.0); w1 = P(-1.0 * L / R, 0) * 0.62; w2 = w2 * 0.62 * 1.6; w = w1 + w2
    f.mvec(O, O + w2 * 0.9, c=V, lw=1.4); f.text(O + w2 * 0.9, r"$\boldsymbol{\omega}_2$", c=V, dx=0.35, dy=0.0, size=9.5)
    f.mvec(O, O + w1 * 0.9, c=V, lw=1.4); f.text(O + w1 * 0.9, r"$\boldsymbol{\omega}_1$", c=V, dx=0.0, dy=-0.35, size=9.5)
    f.guide(O + w1 * 0.9, O + w * 0.9); f.guide(O + w2 * 0.9, O + w * 0.9)
    f.mvec(O, O + w * 0.9, c=M, lw=1.9); f.text(O + w * 0.9, r"$\boldsymbol{\omega}$", c=M, dx=-0.3, dy=0.2, size=10.5)
    f.text((X + L * 0.5, g + R * 0.2), "Momentanachse", c=M, size=8.2)
    x0 = 12.7
    f.cap((x0, 4.6), "$O$ und $A$ ruhen momentan:", size=8.6); f.cap((x0, 4.18), "das Rad dreht um die Achse $OA$.", size=8.6)
    f.cap((x0, 3.3), "$\\boldsymbol{\\omega} = \\boldsymbol{\\omega}_1 + \\boldsymbol{\\omega}_2$:", size=9, c=V)
    f.cap((x0, 2.88), "Eigendrehung des Rades plus", size=8.6, c=V); f.cap((x0, 2.46), "Drehung um die Senkrechte", size=8.6, c=V)
    f.cap((x0, 1.6), "grau: fester Polkegel", size=8.3, c=GREY); f.cap((x0, 1.2), "grün punktiert: beweglicher Polkegel", size=8.3, c=GREY)
    f.save("k03_kollergang")

# ==================== Kapitel 4 ====================
def tuer():
    f = Fig(15.8, 4.4)
    for x0, xa, big in ((0.8, 3.9, True), (8.6, 0.55, False)):
        H = P(x0, 2.2); E = H + P(4.4, 0)
        f.wall(x0 - 0.05, 1.4, 3.0, side=1)
        f.beam(H, E, lw=6, c="#9a9a9a"); f.hinge(H, 0.12)
        p = H + P(xa, 0); f.arrow(p + P(0, 1.5), p + P(0, 0.12), c=F, lw=1.7); f.text(p + P(0, 1.5), r"$\mathbfit{F}$", c=F, dx=0.3, dy=0.0)
        f.dim(H + P(0, -0.25), p + P(0, -0.25), "$a$", off=-0.35, size=8.5)
        if big:
            f.arc(H, 3.0, -4, -31, col=M, lw=1.8, arrow=True)
            f.cap((x0 + 2.2, 0.15), "an der Klinke: grosser Hebelarm, Tür geht auf", size=8.4)
        else:
            f.arc(H, 1.0, -6, -24, col=M, lw=1.4, arrow=True)
            f.cap((x0 + 2.2, 0.15), "neben dem Scharnier: Tür bewegt sich kaum", size=8.4)
    f.text((7.65, 2.4), "gleiches $\\mathbf{F}$", size=8.5, c=GREY)
    f.save("k04_tuer")

def fernkontakt():
    f = Fig(15.8, 4.8)
    # Fernkraft: Gewicht auf jedes Volumenelement
    x0, y0 = 0.8, 1.1
    f.rect((x0, y0), (x0 + 4.0, y0 + 2.6), fc=LIGHT, lw=1.0)
    for i in range(5):
        for j in range(3):
            p = P(x0 + 0.45 + i * 0.78, y0 + 0.55 + j * 0.78)
            f.rect(p - P(0.15, 0.15), p + P(0.15, 0.15), fc="none", ec=GREY, lw=0.4)
            f.arrow(p, p - P(0, 0.42), c=F, lw=0.9)
    f.cap((x0 + 2.0, 0.45), "Fernkraft (Gewicht): auf jedes", size=8.5); f.cap((x0 + 2.0, 0.05), "Volumenelement, ohne Berührung", size=8.5)
    # Kontaktkraft: nur in der Berührfläche
    x1, y1 = 9.0, 1.7
    f.rect((x1 - 0.8, y1 - 0.35), (x1 + 5.4, y1), fc="#dddddd", lw=0.9)
    f.rect((x1 + 0.8, y1), (x1 + 3.8, y1 + 2.0), fc=LIGHT, lw=1.0)
    for x in np.linspace(x1 + 1.0, x1 + 3.6, 7): f.arrow((x, y1 + 0.05), (x, y1 + 0.6), c=F, lw=0.9, z=5)
    f.cap((x1 + 2.3, 0.85), "Kontaktkraft (Auflagerdruck): nur", size=8.5); f.cap((x1 + 2.3, 0.45), "in der Berührungsfläche", size=8.5)
    f.save("k04_fernkontakt")

def postulat():
    f = Fig(15.8, 4.0)
    A1, A2 = P(1.2, 2.0), P(5.6, 2.0)
    for A, n in ((A1, "1"), (A2, "2")): f.circle(A, 0.35, fc=LIGHT); f.text(A, f"$A_{n}$", size=8.5)
    f.guide(A1 - P(0.5, 0), A2 + P(0.5, 0))
    f.arrow(A1 + P(0.38, 0), A1 + P(1.6, 0), c=F, lw=1.6); f.arrow(A2 - P(0.38, 0), A2 - P(1.6, 0), c=F, lw=1.6)
    f.text(A1 + P(1.0, 0.35), r"$-\mathbfit{F}$", c=F, size=9); f.text(A2 - P(1.0, -0.35), r"$\mathbfit{F}$", c=F, size=9)
    f.cap((3.4, 0.6), "erlaubt: beide auf der Verbindungsgeraden", size=8.6, c=M)
    B1, B2 = P(9.6, 2.0), P(14.0, 2.0)
    for A, n in ((B1, "1"), (B2, "2")): f.circle(A, 0.35, fc=LIGHT); f.text(A, f"$A_{n}$", size=8.5)
    f.arrow(B1 + P(0, 0.35), B1 + P(1.4, 0.35), c=F, lw=1.6); f.arrow(B2 - P(0, 0.35), B2 - P(1.4, 0.35), c=F, lw=1.6)
    f.guide(B1 + P(-0.5, 0.35), B2 + P(0.5, 0.35)); f.guide(B1 + P(-0.5, -0.35), B2 + P(0.5, -0.35))
    f.moment(B1, 0.62, 100, 260, col=F); f.moment(B2, 0.62, 280, 440, col=F)
    f.cap((11.8, 0.6), "ausgeschlossen: versetzt (Kräftepaar,", size=8.6, c=F); f.cap((11.8, 0.2), "beide würden sich von selbst drehen)", size=8.6, c=F)
    f.save("k04_postulat")

def staumauer():
    f = Fig(15.8, 5.4)
    g = 0.7; Wx = 4.2; Hh = 4.0
    f.poly([(0.4, g), (Wx, g), (Wx, g + Hh - 0.3), (0.4, g + Hh - 0.3)], fc="#d7e6f4", ec="none", z=0)
    f.line((0.4, g + Hh - 0.3), (Wx, g + Hh - 0.3), c="#5d8fc2", lw=0.8)
    f.poly([(Wx, g), (Wx + 2.2, g), (Wx + 0.7, g + Hh + 0.3), (Wx, g + Hh + 0.3)], fc=MID, lw=1.0, z=2)
    f.ground(0.2, 7.2, g)
    hw = Hh - 0.3
    for yy in np.linspace(g + 0.2, g + hw - 0.25, 9):
        L = (g + hw - yy) / hw * 2.6
        if L > 0.25: f.arrow((Wx - L, yy), (Wx - 0.03, yy), c=F, lw=0.9, z=4)
    f.line((Wx - 2.6, g + 0.0), (Wx, g + hw), c=F, lw=0.7, dash=(3, 2))
    yy = g + 1.2; f.rect((Wx - 0.06, yy - 0.2), (Wx + 0.1, yy + 0.2), fc=F, ec=F, lw=0.4, z=5)
    f.text((Wx + 0.45, yy + 0.05), r"$\mathrm{d}A$", c=F, size=8.5)
    f.dim((0.6, g + hw), (0.6, g + 1.2), "$h$", off=-0.0, size=8.5)
    f.cap((3.0, 0.15), "Flächenkraftdichte: Wasserdruck $p = \\rho_W g h$", size=8.5)
    # Raumkraftdichte
    c = P(11.8, 2.8)
    f.potato(c, 4.6, 3.2, seed=17)
    for p in (c + P(-1.2, 0.6), c + P(0.4, -0.5), c + P(1.3, 0.7)):
        f.rect(p - P(0.18, 0.18), p + P(0.18, 0.18), fc="white", ec=INK, lw=0.6, z=3)
        f.arrow(p, p - P(0, 0.8), c=F, lw=1.1, z=4)
    p = c + P(0.4, -0.5); f.text(p + P(0.55, 0.1), r"$\mathrm{d}V$", size=8.5); f.text(p + P(0.75, -0.55), r"$\mathbfit{f}\,\mathrm{d}V$", c=F, size=8.5)
    f.cap((11.8, 0.15), "Raumkraftdichte: Gewicht $\\gamma\\,\\mathrm{d}V$ je Volumenelement", size=8.5)
    f.save("k04_staumauer")

# ==================== Kapitel 5 ====================
def leistungslos():
    f = Fig(15.8, 5.0)
    # Rad
    g = 1.2; c = P(2.4, g + 1.2)
    f.ground(0.6, 4.4, g); f.circle(c, 1.2, fc=LIGHT); f.dot(c, 0.05)
    Z = P(2.4, g); f.arrow(Z, Z + P(0, 1.1), c=F, lw=1.6, z=5); f.arrow(Z, Z + P(0.7, 0), c=F, lw=1.2, z=5)
    f.arrow(c, c + P(1.0, 0), c=V, lw=1.4); f.text(c + P(1.0, 0), r"$\mathbfit{v}$", c=V, dx=0.25, dy=0.2, size=9)
    f.dot(Z, 0.07, z=6); f.text(Z, "$Z$", dx=-0.3, dy=-0.3, size=9)
    f.cap((2.4, 0.4), "Angriffspunkt ruht: $\\mathbf{v}_Z = \\mathbf{0}$", size=8.4)
    # Pendel
    A = P(7.9, 4.5); f.ground(7.0, 8.8, A[1] + 0.0, side=1)
    ph = -28; Mp = A + rot(P(0, -2.7), ph)
    f.line(A, Mp, lw=1.0); f.hinge(A, 0.07); f.circle(Mp, 0.28, fc=LIGHT, z=3)
    f.arc(A, 2.7, -90 - 40, -90 + 40, col=GREY, lw=0.5, dash=(3, 3))
    u = unit(A - Mp); f.arrow(Mp + u * 0.3, Mp + u * 1.4, c=F, lw=1.6, z=5); f.text(Mp + u * 1.4, r"$\mathbfit{S}$", c=F, dx=-0.3, dy=0.0, size=9)
    t = nrm(u) * -1; f.arrow(Mp + t * 0.3, Mp + t * 1.3, c=V, lw=1.4, z=5); f.text(Mp + t * 1.3, r"$\mathbfit{v}$", c=V, dx=0.2, dy=0.25, size=9)
    f.cap((7.9, 0.4), "Fadenkraft $\\perp$ Bahn", size=8.4)
    # Ladung im Magnetfeld
    c2 = P(13.0, 2.7); f.arc(c2, 1.5, 0, 360, col=GREY, lw=0.5, dash=(3, 3))
    for x in (11.4, 12.2, 13.8, 14.6):
        for y in (1.2, 4.2): f.text((x, y), r"$\times$", c=GREY, size=8)
    q = pol(c2, 1.5, 200); f.circle(q, 0.14, fc=INK, ec=INK, z=6)
    f.arrow(q, q + unit(c2 - q) * 1.0, c=F, lw=1.6, z=5); f.text(q + unit(c2 - q) * 1.0, r"$\mathbfit{F}$", c=F, dx=0.1, dy=0.3, size=9)
    tt = nrm(c2 - q) * -1; f.arrow(q, q + tt * 1.0, c=V, lw=1.4, z=5); f.text(q + tt * 1.0, r"$\mathbfit{v}$", c=V, dx=-0.25, dy=0.15, size=9)
    f.text((14.9, 4.5), r"$\mathbfit{B}$", c=GREY, size=9)
    f.cap((13.0, 0.4), "Lorentzkraft $q\\,\\mathbf{v}\\times\\mathbf{B} \\perp \\mathbf{v}$", size=8.4)
    f.save("k05_leistungslos")

def schluessel():
    f = Fig(15.8, 4.8)
    L = 2.9
    for x0, ang in ((0.6, 90), (5.8, 60), (10.9, 0)):
        O = P(x0, 2.2)
        hexa = [pol(O, 0.32, 30 + 60 * k) for k in range(6)]; f.poly(hexa, fc=MID, lw=0.9, z=3)
        f.poly([O + P(0, 0.42), O + P(L, 0.2), O + P(L, -0.2), O + P(0, -0.42)], fc=LIGHT, lw=0.9, z=2)
        f.circle(O, 0.5, fc=LIGHT, lw=0.9, z=2); f.poly(hexa, fc=MID, lw=0.9, z=3)
        E = O + P(L - 0.1, 0); d = P(np.cos(rad(ang)), np.sin(rad(ang)))
        f.line(E - d * 1.6, E + d * (1.9 if ang else 1.4), c=GREY, lw=0.6, dash=(4, 3))
        f.arrow(E, E + d * 1.3, c=F, lw=1.7, z=5); f.text(E + d * 1.3, r"$\mathbfit{F}$", c=F, dx=0.3 if ang else 0.0, dy=0.05 if ang else 0.35)
        foot = E + d * ((O - E) @ d)
        if np.linalg.norm(foot - O) > 0.05:
            f.line(O, foot, c=M, lw=1.6, z=4); f.text((O + foot) / 2, "$a$", c=M, dx=-0.25 if ang < 90 else 0.0, dy=0.25 if ang < 90 else -0.3, size=9.5)
        f.dot(O, 0.06, z=6)
    f.cap((2.2, 0.35), "$90^\\circ$: $a = L$, $M = 25$ N m", size=8.5)
    f.cap((7.4, 0.35), "$60^\\circ$: $a = L\\sin 60^\\circ$, $M \\approx 21.7$ N m", size=8.5)
    f.cap((12.6, 0.35), "$0^\\circ$: $a = 0$, $M = 0$", size=8.5)
    f.save("k05_schluessel")

def kran():
    f = Fig(15.8, 5.4)
    A = P(2.0, 1.0); al = 35; L = 5.0
    f.pin(A, size=0.38, gw=1.2)
    B = A + L * P(np.cos(rad(al)), np.sin(rad(al)))
    f.beam(A, B, lw=3.6); f.hinge(A, 0.08)
    f.line(B, B - P(0, 0.8), lw=0.8); f.rect(B - P(0.35, 1.45), B - P(-0.35, 0.8), fc=MID, lw=0.9, z=3)
    f.arrow(B - P(0, 1.15), B - P(0, 2.45), c=F, lw=1.7, z=5); f.text(B - P(0, 2.45), r"$\mathbfit{G}$", c=F, dx=0.35, dy=0.1)
    vB = rot(P(1, 0), al + 90) * 1.3; f.arrow(B, B + vB, c=V, lw=1.6, z=5); f.text(B + vB, r"$\mathbfit{v}_B$", c=V, dx=-0.3, dy=0.25)
    f.arc(A, 1.3, 5, al + 30, col=M, lw=1.5, arrow=True); f.text(pol(A, 1.65, al + 22), r"$\omega$", c=M, size=10)
    f.line(A, A + P(L + 0.5, 0), c=GREY, lw=0.6, dash=(3, 2)); f.angle(A, 0.8, 0, al, label=r"$\alpha$", lr=1.05, size=9)
    f.guide(B, P(B[0], A[1] - 0.95))
    f.dim(P(A[0], A[1] - 0.95), P(B[0], A[1] - 0.95), r"Hebelarm $L\cos\alpha$", off=0.0, size=8.5)
    f.dot(B, z=6); f.text(A, "$A$", dx=-0.4, dy=0.25); f.text(B, "$B$", dx=0.3, dy=0.3)
    x0 = 11.8
    f.cap((x0, 4.4), "$\\mathbf{v}_B \\perp AB$, die Last zeigt nach unten:", size=8.6)
    f.cap((x0, 3.95), "Winkel zwischen ihnen grösser als $90^\\circ$", size=8.6)
    f.cap((x0, 3.0), "$\\mathcal{P} = \\omega M_z = -G\\,\\omega L\\cos\\alpha < 0$", size=9.5)
    f.cap((x0, 2.05), "Die Last bremst den Arm,", size=8.6); f.cap((x0, 1.6), "während er sie hebt.", size=8.6)
    f.save("k05_kran")

def dual():
    f = Fig(15.8, 4.6)
    for c, kind in ((P(2.8, 2.5), "kin"), (P(10.4, 2.5), "dyn")):
        f.potato(c, 4.4, 3.0, seed=41)
        B = c + P(-0.3, -0.2); f.dot(B, 0.07, z=6); f.text(B, "$B$", dx=-0.3, dy=-0.3)
        if kind == "kin":
            f.arrow(B, B + P(1.5, 0.6), c=V, lw=1.8); f.text(B + P(1.5, 0.6), r"$\mathbfit{v}_B$", c=V, dx=0.3, dy=0.2)
            f.moment(B, 0.55, 150, 470, col=M); f.text(B + P(-0.7, 0.75), r"$\boldsymbol{\omega}$", c=M, size=10)
            f.cap((c[0], 0.3), "Kinemate $\\{\\mathbf{v}_B, \\boldsymbol{\\omega}\\}$: wie er sich bewegt", size=8.5)
        else:
            f.arrow(B, B + P(1.4, 0.9), c=F, lw=1.8); f.text(B + P(1.4, 0.9), r"$\mathbfit{R}$", c=F, dx=0.3, dy=0.15)
            f.moment(B, 0.55, 150, 470, col=M); f.text(B + P(-0.75, 0.75), r"$\mathbfit{M}_B$", c=M, size=10)
            f.cap((c[0], 0.3), "Dyname $\\{\\mathbf{R}, \\mathbf{M}_B\\}$: was die Kräfte tun", size=8.5)
    f.text((6.6, 2.85), r"$\mathcal{P} =$", size=11)
    f.text((6.6, 2.1), r"$\mathbfit{v}_B\cdot\mathbfit{R} + \boldsymbol{\omega}\cdot\mathbfit{M}_B$", size=10.5)
    f.text((14.6, 2.5), "", size=8)
    f.save("k05_dual")

kreiselung(); invarianten(); eben(); parallelogramm(); kollergang()
tuer(); fernkontakt(); postulat(); staumauer()
leistungslos(); schluessel(); kran(); dual()
