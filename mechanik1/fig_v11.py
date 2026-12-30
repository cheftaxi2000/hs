from figlib import *

def rot(v, ang):
    a = rad(ang); return np.array([v[0] * np.cos(a) - v[1] * np.sin(a), v[0] * np.sin(a) + v[1] * np.cos(a)])

def bar(f, p, q, lw=2.4, c=INK, dash=None):
    ln = f.line(p, q, c=c, lw=lw, z=3, cap="round")
    if dash: ln.set_dashes(dash)

# ==================== Kapitel 11 ====================
def dreieck():
    f = Fig(15.8, 4.6)
    # Dreieck
    A, B, C = P(0.8, 1.2), P(3.6, 1.2), P(2.2, 3.4)
    for p, q in ((A, B), (B, C), (C, A)): bar(f, p, q)
    for p in (A, B, C): f.hinge(p, 0.09)
    f.arrow(C + P(1.1, 0), C + P(0.12, 0), c=F, lw=1.5)
    f.cap((2.2, 0.35), "Dreieck: unverschieblich", size=8.6, c=M)
    # Viereck
    A, B = P(5.6, 1.2), P(8.2, 1.2); C, D = B + P(0, 2.2), A + P(0, 2.2)
    sh = P(0.9, -0.35)
    for p, q in ((A, B), (B, C + sh), (C + sh, D + sh), (D + sh, A)): bar(f, p, q, c=GREY, lw=1.4, dash=(4, 3))
    for p, q in ((A, B), (B, C), (C, D), (D, A)): bar(f, p, q)
    for p in (A, B, C, D): f.hinge(p, 0.09)
    f.arrow(D + P(-1.0, 0), D + P(-0.12, 0), c=F, lw=1.5)
    f.cap((6.9, 0.35), "Viereck: klappt zusammen", size=8.6, c=F)
    # mit Diagonale
    A, B = P(10.6, 1.2), P(13.2, 1.2); C, D = B + P(0, 2.2), A + P(0, 2.2)
    for p, q in ((A, B), (B, C), (C, D), (D, A), (A, C)): bar(f, p, q)
    for p in (A, B, C, D): f.hinge(p, 0.09)
    f.arrow(D + P(-1.0, 0), D + P(-0.12, 0), c=F, lw=1.5)
    f.cap((11.9, 0.35), "mit Diagonale: zwei Dreiecke, steif", size=8.6, c=M)
    f.save("k11_dreieck")

def ideal():
    f = Fig(15.8, 4.6)
    c = P(3.4, 2.4)
    f.poly([c + P(-1.2, -0.7), c + P(1.3, -0.7), c + P(1.0, 0.9), c + P(-0.6, 1.0)], fc=MID, lw=0.9, z=2)
    for ang in (0, 180, 55):
        d = rot(P(1, 0), ang); n = nrm(d) * 0.22
        L0, L1 = 0.2, 2.6
        f.poly([c + d * L0 + n, c + d * L1 + n, c + d * L1 - n, c + d * L0 - n], fc=LIGHT, lw=0.9, z=3)
        for t in (0.55, 1.0): f.circle(c + d * t, 0.07, fc=INK, ec=INK, z=4)
    f.cap((3.4, 0.25), "wirklicher Knoten: Knotenblech mit Nieten", size=8.5)
    f.text((7.6, 2.4), r"$\Rightarrow$", size=15); f.text((7.6, 3.0), "Modell", size=8.5, c=GREY)
    c2 = P(11.8, 2.4)
    for ang in (0, 180, 55): bar(f, c2, c2 + rot(P(2.6, 0), ang), lw=2.2)
    f.hinge(c2, 0.13)
    f.arrow(c2 + P(0, -1.7), c2 + P(0, -0.17), c=F, lw=1.5) if False else None
    f.cap((11.8, 0.25), "ideal: reibungsfreies Gelenk, gerade gewichtslose Stäbe", size=8.5)
    f.save("k11_ideal")

def nullstab():
    f = Fig(15.8, 5.0)
    def node(c, dirs, zero, load=None, title=("", "")):
        c = np.array(c)
        for i, ang in enumerate(dirs):
            q = c + rot(P(2.0 if ang != -90 else 1.7, 0), ang)
            if i in zero:
                bar(f, c, q, lw=1.6, c=GREY, dash=(4, 3)); f.text((c + q) / 2 + nrm(q - c) * 0.3, "$0$", c=F, size=10)
            else: bar(f, c, q, lw=2.4)
        f.hinge(c, 0.1)
        if load is not None:
            d = rot(P(1, 0), load); f.arrow(c + d * 0.15, c + d * 1.4, c=F, lw=1.6, z=6); f.text(c + d * 1.55, r"$\mathbfit{F}$", c=F, dx=0.3, dy=0.0, size=9)
        f.cap((c[0] + 0.3, 0.55), title[0], size=8.3); f.cap((c[0] + 0.3, 0.15), title[1], size=8.3)
    node((1.6, 2.4), [10, 120], [0, 1], title=("unbelastet, zwei Stäbe nicht in", "einer Linie: beide Nullstäbe"))
    node((7.3, 2.4), [0, 180, 75], [2], title=("unbelastet, zwei Stäbe in einer Linie:", "der dritte ist ein Nullstab"))
    node((12.6, 3.0), [-90, 150], [1], load=90, title=("belastet in Richtung eines Stabs:", "der andere ist ein Nullstab"))
    f.save("k11_nullstab")

def fwpdvl():
    f = Fig(15.8, 5.4)
    a = 1.9; o = P(1.2, 1.4)
    A, C, B, D, E = o, o + P(2 * a, 0), o + P(4 * a, 0), o + P(a, a), o + P(3 * a, a)
    for p, q, n in ((A, D, 1), (A, C, 2), (D, C, 3), (C, E, 4), (C, B, 5), (E, B, 7)):
        bar(f, p, q, lw=2.2); f.text((p + q) / 2 + nrm(q - p) * 0.25 * (1 if n in (2, 5) else -1) * (-1), f"{n}", size=7.5, c=GREY)
    bar(f, D, E, lw=1.3, c=GREY, dash=(4, 3)); f.text((D + E) / 2 + P(0, 0.3), "6 entfernt", size=7.5, c=GREY)
    f.pin(A, size=0.32, gw=0.8); f.roller(B, size=0.32, gw=0.8)
    for p in (A, C, B, D, E): f.hinge(p, 0.08)
    for p, n, dx, dy in ((A, "A", -0.35, 0.15), (C, "C", 0.0, -0.4), (B, "B", 0.4, 0.15), (D, "D", -0.3, 0.3), (E, "E", 0.3, 0.3)): f.text(p, f"${n}$", dx=dx, dy=dy, size=9)
    f.arrow(D, D + P(0.75, 0), c=F, lw=1.5, z=6); f.arrow(E, E - P(0.75, 0), c=F, lw=1.5, z=6)
    f.text(D + P(0.55, -0.3), "$S_6$", c=F, size=8.5); f.text(E - P(0.55, 0.3), "$S_6$", c=F, size=8.5)
    f.arrow(C, C - P(0, 1.0), c=F, lw=1.6, z=6); f.text(C - P(0, 1.0), "$F$", c=F, dx=0.3, dy=0.05, size=9)
    k = 0.42
    for p, v, lab in ((C, P(0, 2 * a), r"$\tilde{\mathbfit{v}}_C$"), (D, P(-a, a), r"$\tilde{\mathbfit{v}}_D$"), (E, P(a, a), r"$\tilde{\mathbfit{v}}_E$")):
        f.arrow(p, p + v * k, c=V, lw=1.5, z=7); f.text(p + v * k, lab, c=V, dx=0.35, dy=0.15, size=8.5)
    f.arc(A, 0.75, 20, 70, col=V, lw=1.2, arrow=True); f.text(A + P(0.85, 0.75), r"$\tilde\omega$", c=V, size=8.5)
    f.arc(B, 0.75, 160, 110, col=V, lw=1.2, arrow=True); f.text(B + P(-0.85, 0.75), r"$\tilde\omega$", c=V, size=8.5)
    x0 = 13.1
    f.cap((x0, 4.6), "Ohne Stab 6: Mechanismus.", size=8.5)
    f.cap((x0, 3.9), "linkes Dreieck dreht um $A$,", size=8.5, c=V); f.cap((x0, 3.5), "rechtes um $B$", size=8.5, c=V)
    f.cap((x0, 2.6), "$S_6$ zieht $D$ und $E$ zusammen;", size=8.5)
    f.cap((x0, 2.2), "$\\tilde{\\mathcal{P}} = 0$ liefert $S_6 = -F$", size=8.8)
    f.save("k11_pdvl")

# ==================== Kapitel 12 ====================
def rauheit():
    f = Fig(15.8, 4.8)
    f.ground(0.4, 5.6, 1.3); f.rect((1.4, 1.3), (4.4, 2.8), fc=LIGHT, lw=1.0)
    f.circle((2.9, 1.3), 0.55, fc="none", ec=F, lw=0.9, z=5)
    f.line((3.4, 1.55), (6.9, 2.6), c=F, lw=0.7, dash=(3, 2))
    c = P(10.6, 2.4); R = 2.3
    f.circle(c, R, fc="white", ec=F, lw=1.0, z=1)
    rs = np.random.RandomState(4)
    xs = np.linspace(c[0] - R, c[0] + R, 27)
    lo = c[1] - 0.15 + rs.uniform(-0.35, 0.25, len(xs)); lo[::2] -= 0.0
    up = lo + 0.08 + np.abs(rs.uniform(0.1, 0.45, len(xs)))
    touch = rs.choice(len(xs), 5, replace=False)
    up[touch] = lo[touch]
    def clip(pts):
        return [p for p in pts if np.linalg.norm(np.array(p) - c) <= R + 1e-6]
    bottom = [(x, y) for x, y in zip(xs, lo)]
    top = [(x, y) for x, y in zip(xs, up)]
    def region(curve, side):
        pts = []
        for x, y in curve:
            dx = x - c[0]; h = np.sqrt(max(R * R - dx * dx, 0))
            pts.append((x, np.clip(y, c[1] - h, c[1] + h)))
        ends = [(xs[-1], c[1] + side * np.sqrt(max(R * R - (xs[-1] - c[0]) ** 2, 0)))]
        arcp = [pol(c, R, a) for a in (np.linspace(0, 180, 60) if side > 0 else np.linspace(360, 180, 60))]
        return pts + [tuple(p) for p in arcp]
    f.poly(region(bottom, -1)[:len(xs)] + [tuple(p) for p in [pol(c, R, a) for a in np.linspace(360, 180, 80)]][::-1][::-1], fc="#d9d9d9", ec="none", z=2)
    f.poly(region(top, 1)[:len(xs)] + [tuple(p) for p in [pol(c, R, a) for a in np.linspace(0, 180, 80)]], fc=LIGHT, ec="none", z=2)
    f.path(region(bottom, -1)[:len(xs)], lw=0.9, z=3); f.path(region(top, 1)[:len(xs)], lw=0.9, z=3)
    for i in touch:
        if abs(xs[i] - c[0]) < R - 0.2: f.dot((xs[i], lo[i]), 0.07, c=F, z=6)
    f.circle(c, R, fc="none", ec=F, lw=1.0, z=7)
    f.text(c + P(0, 1.2), "Klotz", size=8.5); f.text(c + P(0, -1.3), "Unterlage", size=8.5)
    f.cap((3.0, 0.35), "Berührung, stark vergrössert:", size=8.5)
    f.cap((10.6, -0.25), "Kontakt nur an wenigen Spitzen (rot), die sich verhaken", size=8.5)
    f.save("k12_rauheit")

def antrieb():
    f = Fig(15.8, 5.0)
    g = 0.9; R = 1.6; c = P(3.6, g + R)
    f.ground(0.8, 7.4, g); f.circle(c, R, fc=LIGHT, lw=1.0); f.hinge(c, 0.09)
    f.moment(c, 0.75, 120, -150, col=M); f.text(c + P(-0.95, 0.75), "$M_A$", c=M, size=10)
    Z = P(c[0], g)
    f.arrow(Z, Z + P(0, 1.2), c=F, lw=1.6, z=6); f.text(Z + P(0, 1.2), "$N$", c=F, dx=0.3, dy=0.0, size=9)
    f.arrow(Z, Z + P(1.3, 0), c=F, lw=1.8, z=6); f.text(Z + P(1.3, 0), "$F_R$", c=F, dx=0.35, dy=0.25, size=9)
    f.arrow(c, c - P(1.4, 0), c=F, lw=1.5, z=6); f.text(c - P(1.4, 0), "$F$", c=F, dx=-0.3, dy=0.0, size=9)
    f.arrow(c + P(0, R + 1.1), c + P(0, R + 0.05), c=F, lw=1.5, z=6); f.text(c + P(0, R + 1.1), "Last", c=F, dx=0.5, dy=0.0, size=8.5)
    f.arrow(c + P(0.15, 0.0) + P(0, -0.0), c + P(1.6, 0) + P(0, 0.0), c=V, lw=0.0) if False else None
    f.arrow(P(c[0] + R + 0.4, c[1] + 0.6), P(c[0] + R + 1.6, c[1] + 0.6), c=V, lw=1.6); f.text(P(c[0] + R + 1.0, c[1] + 0.95), "Fahrtrichtung", c=V, size=8.2)
    f.dot(Z, 0.07, z=7); f.text(Z, "$Z$", dx=-0.3, dy=-0.3, size=9)
    x0 = 11.8
    f.cap((x0, 4.1), "Das Antriebsmoment $M_A$ will das Rad", size=8.6)
    f.cap((x0, 3.65), "in $Z$ nach hinten durchdrehen lassen.", size=8.6)
    f.cap((x0, 3.2), "Die Haftkraft $F_R$ hält dagegen, nach vorn:", size=8.6)
    f.cap((x0, 2.75), "Sie ist es, die das Fahrzeug antreibt.", size=8.6)
    f.cap((x0, 1.8), "Haften nur, solange $M_A < R\\,\\mu_0 N$,", size=8.6, c=F)
    f.cap((x0, 1.35), "sonst dreht das Rad durch.", size=8.6, c=F)
    f.save("k12_antrieb")

def gleit():
    f = Fig(15.8, 4.6)
    g = 1.4
    f.ground(0.5, 6.4, g); f.rect((2.0, g), (4.4, g + 1.3), fc=LIGHT, lw=1.0)
    f.arrow(P(3.2, g + 1.75), P(4.7, g + 1.75), c=V, lw=1.6); f.text(P(4.7, g + 1.75), r"$\mathbfit{v}$", c=V, dx=0.3, size=9)
    f.arrow(P(3.2, g + 0.02), P(2.0, g + 0.02), c=F, lw=1.8, z=6); f.text(P(2.2, g - 0.35), r"$\mathbfit{F}_R$", c=F, size=9)
    f.cap((3.4, 0.35), "Klotz gleitet auf ruhendem Boden:", size=8.5); f.cap((3.4, -0.05), "Reibung bremst ihn", size=8.5)
    # Förderband
    y = g; x0, x1 = 8.6, 15.2
    f.circle((x0, y - 0.35), 0.35, fc=LIGHT); f.circle((x1, y - 0.35), 0.35, fc=LIGHT)
    f.line((x0, y), (x1, y), lw=1.4); f.line((x0, y - 0.7), (x1, y - 0.7), lw=1.4)
    for xx in np.arange(x0 + 0.5, x1 - 0.3, 0.9): f.arrow((xx, y + 0.0), (xx + 0.45, y + 0.0), c=GREY, lw=0.6) if False else None
    f.arrow(P(x1 - 1.8, y + 0.45), P(x1 - 0.2, y + 0.45), c=GREY, lw=1.6); f.text(P(x1 - 1.0, y + 0.8), "Band: 2 m/s", c=GREY, size=8.2)
    f.rect((10.6, y), (12.8, y + 1.3), fc=LIGHT, lw=1.0)
    f.arrow(P(11.7, y + 1.75), P(12.5, y + 1.75), c=V, lw=1.6); f.text(P(12.5, y + 1.75), "1 m/s", c=V, dx=0.55, size=8.5)
    f.arrow(P(11.7, y + 0.02), P(12.9, y + 0.02), c=F, lw=1.8, z=6); f.text(P(12.7, y + 0.35), r"$\mathbfit{F}_R$", c=F, size=9)
    f.cap((11.9, 0.0), "Band schneller als Klotz: Relativgeschwindigkeit", size=8.5)
    f.cap((11.9, -0.4), "des Klotzes zeigt nach hinten, Reibung nach vorn", size=8.5)
    f.save("k12_gleit")

def zapfenreib():
    f = Fig(15.8, 5.2)
    c = P(3.2, 2.6); Rb = 1.7; rho = 17; ang = 250
    f.circle(c, 2.5, fc=MID, lw=1.0, z=1); f.circle(c, Rb, fc=LIGHT, lw=1.0, z=2)
    d = P(np.cos(rad(ang)), np.sin(rad(ang))); B = c + d * Rb
    Nv = -d * 1.5; t = nrm(d) * -1; FR = t * 1.5 * np.tan(rad(rho)) * 1.0
    Zv = Nv + FR
    f.arrow(B, B + Nv, c=F, lw=1.0, dash=(4, 2), z=5); f.arrow(B, B + FR, c=F, lw=1.0, dash=(4, 2), z=5)
    f.arrow(B, B + Zv, c=F, lw=1.8, z=6); f.text(B + Zv, r"$\mathbfit{Z}$", c=F, dx=0.4, dy=-0.2)
    f.text(B + Nv * 0.55, r"$\mathbfit{N}$", c=F, dx=-0.35, size=8.5); f.text(B + FR, r"$\mathbfit{F}_R$", c=F, dx=-0.35, dy=-0.25, size=8.5)
    uz = unit(Zv); f.line(B - uz * 0.3, B + uz * 4.0, c=F, lw=0.6, dash=(5, 3), z=4)
    rr = Rb * np.sin(rad(rho)); f.circle(c, rr, fc="none", ec=M, lw=0.8, dash=(3, 2), z=5)
    foot = B + uz * ((c - B) @ uz); f.line(c, foot, c=M, lw=1.3, z=6); f.text(c + P(1.25, 0.35), r"$r_L\sin\rho$", c=M, size=8.3)
    f.dot(c, 0.06, z=7); f.text(c, "$O$", dx=-0.32, dy=0.25, size=9); f.dot(B, 0.06, z=7); f.text(B, "$B$", dx=0.3, dy=-0.3, size=9)
    f.text((7.4, 2.6), "$=$", size=15)
    c2 = P(10.0, 2.6); f.circle(c2, Rb, fc=LIGHT, lw=1.0, z=2); f.dot(c2, 0.06, z=7)
    f.arrow(c2, c2 + Zv, c=F, lw=1.8, z=6); f.text(c2 + Zv, r"$\mathbfit{Z}$", c=F, dx=0.3, dy=0.1)
    f.moment(c2, 0.7, 200, -60, col=M); f.text(c2 + P(-0.9, 0.7), "$M_R$", c=M, size=10)
    x0 = 13.7
    f.cap((x0, 4.2), "Mit Reibung geht $\\mathbf{Z}$ nicht", size=8.5); f.cap((x0, 3.8), "mehr durch die Mitte $O$,", size=8.5)
    f.cap((x0, 3.4), "sondern tangiert den Reibungs-", size=8.5); f.cap((x0, 3.0), "kreis (grün gestrichelt).", size=8.5)
    f.cap((x0, 2.1), "Auf $O$ reduziert: Kraft $\\mathbf{Z}$", size=8.5); f.cap((x0, 1.7), "plus Reibungsmoment $M_R$", size=8.5)
    f.save("k12_zapfen")

# ==================== Kapitel 13 ====================
def seilpolygon():
    f = Fig(15.8, 5.2)
    A, B, C, D = P(0.8, 4.2), P(3.2, 2.0), P(6.0, 2.5), P(8.0, 4.4)
    f.ground(0.3, 1.3, 4.2 + 0.0, side=1) if False else None
    for p, q in ((A, B), (B, C), (C, D)): f.line(p, q, lw=1.5, z=3)
    for p in (A, D): f.hinge(p, 0.09); f.line(p, p + P(0, 0.5), lw=0.8); f.ground(p[0] - 0.4, p[0] + 0.4, p[1] + 0.5, side=1)
    f.arrow(B, B - P(0, 1.3), c=F, lw=1.6, z=6); f.text(B - P(0, 1.3), r"$\mathbfit{F}_1$", c=F, dx=0.35, size=9)
    f.arrow(C, C - P(0, 0.9), c=F, lw=1.6, z=6); f.text(C - P(0, 0.9), r"$\mathbfit{F}_2$", c=F, dx=0.35, size=9)
    for p, n in ((A, "A"), (B, "B"), (C, "C"), (D, "D")): f.text(p, f"${n}$", dx=-0.3, dy=0.25 if n in "AD" else -0.3, size=9)
    f.dot(B, 0.06, z=7); f.dot(C, 0.06, z=7)
    # Knoten B: Kräftedreieck
    o = P(11.2, 1.1); k = 1.0
    uBA, uBC = unit(A - B), unit(C - B)
    Mx = np.array([uBA, uBC]).T; s = np.linalg.solve(Mx, P(0, 1.3))
    SA, SC = uBA * s[0], uBC * s[1]
    p0 = o; p1 = p0 + P(0, -1.3) * -1 * 0 + P(0, 0)
    f.arrow(o, o + P(0, -1.3) * -1 * 0 + P(0, 0), c=F, lw=0) if False else None
    q1 = o + P(0, 1.3) * 0
    a1 = o; a2 = a1 + P(0, -1.3) * -1 * 0
    # Dreieck: F1 nach unten, dann S_BC, dann S_BA schließt
    t0 = P(11.5, 4.3); t1 = t0 + P(0, -1.3) * k * 1.6; t2 = t1 + SC * k * 1.6;
    f.arrow(t0, t1, c=F, lw=1.5); f.text((t0 + t1) / 2, r"$\mathbfit{F}_1$", c=F, dx=-0.4, size=9)
    f.arrow(t1, t2, c=INK, lw=1.5); f.text((t1 + t2) / 2, r"$\mathbfit{S}_{BC}$", dx=0.3, dy=-0.35, size=9)
    f.arrow(t2, t0, c=INK, lw=1.5); f.text((t2 + t0) / 2, r"$\mathbfit{S}_{BA}$", dx=0.5, dy=0.1, size=9)
    f.cap((12.4, 1.2), "Gleichgewicht am Knoten $B$:", size=8.5); f.cap((12.4, 0.8), "geschlossenes Kräftedreieck", size=8.5)
    f.cap((4.4, 0.35), "Seilpolygon: zwischen den Lasten gerade", size=8.5)
    f.save("k13_polygon")

def rolle():
    f = Fig(15.8, 4.8)
    c = P(3.2, 3.0); r = 1.0
    f.circle(c, r, fc=LIGHT, lw=1.0, z=2); f.hinge(c, 0.08)
    f.line(c, c + P(0, 1.4), lw=1.0); f.ground(c[0] - 0.6, c[0] + 0.6, c[1] + 1.4, side=1)
    a1, a2 = 180, 330
    p1 = pol(c, r, a1); p2 = pol(c, r, a2)
    f.arc(c, r, a2, a1 + 360 - 360 + 0, col=INK, lw=1.4) if False else None
    f.arc(c, r, -30, 180, col=INK, lw=1.6)
    d1 = P(0, -1); d2 = rot(P(0, -1), 60)
    f.line(p1, p1 + d1 * 1.6, lw=1.6); f.line(p2, p2 + rot(d2, 0) * 1.6, lw=1.6)
    f.arrow(p1 + d1 * 1.0, p1 + d1 * 2.2, c=F, lw=1.6); f.text(p1 + d1 * 2.2, r"$S_1$", c=F, dx=-0.3, size=9)
    t2 = unit(rot(P(1, 0), a2 - 90)) * 1.0
    f.arrow(p2 + d2 * 1.0, p2 + d2 * 2.2, c=F, lw=1.6); f.text(p2 + d2 * 2.2, r"$S_2$", c=F, dx=0.35, size=9)
    f.line(c, p1, c=M, lw=1.0); f.line(c, p2, c=M, lw=1.0); f.text((c + p1) / 2, "$r$", c=M, dy=0.25, size=9); f.text((c + p2) / 2, "$r$", c=M, dx=0.1, dy=0.25, size=9)
    x0 = 11.2
    f.cap((x0, 3.9), "Momentenbedingung um die reibungsfreie Achse:", size=8.6)
    f.cap((x0, 3.2), "$r\\,S_1 - r\\,S_2 = 0 \\quad\\Rightarrow\\quad S_1 = S_2$", size=9.5)
    f.cap((x0, 2.3), "Beide Seilkräfte haben denselben Hebelarm $r$,", size=8.6)
    f.cap((x0, 1.85), "egal unter welchem Winkel das Seil abläuft.", size=8.6)
    f.cap((x0, 1.0), "Die Rolle lenkt die Kraft nur um.", size=8.6, c=M)
    f.save("k13_rolle")

def leitlinie():
    f = Fig(15.8, 5.6)
    a = 1.6; o = P(5.0, 0.7)
    xs = np.linspace(-3.4, 2.6, 200); ys = a * np.cosh(xs / a)
    s = 0.62
    pts = [o + P(x, y) * s for x, y in zip(xs, ys)]
    f.path(pts, lw=1.6, z=3)
    f.line(o + P(-4.2, 0) * s, o + P(4.6, 0) * s, c=GREY, lw=0.7, dash=(6, 3)); f.text(o + P(4.8, 0) * s, "Leitlinie ($x$-Achse)", c=GREY, ha="left", size=8.2)
    B = pts[0]; C = pts[-1]
    f.hinge(B, 0.08); f.line(B, B + P(0, 0.4), lw=0.8); f.ground(B[0] - 0.4, B[0] + 0.4, B[1] + 0.4, side=1)
    rr = 0.18; f.circle(C + P(rr, 0), rr, fc=LIGHT, lw=0.9, z=4)
    f.line(C + P(2 * rr, 0), P(C[0] + 2 * rr, o[1]), lw=1.6, z=3)
    f.dot(P(C[0] + 2 * rr, o[1]), 0.07, c=F, z=6)
    f.dim(P(C[0] + 0.9, o[1]), P(C[0] + 0.9, C[1]), "$y_C$", off=0.0, size=8.5)
    A = o + P(0, a) * s; f.dot(A, 0.06); f.text(A, "$A$", dy=-0.3, size=9)
    f.dim(P(o[0], o[1]), A, "$a$", off=0.25, size=8.5)
    f.text(B, "$B$", dx=-0.3, dy=0.0, size=9); f.text(C, "$C$", dx=-0.25, dy=0.3, size=9)
    x0 = 12.6
    f.cap((x0, 4.4), "In jedem Punkt ist $S = p\\,y$:", size=8.8)
    f.cap((x0, 3.95), "die Seilkraft ist das Gewicht eines", size=8.8)
    f.cap((x0, 3.5), "Seilstücks der Länge $y$.", size=8.8)
    f.cap((x0, 2.6), "Hinter der Rolle $C$ trägt das freie Stück", size=8.8)
    f.cap((x0, 2.15), "genau $S = p\\,y_C$: Es reicht deshalb", size=8.8)
    f.cap((x0, 1.7), "bis zur Leitlinie hinunter (roter Punkt).", size=8.8)
    f.save("k13_leitlinie")

def durchhang():
    f = Fig(15.8, 4.6)
    x0, x1, yt = 1.0, 9.0, 3.8
    for x in (x0, x1): f.line((x, 0.6), (x, yt + 0.3), lw=2.6, c="#7a7a7a")
    f.ground(0.3, 9.7, 0.6)
    l = x1 - x0
    for fs, col, lab in ((2.0, INK, "Horizontalzug $H$"), (1.0, V, "Horizontalzug $2H$")):
        xs = np.linspace(x0, x1, 100); ys = yt - fs * (1 - ((xs - (x0 + x1) / 2) / (l / 2)) ** 2)
        f.path(np.column_stack([xs, ys]), c=col, lw=1.5, z=3)
    f.dim(((x0 + x1) / 2 + 0.3, yt), ((x0 + x1) / 2 + 0.3, yt - 2.0), "$f$", off=0.0, size=8.5)
    f.dim(((x0 + x1) / 2 - 0.3, yt), ((x0 + x1) / 2 - 0.3, yt - 1.0), "$f/2$", off=0.0, size=8.5)
    f.dim((x0, 0.95), (x1, 0.95), "$l$", off=0.0, size=8.5)
    f.text(((x0 + x1) / 2 + 2.6, yt - 1.55), "$H$", size=9); f.text(((x0 + x1) / 2 + 2.6, yt - 0.55), "$2H$", c=V, size=9)
    x0t = 12.8
    f.cap((x0t, 3.6), "flaches Seil: $f \\approx \\dfrac{p\\,l^2}{8H}$", size=9.5)
    f.cap((x0t, 2.5), "doppelter Zug, halber Durchhang.", size=8.6)
    f.cap((x0t, 1.6), "Ganz gerade spannen geht nie:", size=8.6, c=F); f.cap((x0t, 1.15), "dafür müsste $H$ unendlich sein.", size=8.6, c=F)
    f.save("k13_durchhang")

def poller():
    f = Fig(15.8, 5.2)
    c = P(2.6, 2.4); w, h = 1.3, 2.6
    f.rect(c - P(w / 2, h / 2), c + P(w / 2, h / 2), fc=MID, lw=1.0, z=1)
    f.ell = None
    for k in range(3):
        y = c[1] - 0.8 + k * 0.55
        f.path([(c[0] - w / 2, y), (c[0] + w / 2, y + 0.25)], lw=2.2, z=3)
    f.line((c[0] + w / 2, c[1] + 0.85), (c[0] + 3.2, c[1] + 0.85), lw=2.2, z=3)
    f.line((c[0] - w / 2, c[1] - 0.8), (c[0] - 2.0, c[1] - 0.8), lw=2.2, z=3)
    f.arrow((c[0] + 2.4, c[1] + 0.85), (c[0] + 3.6, c[1] + 0.85), c=F, lw=2.4); f.text((c[0] + 3.6, c[1] + 1.2), "$S_2$ (Schiff)", c=F, size=9)
    f.arrow((c[0] - 1.6, c[1] - 0.8), (c[0] - 2.1, c[1] - 0.8), c=F, lw=1.0); f.text((c[0] - 2.0, c[1] - 1.15), "$S_1$ (Hand)", c=F, size=9)
    f.cap((2.8, 0.3), "Tau mehrmals um den Poller", size=8.5)
    # Balken
    o = P(8.6, 0.9); vals = [(1, 2.57), (2, 6.59), (4, 43.4), (6, 286.0)]
    hmax = 3.4
    for i, (n, v) in enumerate(vals):
        x = o[0] + i * 1.5; hh = np.log10(v) / np.log10(300) * hmax
        f.rect((x, o[1]), (x + 0.9, o[1] + hh), fc="#d7e6f4", ec=V, lw=0.9)
        f.text((x + 0.45, o[1] + hh + 0.3), f"{v:.0f}" if v > 10 else f"{v:.1f}", size=8.5)
        f.text((x + 0.45, o[1] - 0.3), f"{n/2:g}" if n % 2 else f"{n//2}", size=8.5)
    f.line((o[0] - 0.2, o[1]), (o[0] + 6.0, o[1]), lw=0.8)
    f.cap((11.4, 0.1), "Umschlingungen (bei $\\mu_0 = 0.3$)", size=8.3)
    f.cap((11.4, 5.0), "Haltefaktor $S_2/S_1 = e^{\\mu_0\\alpha}$ (logarithmisch)", size=8.6)
    f.save("k13_poller")

# ==================== Kapitel 14 ====================
def sechs():
    f = Fig(15.8, 5.6)
    o = P(3.6, 2.4); Q = lambda *v: f.proj(o, *v)
    # Balkenstück: x nach rechts -> wir nutzen y als Balkenachse
    bw, bh = 0.7, 1.0
    corners = [(-bw, -bh), (bw, -bh), (bw, bh), (-bw, bh)]
    back = [Q(x, -4.0, z) for x, z in corners]; front = [Q(x, 0, z) for x, z in corners]
    f.poly([Q(-bw, -4.0, bh), Q(bw, -4.0, bh), Q(bw, 0, bh), Q(-bw, 0, bh)], fc="#e6e6e6", lw=0.9, z=1)
    f.poly([Q(bw, -4.0, -bh), Q(bw, 0, -bh), Q(bw, 0, bh), Q(bw, -4.0, bh)], fc="#dcdcdc", lw=0.9, z=1)
    f.poly(front, fc="#f6dede", lw=1.0, z=2)
    C = Q(0, 0, 0); f.dot(C, 0.07, z=7); f.text(C, "$C$", dx=-0.25, dy=-0.3, size=9)
    def F_(v, lab, dx, dy, col=F, mom=False):
        p = Q(*v)
        if mom: f.mvec(C, p, c=M, lw=1.5, z=6)
        else: f.arrow(C, p, c=F, lw=1.6, z=6)
        f.text(p, lab, c=M if mom else F, dx=dx, dy=dy, size=9.5)
    F_((0, 2.0, 0), "$N$", 0.3, 0.15); F_((0, 0, 1.9), "$Q_z$", 0.35, 0.05); F_((-2.2, 0, 0), "$Q_y$", 0.35, 0.1)
    F_((0, 3.4, 0), "$T$", 0.3, 0.15, mom=True); F_((0, 0, 3.0), "$M_z$", 0.4, 0.05, mom=True); F_((-3.8, 0, 0), "$M_y$", 0.4, 0.1, mom=True)
    f.text(Q(0, -2.0, bh) + P(0, 0.35), "Balken (linker Teil)", size=8, c=GREY)
    x0 = 11.4
    f.cap((x0, 4.7), "Am Schnitt wirken 6 Grössen:", size=8.8)
    f.cap((x0, 4.0), "$N$: Normalkraft (längs der Achse)", size=8.6, c=F)
    f.cap((x0, 3.55), "$Q_y, Q_z$: Querkräfte (in der Schnittfläche)", size=8.6, c=F)
    f.cap((x0, 2.85), "$T$: Torsionsmoment (um die Achse)", size=8.6, c=M)
    f.cap((x0, 2.4), "$M_y, M_z$: Biegemomente (um Querachsen)", size=8.6, c=M)
    f.cap((x0, 1.5), "($x$ längs der Achse nach rechts, $y$ nach hinten, $z$ nach oben)", size=8, c=GREY)
    f.save("k14_sechs")

def wirkung():
    f = Fig(15.8, 4.4)
    y = 2.4
    # Zug
    x = 0.4; f.rect((x + 0.5, y - 0.4), (x + 2.9, y + 0.4), fc="none", ec=GREY, lw=0.6, dash=(3, 2)); f.rect((x + 0.3, y - 0.33), (x + 3.1, y + 0.33), fc=LIGHT, lw=1.0)
    f.arrow((x + 0.3, y), (x - 0.4, y), c=F, lw=1.5); f.arrow((x + 3.1, y), (x + 3.8, y), c=F, lw=1.5)
    f.cap((x + 1.7, 0.6), "$N$: zieht in die Länge", size=8.4)
    # Abscheren
    x = 4.5
    f.rect((x + 0.3, y - 0.45), (x + 1.5, y + 0.45), fc=LIGHT, lw=1.0); f.rect((x + 1.5, y - 0.75), (x + 2.7, y + 0.15), fc=LIGHT, lw=1.0)
    f.arrow((x + 0.9, y + 1.25), (x + 0.9, y + 0.5), c=F, lw=1.5); f.arrow((x + 2.1, y - 1.55), (x + 2.1, y - 0.8), c=F, lw=1.5)
    f.cap((x + 1.5, 0.6), "$Q$: schert ab", size=8.4)
    # Torsion
    x = 8.0; L = 2.8
    f.rect((x + 0.3, y - 0.45), (x + 0.3 + L, y + 0.45), fc=LIGHT, lw=1.0)
    for k in range(4):
        x1 = x + 0.5 + k * 0.6; f.line((x1, y - 0.45), (x1 + 0.45, y + 0.45), c=GREY, lw=0.7)
    f.ax.add_patch(matplotlib.patches.Ellipse((x + 0.3, y), 0.35, 0.9, fc=LIGHT, ec=INK, lw=0.9, zorder=3))
    f.arc(P(x + 0.3, y), 0.65, 120, 240, col=M, lw=1.4, arrow=True); f.arc(P(x + 0.3 + L, y), 0.65, -60, 60, col=M, lw=1.4, arrow=True)
    f.cap((x + 1.7, 0.6), "$T$: verdreht", size=8.4)
    # Biegung
    x = 12.2; R = 4.0; c = P(x + 1.7, y + R - 0.45)
    th = np.linspace(252, 288, 50)
    outer = [pol(c, R + 0.3, a) for a in th]; inner = [pol(c, R - 0.3, a) for a in th[::-1]]
    f.poly(outer + inner, fc=LIGHT, lw=1.0)
    eL, eR = pol(c, R, 252), pol(c, R, 288)
    f.arc(eL, 0.6, 235, 125, col=M, lw=1.4, arrow=True); f.arc(eR, 0.6, -55, 55, col=M, lw=1.4, arrow=True)
    f.cap((x + 1.7, 0.6), "$M$: biegt", size=8.4)
    f.save("k14_wirkung")

def saeule():
    f = Fig(15.8, 5.6)
    g = 0.6; Lh = 4.4; xc = 2.4; w = 0.8
    f.ground(1.0, 3.8, g); f.rect((xc - w / 2, g), (xc + w / 2, g + Lh), fc=LIGHT, lw=1.0)
    xcut = 1.5
    f.line((xc - w / 2 - 0.3, g + xcut), (xc + w / 2 + 0.3, g + xcut), c=F, lw=0.9, dash=(4, 2))
    f.rect((xc - w / 2, g + xcut), (xc + w / 2, g + Lh), fc="#f6dede", lw=1.0)
    f.arrow((xc, g + xcut + (Lh - xcut) / 2), (xc, g + xcut + (Lh - xcut) / 2 - 0.9), c=F, lw=1.5, z=5)
    f.text((xc + 1.3, g + xcut + (Lh - xcut) / 2 - 0.3), r"$G\frac{L-x}{L}$", c=F, size=9)
    f.dim((xc - w / 2 - 0.6, g), (xc - w / 2 - 0.6, g + xcut), "$x$", off=0.0, size=8.5)
    # Diagramm N(x)
    o = P(7.0, g)
    f.line(o, o + P(0, Lh), lw=0.8); f.text(o + P(0, Lh + 0.3), "$x$", size=9)
    f.line(o, o + P(-2.2, 0), c=F, lw=1.4); f.poly([o, o + P(-2.2, 0), o + P(0, Lh)], fc="#f6dede", ec=F, lw=1.2)
    f.text(o + P(-2.2, -0.3), "$-G$", c=F, size=9); f.text(o + P(-1.0, 1.4), "$N(x)$", c=F, size=9.5)
    f.text(o + P(0.25, Lh), "$0$", size=8.5)
    x0 = 12.3
    f.cap((x0, 4.4), "Schnitt bei $x$: das obere Stück", size=8.6)
    f.cap((x0, 3.95), "(rosa) drückt mit seinem Gewicht.", size=8.6)
    f.cap((x0, 3.0), "$N(x) = -G\\,\\frac{L-x}{L}$", size=9.5)
    f.cap((x0, 2.0), "unten am stärksten gedrückt,", size=8.6); f.cap((x0, 1.55), "oben null", size=8.6)
    f.save("k14_saeule")

def regeln():
    f = Fig(15.8, 7.0)
    cols = ["keine Last", "Gleichlast", "Einzelkraft", "Einzelmoment"]
    W = 3.3; gap = 0.55
    for i, t in enumerate(cols):
        x0 = 0.6 + i * (W + gap)
        f.text((x0 + W / 2, 6.65), t, size=8.8)
        yb = 5.6
        f.beam((x0, yb), (x0 + W, yb), lw=2.6)
        if i == 1: f.dload(x0, x0 + W, yb + 0.05, 0.55, n=8)
        if i == 2: f.arrow((x0 + W / 2, yb + 0.85), (x0 + W / 2, yb + 0.06), c=F, lw=1.5)
        if i == 3: f.moment(P(x0 + W / 2, yb), 0.32, -20, 280, col=M)
        # Q
        yq = 3.6; f.line((x0, yq), (x0 + W, yq), c=GREY, lw=0.6)
        if i == 0: f.path([(x0, yq - 0.45), (x0 + W, yq - 0.45)], c=F, lw=1.5)
        if i == 1: f.path([(x0, yq - 0.6), (x0 + W, yq + 0.6)], c=F, lw=1.5)
        if i == 2: f.path([(x0, yq - 0.45), (x0 + W / 2, yq - 0.45)], c=F, lw=1.5); f.path([(x0 + W / 2, yq + 0.45), (x0 + W, yq + 0.45)], c=F, lw=1.5); f.line((x0 + W / 2, yq + 0.45), (x0 + W / 2, yq - 0.45), c=F, lw=0.7, dash=(2, 2))
        if i == 3: f.path([(x0, yq - 0.35), (x0 + W, yq - 0.35)], c=F, lw=1.5)
        # M
        ym = 1.4; f.line((x0, ym), (x0 + W, ym), c=GREY, lw=0.6)
        xs = np.linspace(0, 1, 60)
        if i == 0: f.path([(x0, ym - 0.5), (x0 + W, ym + 0.5)], c=M, lw=1.5)
        if i == 1: f.path(np.column_stack([x0 + xs * W, ym + 2.4 * xs * (1 - xs) * 1.0 - 0.0]), c=M, lw=1.5)
        if i == 2: f.path([(x0, ym), (x0 + W / 2, ym + 0.8), (x0 + W, ym)], c=M, lw=1.5)
        if i == 3: f.path([(x0, ym - 0.1), (x0 + W / 2, ym + 0.4)], c=M, lw=1.5); f.path([(x0 + W / 2, ym - 0.6), (x0 + W, ym - 0.1)], c=M, lw=1.5); f.line((x0 + W / 2, ym + 0.4), (x0 + W / 2, ym - 0.6), c=M, lw=0.7, dash=(2, 2))
        f.cap((x0 + W / 2, 2.55), ["konstant", "linear", "Sprung", "unverändert"][i], size=8.2, c=F)
        f.cap((x0 + W / 2, 0.3), ["linear", "Parabel", "Knick", "Sprung"][i], size=8.2, c=M)
    f.text((0.0, 3.6), "$Q$", c=F, size=10); f.text((0.0, 1.4), "$M$", c=M, size=10)
    f.save("k14_regeln")

dreieck(); ideal(); nullstab(); fwpdvl()
rauheit(); antrieb(); gleit(); zapfenreib()
seilpolygon(); rolle(); leitlinie(); durchhang(); poller()
sechs(); wirkung(); saeule(); regeln()
