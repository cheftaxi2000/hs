from figlib import *

def rot(v, ang):
    a = rad(ang); return np.array([v[0] * np.cos(a) - v[1] * np.sin(a), v[0] * np.sin(a) + v[1] * np.cos(a)])


# ---------- orthographische Projektion für Kugeln (Umriss ist ein echter Kreis) ----------
AZ, EL = 25.0, 18.0
DV = np.array([np.cos(rad(AZ)) * np.cos(rad(EL)), np.sin(rad(AZ)) * np.cos(rad(EL)), np.sin(rad(EL))])
def oq(o, x, y, z):
    a, e = rad(AZ), rad(EL)
    return np.array([o[0] - x * np.sin(a) + y * np.cos(a), o[1] + z * np.cos(e) - (x * np.cos(a) + y * np.sin(a)) * np.sin(e)])
def curve3(f, o, pts3, col=GREY, lw=0.8, center=(0, 0, 0), z=2, hidden=True):
    pts3 = np.array(pts3, float); vis = (pts3 - np.array(center)) @ DV > 0
    seg, cur = [], [0]
    for i in range(1, len(pts3)):
        if vis[i] != vis[i - 1]: seg.append((cur, vis[i - 1])); cur = [i - 1]
        cur.append(i)
    seg.append((cur, vis[len(pts3) - 1]))
    for idx, v in seg:
        pp = [oq(o, *pts3[i]) for i in idx]
        if v: f.path(pp, c=col, lw=lw, z=z)
        elif hidden: f.path(pp, c=col, lw=lw * 0.7, dash=(2, 2), z=z - 0.5)
def sph(th, ps, r=1.0):
    return r * np.array([np.sin(rad(th)) * np.cos(rad(ps)), np.sin(rad(th)) * np.sin(rad(ps)), np.cos(rad(th))])

# ==================== Kapitel 1 ====================
def starr():
    f = Fig(15.8, 4.8)
    rel = {"P": (-0.95, -0.35), "Q": (0.85, -0.5), "R": (0.05, 0.65)}
    for c, ang, t in (((2.0, 2.5), 0, "t_1"), ((6.3, 2.7), 38, "t_2")):
        f.potato(c, 3.0, 2.3, ang=ang, seed=21)
        pts = {k: np.array(c) + rot(v, ang) for k, v in rel.items()}
        for a, b, lab in (("P", "Q", "$d_1$"), ("Q", "R", "$d_2$"), ("R", "P", "$d_3$")):
            f.line(pts[a], pts[b], lw=0.8, c=GREY)
            m = (pts[a] + pts[b]) / 2; f.text(m, lab, size=8, c=GREY, bg=True)
        for k, p in pts.items(): f.dot(p, 0.06); f.text(p, f"${k}$", size=8.5, dx=0.0, dy=-0.28 if k != "R" else 0.28)
        f.text((c[0], c[1] - 1.55), f"${t}$", size=9)
    a = FancyArrowPatch((3.3, 3.9), (5.2, 4.05), connectionstyle="arc3,rad=-0.3", arrowstyle="-|>,head_length=4,head_width=2.2", color=GREY, lw=0.9)
    f.ax.add_patch(a)
    f.cap((4.15, 0.15), "starr: alle Abstände und Winkel bleiben", size=8.5)
    # verformbar
    c0 = P(12.6, 2.5)
    f.poly([c0 + P(-1.7, -0.65), c0 + P(1.7, -0.65), c0 + P(1.7, 0.65), c0 + P(-1.7, 0.65)], fc=LIGHT, z=2)
    f.rect(c0 - P(1.3, 1.0), c0 + P(1.3, 1.0), fc="none", ec=GREY, lw=0.7, z=3, dash=(3, 2))
    for y0, d in ((c0[1] + 1.6, -1), (c0[1] - 1.6, 1)):
        for x in (-0.9, 0, 0.9): f.arrow((c0[0] + x, y0), (c0[0] + x, y0 + d * 0.85), c=F, lw=1.2)
    p1, q1 = c0 + P(-0.6, 0.0), c0 + P(0.6, 0.35)
    f.dot(p1, 0.06); f.dot(q1, 0.06); f.line(p1, q1, c=GREY, lw=0.8); f.text(p1, "$P$", dx=-0.25, dy=-0.2, size=8.5); f.text(q1, "$Q$", dx=0.25, dy=0.15, size=8.5)
    f.cap((12.6, 0.15), "verformbar: Abstände ändern sich", size=8.5)
    f.cap((14.85, 3.6), "vorher", size=7.5, c=GREY)
    f.save("k01_starr")

def bezug():
    f = Fig(15.8, 4.6)
    y0 = 0.9
    f.ground(0.2, 10.0, y0)
    f.line((0.4, y0 + 0.25), (9.4, y0 + 0.25), c=GREY, lw=1.0)
    w0, w1 = 1.4, 6.6
    f.poly([(w0, y0 + 0.55), (w1, y0 + 0.55), (w1, y0 + 2.7), (w0, y0 + 2.7)], fc=LIGHT, lw=1.0)
    for x in (w0 + 0.7, w1 - 0.7): f.circle((x, y0 + 0.42), 0.17, fc="white", lw=0.9, z=3)
    for x in (w0 + 0.4, w0 + 1.6, w0 + 2.8, w0 + 4.0):
        f.rect((x, y0 + 1.55), (x + 0.85, y0 + 2.35), fc="white", lw=0.7, z=2)
    hx = 3.3; f.circle((hx, y0 + 1.9), 0.17, fc="white", lw=0.9, z=4); f.line((hx, y0 + 1.72), (hx, y0 + 1.15), lw=1.2, z=4)
    f.line((hx, y0 + 1.15), (hx + 0.45, y0 + 1.15), lw=1.2, z=4); f.line((hx + 0.45, y0 + 1.15), (hx + 0.45, y0 + 0.75), lw=1.2, z=4)
    f.arrow((w1 + 0.2, y0 + 1.6), (w1 + 1.7, y0 + 1.6), c=V, lw=1.8)
    f.text((w1 + 0.95, y0 + 2.0), "100 km/h", c=V, size=8.5)
    gx = 9.4; f.circle((gx, y0 + 1.25), 0.17, fc="white", lw=0.9); f.line((gx, y0 + 1.08), (gx, y0 + 0.45), lw=1.2)
    f.line((gx, y0 + 0.45), (gx - 0.18, y0 + 0.0), lw=1.2); f.line((gx, y0 + 0.45), (gx + 0.18, y0 + 0.0), lw=1.2)
    f.cap((4.0, 4.15), "Fahrgast relativ zum Wagen: in Ruhe", size=8.5)
    f.cap((4.0, 3.75), "relativ zum Boden: 100 km/h", size=8.5, c=V)
    f.cap((9.4, 2.75), "Beobachter", size=8, c=GREY); f.cap((9.4, 2.4), "am Boden", size=8, c=GREY)
    # Rechtssystem
    o = P(12.6, 1.3)
    f.axes3(o, l=2.0)
    f.ell(o, (0, 0, 0), 0.9, 8, 82, col=M, lw=1.2, arrow=True)
    f.cap((13.2, 4.2), "Rechtssystem: Finger von $x$ nach $y$", size=8.3)
    f.cap((13.2, 3.82), "krümmen, Daumen zeigt nach $z$", size=8.3)
    f.save("k01_bezug")

def atan():
    f = Fig(15.8, 4.6)
    o = P(3.6, 2.3)
    f.axes2(o, 2.6, 2.0, neg=2.6)
    f.line(o + P(-2.0, -2.0), o + P(2.0, 2.0), c=GREY, lw=0.6, dash=(5, 3))
    A, B = o + P(1.3, 1.3), o + P(-1.3, -1.3)
    f.arrow(o, A, c=INK, lw=1.2); f.arrow(o, B, c=INK, lw=1.2)
    f.dot(A); f.dot(B); f.text(A, "$(1,1)$", dx=0.55, dy=0.0, size=9); f.text(B, "$(-1,-1)$", dx=-0.4, dy=-0.35, size=9)
    f.angle(o, 0.55, 0, 45, label=r"$45^\circ$", lr=0.95, size=8.3, col=M)
    f.arc(o, 0.85, 0, 225, col=F, lw=0.8, arrow=True); f.text(o + P(-0.95, 0.7), r"$225^\circ$", c=F, size=8.3)
    x0 = 11.0
    f.cap((x0, 3.6), "Beide Punkte haben $y/x = 1$,", size=9); f.cap((x0, 3.15), "also $\\tan\\varphi = 1$.", size=9)
    f.cap((x0, 2.2), "Der Tangens allein unterscheidet", size=9); f.cap((x0, 1.75), "$45^\\circ$ und $225^\\circ$ nicht.", size=9)
    f.cap((x0, 0.8), "Darum immer den Quadranten prüfen", size=9, c=F); f.cap((x0, 0.35), "(Vorzeichen von $x$ und $y$).", size=9, c=F)
    f.save("k01_atan")

def flaechen():
    f = Fig(15.8, 6.6)
    # ---------- zylindrisch ----------
    o = P(3.6, 1.2); Q = lambda *v: f.proj(o, *v)
    R, Hh, zM, phM = 1.7, 3.8, 2.1, 72
    ts = np.linspace(0, 360, 181)
    def cyl(z, back=False):
        pts = np.array([Q(R * np.cos(rad(t)), R * np.sin(rad(t)), z) for t in ts]); return pts
    # Mantel
    t1, t2 = 112.8, 292.8
    side = [Q(R * np.cos(rad(t)), R * np.sin(rad(t)), 0) for t in np.linspace(t2 - 360, t1, 90)] + \
           [Q(R * np.cos(rad(t)), R * np.sin(rad(t)), Hh) for t in np.linspace(t1, t2 - 360, 90)]
    f.poly(side, fc="#eeeeee", ec="none", z=0)
    f.path(cyl(Hh), c=GREY, lw=0.7, z=1)
    front = [Q(R * np.cos(rad(t)), R * np.sin(rad(t)), 0) for t in np.linspace(t2 - 360, t1, 90)]
    back = [Q(R * np.cos(rad(t)), R * np.sin(rad(t)), 0) for t in np.linspace(t1, t2, 90)]
    f.path(front, c=GREY, lw=0.7, z=1); f.path(back, c=GREY, lw=0.6, dash=(2, 2), z=1)
    for t in (t1, t2): f.line(Q(R * np.cos(rad(t)), R * np.sin(rad(t)), 0), Q(R * np.cos(rad(t)), R * np.sin(rad(t)), Hh), c=GREY, lw=0.7, z=1)
    u = np.array([np.cos(rad(phM)), np.sin(rad(phM)), 0])
    hp = [Q(0, 0, 0), Q(*(u * 2.7)), Q(*(u * 2.7 + [0, 0, Hh])), Q(0, 0, Hh)]
    f.poly(hp, fc="#cfe0f2", ec="#6f95bf", lw=0.6, z=2, alpha=0.55)
    L = 2.6
    pl = [Q(-L * 0.55, -L * 0.75, zM), Q(L * 0.9, -L * 0.75, zM), Q(L * 0.9, L * 0.95, zM), Q(-L * 0.55, L * 0.95, zM)]
    f.poly(pl, fc="#f3dfcf", ec="#c49a7a", lw=0.6, z=2, alpha=0.45)
    f.line(Q(0, 0, -0.4), Q(0, 0, Hh + 0.7), c=INK, lw=0.7, dash=(6, 3, 1, 3), z=3); f.text(Q(0, 0, Hh + 0.85), "$z$", size=9)
    Mp = Q(*(u * R + [0, 0, zM]))
    # Koordinatenlinien
    f.line(Q(0, 0, zM), Q(*(u * 2.7 + [0, 0, zM])), c=V, lw=1.8, z=5)
    circ = [Q(R * np.cos(rad(t)), R * np.sin(rad(t)), zM) for t in np.linspace(-60, 130, 100)]
    f.path(circ, c=M, lw=1.8, z=5)
    f.line(Q(*(u * R + [0, 0, 0.3])), Q(*(u * R + [0, 0, Hh - 0.2])), c=F, lw=1.8, z=5)
    f.dot(Mp, 0.08); f.text(Mp, "$M$", dx=-0.28, dy=0.25)
    f.text(Q(*(u * 2.7 + [0, 0, zM])), r"$\rho$-Linie", c=V, dx=-0.15, dy=-0.3, size=8.3)
    f.text(Q(R * np.cos(rad(-60)), R * np.sin(rad(-60)), zM), r"$\varphi$-Linie", c=M, dx=-0.2, dy=-0.35, size=8.3)
    f.text(Q(*(u * R + [0, 0, Hh - 0.2])), "$z$-Linie", c=F, dx=-0.55, dy=0.15, size=8.3)
    f.cap((3.6, 0.0), "Zylinder $\\rho$ = konst., Halbebene $\\varphi$ = konst. (blau),", size=8.0)
    f.cap((3.6, -0.4), "Ebene $z$ = konst. (braun) schneiden sich in $M$", size=8.0)
    # ---------- sphärisch ----------
    o = P(11.9, 2.9); Q = lambda *v: oq(o, *v)
    r, thM, psM = 2.2, 52, -15
    f.circle(o, r, fc="#eeeeee", ec=GREY, lw=0.7, z=0)
    curve3(f, o, [(r * np.cos(rad(t)), r * np.sin(rad(t)), 0) for t in range(0, 361, 3)], col=GREY, lw=0.7)
    f.line(Q(0, 0, -r - 0.3), Q(0, 0, r + 0.6), c=INK, lw=0.7, dash=(6, 3, 1, 3), z=3); f.text(Q(0, 0, r + 0.75), "$z$", size=9)
    zc, rc = r * np.cos(rad(thM)), r * np.sin(rad(thM))
    cone = [Q(0, 0, 0)] + [Q(rc * np.cos(rad(t)), rc * np.sin(rad(t)), zc) for t in np.linspace(-80, 110, 60)]
    f.poly(cone, fc="#f3dfcf", ec="#c49a7a", lw=0.5, z=1, alpha=0.6)
    curve3(f, o, [(rc * np.cos(rad(t)), rc * np.sin(rad(t)), zc) for t in range(-180, 181, 3)], col=M, lw=1.8, z=5)
    curve3(f, o, [sph(th, psM, r) for th in range(0, 181, 3)], col=F, lw=1.8, z=5)
    Mv = sph(thM, psM, r)
    f.line(Q(0, 0, 0), Q(*(Mv * 1.45)), c=V, lw=1.8, z=5)
    Mp = Q(*Mv); f.dot(Mp, 0.08, z=7); f.text(Mp, "$M$", dx=0.32, dy=0.25)
    f.dot(o, 0.05); f.text(o, "$O$", dx=0.28, dy=-0.2, size=8.5)
    f.text(Q(*(Mv * 1.45)), "$r$-Linie", c=V, dx=-0.5, dy=0.2, size=8.3)
    f.text(Q(*sph(thM, 100, r)), r"$\psi$-Linie", c=M, dx=0.55, dy=0.3, size=8.3)
    f.text(Q(*sph(140, psM, r)), r"$\theta$-Linie (Meridian)", c=F, dx=-1.4, dy=-0.2, size=8.3)
    f.cap((11.9, 0.0), "Kugel $r$ = konst., Kegel $\\theta$ = konst. (braun)", size=8.0)
    f.cap((11.9, -0.4), "und Halbebene $\\psi$ = konst. schneiden sich in $M$", size=8.0)
    f.save("k01_flaechen")

# ==================== Kapitel 2 ====================
def aendern():
    f = Fig(15.8, 4.4)
    def panel(o, r1, r2, title, arc=False):
        o = np.array(o, float)
        f.dot(o, 0.06); f.text(o, "$O$", dx=-0.25, dy=-0.2, size=8.5)
        f.arrow(o, o + r1, c=INK, lw=1.3); f.arrow(o, o + r2, c=GREY, lw=1.3)
        f.arrow(o + r1, o + r2, c=F, lw=1.4)
        f.text(o + r1 * 0.55, r"$\mathbfit{r}(t)$", dx=0.32 * nrm(r1)[0] + 0.0, dy=-0.3, size=8.5)
        f.text(o + r2, r"$\mathbfit{r}(t+\Delta t)$", c=GREY, dx=0.0, dy=0.3, size=8.5)
        f.text((o + r1 + o + r2) / 2, r"$\Delta\mathbfit{r}$", c=F, dx=0.4, dy=-0.05, size=8.5)
        if arc:
            L = np.linalg.norm(r1); a1 = np.degrees(np.arctan2(r1[1], r1[0])); a2 = np.degrees(np.arctan2(r2[1], r2[0]))
            f.arc(o, L, a1 - 25, a2 + 25, col=GREY, lw=0.6, dash=(3, 2))
        f.cap((o[0] + 1.3, 0.25), title, size=8.5)
    panel((0.8, 1.2), P(2.2, 0.9), P(3.2, 1.31), "länger: $\\Delta\\mathbf{r}\\parallel\\mathbf{r}$")
    panel((6.0, 1.2), P(2.4, 0.7), rot(P(2.4, 0.7), 28), "gedreht: $\\Delta\\mathbf{r}\\perp\\mathbf{r}$ (kleines $\\Delta t$)", arc=True)
    panel((11.2, 1.2), P(2.2, 0.6), rot(P(2.2, 0.6), 30) * 1.3, "beides")
    f.save("k02_aendern")

def kreisverkehr():
    f = Fig(15.8, 5.0)
    c = P(3.4, 2.5); R = 1.75
    f.circle(c, R + 0.45, fc=LIGHT, ec=INK, lw=0.8); f.circle(c, R - 0.45, fc="white", ec=INK, lw=0.8)
    f.arc(c, R, 0, 360, col=GREY, lw=0.5, dash=(4, 3))
    angs = [-90, 0, 90, 180]
    vs = []
    for a in angs:
        p = pol(c, R, a); t = P(-np.sin(rad(a)), np.cos(rad(a)))
        f.box(p, 0.5, 0.28, ang=a + 90, fc="#d6d6d6", lw=0.8, z=3)
        f.arrow(p, p + t * 1.2, c=V, lw=1.6, z=5); vs.append(t * 1.2)
    f.text(c, "50 km/h\nüberall", size=8.5, c=GREY)
    f.text((7.3, 2.5), r"$\Rightarrow$", size=15)
    o = P(9.6, 2.5)
    for v, a in zip(vs, angs):
        f.arrow(o, o + v, c=V, lw=1.6)
    f.circle(o, 1.2, fc="none", ec=GREY, lw=0.5, dash=(3, 3)); f.dot(o, 0.06)
    f.cap((9.6, 0.5), "dieselben Pfeile vom selben Punkt aus", size=8.3)
    f.cap((13.6, 3.6), "gleich lang:", size=8.5); f.cap((13.6, 3.2), "Schnelligkeit konstant", size=8.5)
    f.cap((13.6, 2.2), "verschiedene Richtungen:", size=8.5, c=V); f.cap((13.6, 1.8), "Geschwindigkeit ändert sich", size=8.5, c=V)
    f.save("k02_kreisverkehr")

def sphaer():
    f = Fig(15.8, 6.0)
    o = P(4.4, 2.9); Q = lambda *v: oq(o, *v)
    r, th, ps = 2.4, 55, -22
    f.circle(o, r, fc="#f0f0f0", ec=GREY, lw=0.7, z=0)
    curve3(f, o, [(r * np.cos(rad(t)), r * np.sin(rad(t)), 0) for t in range(0, 361, 3)], col=GREY, lw=0.7)
    f.line(Q(0, 0, -r - 0.3), Q(0, 0, r + 0.6), c=INK, lw=0.7, dash=(6, 3, 1, 3), z=3); f.text(Q(0, 0, r + 0.75), "$z$", size=9)
    zc, rc = r * np.cos(rad(th)), r * np.sin(rad(th))
    curve3(f, o, [(rc * np.cos(rad(t)), rc * np.sin(rad(t)), zc) for t in range(-180, 181, 3)], col=GREY, lw=1.1)
    curve3(f, o, [sph(t, ps, r) for t in range(0, 181, 3)], col=GREY, lw=1.1)
    er = sph(th, ps); et = np.array([np.cos(rad(th)) * np.cos(rad(ps)), np.cos(rad(th)) * np.sin(rad(ps)), -np.sin(rad(th))])
    ep = np.array([-np.sin(rad(ps)), np.cos(rad(ps)), 0])
    M3 = er * r; Mp = Q(*M3); O = Q(0, 0, 0)
    f.line(O, Mp, c=INK, lw=0.8, z=3); f.text((O + Mp) / 2, "$r$", dx=0.05, dy=-0.3, size=9)
    C = Q(0, 0, zc); f.line(C, Mp, c=F, lw=1.0, dash=(3, 2), z=3); f.dot(C, 0.05)
    f.text((C + Mp) / 2, r"$r\sin\theta$", c=F, dx=0.1, dy=0.3, size=8.5)
    a_m = np.degrees(np.arctan2(*(Mp - O)[::-1]))
    f.angle(O, 0.65, 90, a_m, label=r"$\theta$", lr=0.95, size=8.5)
    for e, lab, dx, dy in ((er, r"$\mathbfit{e}_r$", -0.3, 0.2), (et, r"$\mathbfit{e}_\theta$", -0.35, -0.1), (ep, r"$\mathbfit{e}_\psi$", 0.38, 0.05)):
        q = Q(*(M3 + e * 1.3)); f.arrow(Mp, q, c=V, lw=1.6, z=6); f.text(q, lab, c=V, dx=dx, dy=dy, size=9.5)
    f.dot(Mp, 0.08, z=7); f.text(Mp, "$M$", dx=0.2, dy=-0.4)
    f.dot(O, 0.05); f.text(O, "$O$", dx=0.28, dy=-0.2, size=8.5)
    x0 = 11.6
    f.cap((x0, 5.0), "$\\mathbf{e}_r$: weg vom Ursprung", size=8.6)
    f.cap((x0, 4.55), "$\\mathbf{e}_\\theta$: längs des Meridians nach «Süden»", size=8.6)
    f.cap((x0, 4.1), "$\\mathbf{e}_\\psi$: längs des Breitenkreises nach «Osten»", size=8.6)
    f.cap((x0, 3.0), "Der Breitenkreis durch $M$ hat nur den", size=8.6)
    f.cap((x0, 2.55), "Radius $r\\sin\\theta$ (rot gestrichelt).", size=8.6)
    f.cap((x0, 2.1), "Dreht sich $\\psi$, legt $M$ deshalb den Weg", size=8.6)
    f.cap((x0, 1.5), "$r\\sin\\theta\\,\\dot\\psi$ pro Zeit zurück.", size=9.5)
    f.save("k02_sphaer")

def achspunkt():
    f = Fig(15.8, 5.6)
    o = P(4.0, 0.7); Q = lambda *v: f.proj(o, *v)
    z0, R, am = 2.4, 2.1, 72
    f.line(Q(0, 0, -0.3), Q(0, 0, 5.0), c=GREY, lw=0.8, dash=(7, 3, 1.5, 3))
    f.ell(o, (0, 0, z0), R, 0, 360, col=GREY, lw=0.7)
    M3 = np.array([R * np.cos(rad(am)), R * np.sin(rad(am)), z0]); Mp = Q(*M3)
    O1, O2, C = Q(0, 0, 0), Q(0, 0, 4.2), Q(0, 0, z0)
    f.arrow(O1, Mp, c=INK, lw=1.2); f.arrow(O2, Mp, c=INK, lw=1.2); f.arrow(C, Mp, c=F, lw=1.0, dash=(4, 2))
    f.text((O1 + Mp) / 2, r"$\mathbfit{r}$", dx=0.3, dy=-0.2); f.text((O2 + Mp) / 2, r"$\mathbfit{r}'$", dx=0.3, dy=0.15)
    f.text((C + Mp) / 2, "$R$", c=F, dx=0.0, dy=0.25, size=9)
    t = np.array([-np.sin(rad(am)), np.cos(rad(am)), 0]); vq = Q(*(M3 + t * 1.6))
    f.arrow(Mp, vq, c=V, lw=1.8); f.text(vq, r"$\mathbfit{v}$", c=V, dx=0.3, dy=0.1)
    f.arrow(Q(0, 0, 4.4), Q(0, 0, 5.3), c=M, lw=1.8); f.text(Q(0, 0, 4.9), r"$\boldsymbol{\omega}$", c=M, dx=-0.35, size=10)
    for p, lab in ((O1, "$O$"), (O2, "$O'$"), (C, "")):
        f.dot(p, 0.07)
        if lab: f.text(p, lab, dx=-0.32, dy=0.0)
    f.dot(Mp); f.text(Mp, "$M$", dx=0.1, dy=-0.38)
    x0 = 11.3
    f.text((x0, 4.6), r"$\boldsymbol{\omega}\times\mathbfit{r} = \boldsymbol{\omega}\times\mathbfit{r}' = \mathbfit{v}$", size=11)
    f.cap((x0, 3.6), "$\\mathbf{r}$ und $\\mathbf{r}'$ unterscheiden sich nur um einen", size=8.7)
    f.cap((x0, 3.15), "Anteil längs der Achse. Den «sieht» das", size=8.7)
    f.cap((x0, 2.7), "Kreuzprodukt mit $\\boldsymbol{\\omega}$ nicht.", size=8.7)
    f.cap((x0, 1.8), "Es zählt nur der Abstand $R$ von der Achse:", size=8.7)
    f.cap((x0, 1.3), "$|\\mathbf{v}| = \\omega R$", size=9.5)
    f.save("k02_achspunkt")

starr(); bezug(); atan(); flaechen(); aendern(); kreisverkehr(); sphaer(); achspunkt()
