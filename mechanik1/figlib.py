"""Zeichenbibliothek für das Mechanik-Skript. Einheit der Koordinaten: cm (= Maß auf dem Papier)."""
import os
import numpy as np
import matplotlib
matplotlib.use("svg")
import matplotlib.pyplot as plt
from matplotlib import font_manager as fm
from matplotlib import patheffects as pe
from matplotlib.patches import Polygon, Circle, FancyArrowPatch, ArrowStyle, Rectangle

for f in ("cmunrm", "cmunti", "cmunbx", "cmunbi"):
    fm.fontManager.addfont(f"/usr/share/fonts/truetype/cmu/{f}.ttf")

plt.rcParams.update({
    "svg.fonttype": "path", "font.family": "CMU Serif", "font.size": 8,
    "mathtext.fontset": "cm", "axes.unicode_minus": False,
})

INK = "#1b1b1b"; GREY = "#8d8d8d"; LIGHT = "#efefef"; MID = "#d9d9d9"
V = "#1f5fa8"      # Geschwindigkeiten
F = "#b3382c"      # Kräfte
M = "#2a7f5a"      # Drehung, Momente
PT = 28.3465       # Punkte pro cm
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "figs")
PNG = "/tmp/claude-0/-home-user-hs/86681ad6-701a-5310-b84c-b1468856c4a6/scratchpad/figpng"
os.makedirs(OUT, exist_ok=True); os.makedirs(PNG, exist_ok=True)

def P(*a): return np.array(a, dtype=float)
def rad(d): return np.deg2rad(d)
def pol(c, r, deg): return np.array(c, float) + r * np.array([np.cos(rad(deg)), np.sin(rad(deg))])
def unit(v): v = np.array(v, float); return v / np.linalg.norm(v)
def nrm(v): v = unit(v); return np.array([-v[1], v[0]])

class Fig:
    def __init__(s, w, h):
        s.w, s.h = w, h
        s.fig = plt.figure(figsize=(w / 2.54, h / 2.54))
        s.ax = s.fig.add_axes([0, 0, 1, 1]); s.ax.set_xlim(0, w); s.ax.set_ylim(0, h)
        s.ax.set_aspect("equal"); s.ax.axis("off")

    # ---------- Grundformen ----------
    def line(s, p, q, c=INK, lw=0.9, dash=None, z=2, cap="butt"):
        (x0, y0), (x1, y1) = p, q
        ln, = s.ax.plot([x0, x1], [y0, y1], color=c, lw=lw, solid_capstyle=cap, zorder=z)
        if dash: ln.set_dashes(dash)
        return ln
    def path(s, pts, c=INK, lw=0.9, dash=None, z=2, closed=False):
        pts = np.array(pts, float)
        if closed: pts = np.vstack([pts, pts[0]])
        ln, = s.ax.plot(pts[:, 0], pts[:, 1], color=c, lw=lw, zorder=z, solid_joinstyle="round")
        if dash: ln.set_dashes(dash)
    def guide(s, p, q, c=GREY, lw=0.6): s.line(p, q, c=c, lw=lw, dash=(4, 3), z=1)
    def poly(s, pts, fc=LIGHT, ec=INK, lw=0.9, z=1, alpha=1, dash=None):
        p = Polygon(np.array(pts, float), closed=True, fc=fc, ec=ec, lw=lw, zorder=z, joinstyle="round", alpha=alpha)
        if dash: p.set_linestyle((0, dash))
        s.ax.add_patch(p)
    def circle(s, c, r, fc=LIGHT, ec=INK, lw=0.9, z=1, dash=None):
        p = Circle(c, r, fc=fc, ec=ec, lw=lw, zorder=z)
        if dash: p.set_linestyle((0, dash))
        s.ax.add_patch(p)
    def potato(s, c, w, h, ang=0, seed=1, k=1.0, **kw):
        """Beliebiger starrer Körper: glatte, unregelmäßig gerundete «Kartoffel»."""
        rs = np.random.RandomState(seed); t = np.linspace(0, 2 * np.pi, 260, endpoint=False)
        r = 1 + k * (0.075 * rs.uniform(.7, 1.3) * np.cos(2 * t + rs.uniform(0, 6.3)) + 0.055 * rs.uniform(.7, 1.3) * np.cos(3 * t + rs.uniform(0, 6.3))
                     + 0.03 * np.cos(4 * t + rs.uniform(0, 6.3)) + 0.02 * np.cos(5 * t + rs.uniform(0, 6.3)))
        x, y = 0.5 * w * r * np.cos(t), 0.5 * h * r * np.sin(t)
        a = rad(ang); X = c[0] + x * np.cos(a) - y * np.sin(a); Y = c[1] + x * np.sin(a) + y * np.cos(a)
        s.poly(np.column_stack([X, Y]), **kw)
    def rect(s, p, q, **k):
        (x0, y0), (x1, y1) = p, q
        s.poly([(x0, y0), (x1, y0), (x1, y1), (x0, y1)], **k)
    def box(s, c, w, h, ang=0, **k):
        c = np.array(c, float); R = np.array([[np.cos(rad(ang)), -np.sin(rad(ang))], [np.sin(rad(ang)), np.cos(rad(ang))]])
        pts = [c + R @ np.array(d) for d in [(-w/2, -h/2), (w/2, -h/2), (w/2, h/2), (-w/2, h/2)]]
        s.poly(pts, **k); return pts
    def dot(s, p, r=0.07, c=INK, z=6): s.ax.add_patch(Circle(p, r, fc=c, ec="none", zorder=z))
    def hinge(s, p, r=0.1): s.ax.add_patch(Circle(p, r, fc="white", ec=INK, lw=0.9, zorder=7))

    # ---------- Text ----------
    def text(s, p, t, c=INK, size=9, ha="center", va="center", dx=0, dy=0, z=8, bg=False, weight="normal"):
        kw = dict(bbox=dict(fc="white", ec="none", pad=0.6)) if bg else {}
        tx = s.ax.text(p[0] + dx, p[1] + dy, t, color=c, fontsize=size, ha=ha, va=va, zorder=z, fontweight=weight, **kw)
        tx.set_path_effects([pe.withStroke(linewidth=2.6, foreground="white")])
    def cap(s, p, t, c=INK, size=7.8, **k): s.text(p, t, c=c, size=size, **k)

    # ---------- Pfeile ----------
    def head(s, q, u, c=INK, hl=0.24, z=5):
        """Gefüllte Pfeilspitze (LaTeX-artig, leicht eingezogen) mit Spitze in q, Richtung u."""
        q = np.array(q, float); u = unit(u); n = nrm(u); hw = 0.30 * hl
        pts = [q, q - hl * u + hw * n, q - 0.82 * hl * u, q - hl * u - hw * n]
        s.ax.add_patch(Polygon(pts, closed=True, fc=c, ec=c, lw=0.3, joinstyle="miter", zorder=z + 0.1))
    def arrow(s, p, q, c=INK, lw=1.3, label=None, off=(0.0, 0.0), ha="center", va="center", size=9.5,
              dash=None, head=1.0, z=5, both=False, hl=None):
        p, q = np.array(p, float), np.array(q, float)
        L = np.linalg.norm(q - p)
        if L < 1e-9: return
        u = (q - p) / L
        if hl is None: hl = (0.17 + 0.055 * lw) * (0.8 if head < 0.9 else 1.0)
        hl = min(hl, max(0.13, (0.45 if both else 0.8) * L))
        a = p + 0.8 * hl * u if both else p
        b = q - 0.8 * hl * u
        if np.dot(b - a, u) > 0:
            ln, = s.ax.plot([a[0], b[0]], [a[1], b[1]], color=c, lw=lw, solid_capstyle="butt", zorder=z)
            if dash: ln.set_dashes(dash)
        s.head(q, u, c=c, hl=hl, z=z)
        if both: s.head(p, -u, c=c, hl=hl, z=z)
        if label is not None:
            m = (p + q) / 2
            s.text(m + np.array(off), label, c=c, size=size, ha=ha, va=va)
    def vec(s, p, q, c=F, label=None, off=(0.15, 0.15), **k):
        """Pfeil mit Beschriftung nahe der Spitze (off in cm relativ zur Spitze)."""
        s.arrow(p, q, c=c, **k)
        if label is not None: s.text(np.array(q) + np.array(off), label, c=c, size=k.get("size", 9.5))
    def tip(s, p, q, label, c=INK, dist=0.3, side=0.0, size=9.5):
        """Beschriftung hinter der Pfeilspitze q (Pfeil p→q), seitlich um 'side' versetzt."""
        u = unit(np.array(q) - np.array(p)); s.text(np.array(q) + u * dist + nrm(u) * side, label, c=c, size=size)
    def arc(s, c, r, a0, a1, col=INK, lw=0.9, arrow=False, n=60, z=4, label=None, lr=None, size=9, dash=None):
        c = np.array(c, float)
        t = np.linspace(a0, a1, n)
        pts = np.array([pol(c, r, a) for a in t])
        if arrow:
            hl = 0.17 + 0.055 * lw
            da = np.rad2deg(0.8 * hl / r) * (1 if a1 > a0 else -1)
            if abs(da) > 0.7 * abs(a1 - a0): da = 0.7 * (a1 - a0); hl = abs(rad(da)) * r / 0.8
            tb = np.linspace(a0, a1 - da, n)
            s.path(np.array([pol(c, r, a) for a in tb]), c=col, lw=lw, z=z, dash=dash)
            s.ax.lines[-1].set_solid_capstyle("butt")
            e = pol(c, r, a1); s.head(e, e - pol(c, r, a1 - 1.25 * da), c=col, hl=hl, z=z)
        else:
            s.path(pts, c=col, lw=lw, z=z, dash=dash)
        if label is not None:
            am = (a0 + a1) / 2; rr = lr if lr else r + 0.28
            s.text(pol(c, rr, am), label, c=col, size=size)
    def angle(s, c, r, a0, a1, label=None, col=INK, **k): s.arc(c, r, a0, a1, col=col, lw=0.7, label=label, **k)
    def moment(s, c, r, a0=210, a1=-30, col=M, label=None, lr=None):
        s.arc(c, r, a0, a1, col=col, lw=1.3, arrow=True, label=label, lr=lr)


    def mvec(s, p, q, c=M, lw=1.5, dash=None, z=5):
        """Momentvektor: Pfeil mit Doppelspitze."""
        p, q = np.array(p, float), np.array(q, float); u = unit(q - p); hl = 0.17 + 0.055 * lw
        s.arrow(p, q, c=c, lw=lw, dash=dash, z=z)
        s.head(q - u * hl * 0.75, u, c=c, hl=hl, z=z)
    def ell(s, o, c3, r, a0, a1, plane="xy", col=INK, lw=0.9, dash=None, arrow=False, z=4, n=80):
        """Kreisbogen im Raum (schiefe Projektion), Mittelpunkt c3, Radius r, Winkel in Grad."""
        t = np.linspace(rad(a0), rad(a1), n); c3 = np.array(c3, float)
        if plane == "xy": pts3 = [c3 + r * np.array([np.cos(a), np.sin(a), 0]) for a in t]
        elif plane == "yz": pts3 = [c3 + r * np.array([0, np.cos(a), np.sin(a)]) for a in t]
        else: pts3 = [c3 + r * np.array([np.cos(a), 0, np.sin(a)]) for a in t]
        pts = np.array([s.proj(o, *q) for q in pts3])
        if arrow:
            s.path(pts[:-4], c=col, lw=lw, dash=dash, z=z); s.head(pts[-1], pts[-1] - pts[-5], c=col, hl=0.17 + 0.055 * lw, z=z)
        else: s.path(pts, c=col, lw=lw, dash=dash, z=z)
        return pts

    # ---------- Konstruktionselemente ----------
    def hatch(s, p, q, side=-1, step=0.2, ln=0.22, c=GREY, lw=0.6, edge=True):
        """Schraffur entlang p→q; side=-1: rechts von der Laufrichtung."""
        p, q = np.array(p, float), np.array(q, float)
        u = unit(q - p); n = -nrm(u) * (1 if side < 0 else -1)
        L = np.linalg.norm(q - p)
        if edge: s.line(p, q, lw=1.1, c=INK)
        for t in np.arange(step / 2, L, step):
            a = p + u * t
            s.line(a, a + n * ln * 0.9 - u * ln * 0.9, c=c, lw=lw)
    def ground(s, x0, x1, y, **k): s.hatch((x0, y), (x1, y), **k)
    def wall(s, x, y0, y1, side=-1, **k):
        s.hatch((x, y1), (x, y0), side=side, **k) if side < 0 else s.hatch((x, y0), (x, y1), side=-1, **k)
    def pin(s, p, size=0.38, base=True, gw=1.0):
        p = np.array(p, float)
        a, b = p + P(-size * 0.62, -size), p + P(size * 0.62, -size)
        s.poly([p, a, b], fc="white", lw=1.0, z=3)
        if base: s.ground(p[0] - gw / 2, p[0] + gw / 2, p[1] - size)
        s.hinge(p, 0.07)
    def roller(s, p, size=0.38, base=True, gw=1.0):
        p = np.array(p, float)
        a, b = p + P(-size * 0.62, -size * 0.8), p + P(size * 0.62, -size * 0.8)
        s.poly([p, a, b], fc="white", lw=1.0, z=3)
        r = size * 0.14
        for dx in (-size * 0.32, size * 0.32): s.circle(p + P(dx, -size * 0.8 - r), r, fc="white", lw=0.8, z=3)
        if base: s.ground(p[0] - gw / 2, p[0] + gw / 2, p[1] - size * 0.8 - 2 * r)
        s.hinge(p, 0.07)
    def clamp(s, p, h=1.1, side=-1):
        p = np.array(p, float)
        s.wall(p[0], p[1] - h / 2, p[1] + h / 2, side=side)
    def beam(s, p, q, lw=3.4, c=INK): s.line(p, q, c=c, lw=lw, cap="butt", z=3)
    def spring(s, p, q, n=7, amp=0.16, lead=0.25):
        p, q = np.array(p, float), np.array(q, float); u = unit(q - p); nn = nrm(u); L = np.linalg.norm(q - p)
        pts = [p, p + u * lead]
        for i in range(n):
            t = lead + (L - 2 * lead) * (i + 0.5) / n
            pts.append(p + u * t + nn * amp * (1 if i % 2 == 0 else -1))
        pts += [q - u * lead, q]
        s.path(pts, lw=1.0)
    def dim(s, p, q, label, off=-0.5, size=8.5, ext=0.12):
        p, q = np.array(p, float), np.array(q, float); u = unit(q - p); n = nrm(u)
        a, b = p + n * off, q + n * off
        s.line(p + n * (0.08 * np.sign(off)), a + n * ext * np.sign(off), c=GREY, lw=0.5)
        s.line(q + n * (0.08 * np.sign(off)), b + n * ext * np.sign(off), c=GREY, lw=0.5)
        s.arrow(a, b, c=GREY, lw=0.6, both=True, head=0.5)
        s.text((a + b) / 2 + n * 0.0, label, c=INK, size=size, bg=True)
    def dload(s, x0, x1, y, h0, h1=None, n=8, c=F, lw=0.8):
        h1 = h0 if h1 is None else h1
        xs = np.linspace(x0, x1, n + 1); hs = np.linspace(h0, h1, n + 1)
        s.path([(x, y + h) for x, h in zip(xs, hs)], c=c, lw=lw)
        for x, h in zip(xs, hs):
            if h > 0.22: s.arrow((x, y + h), (x, y), c=c, lw=lw, head=0.55)
    def axes2(s, o, lx, ly, nx="x", ny="y", c=INK, neg=0.2):
        o = np.array(o, float)
        s.arrow(o - P(neg, 0), o + P(lx, 0), c=c, lw=0.7, head=0.6); s.arrow(o - P(0, neg), o + P(0, ly), c=c, lw=0.7, head=0.6)
        s.text(o + P(lx + 0.22, 0), f"${nx}$", size=9); s.text(o + P(0, ly + 0.25), f"${ny}$", size=9)
    def proj(s, o, x, y, z):
        """schiefe Parallelprojektion: x nach vorn-links, y nach rechts, z nach oben."""
        return P(o[0] + y - 0.42 * x, o[1] + z - 0.30 * x)
    def axes3(s, o, l=2.4, names=("x", "y", "z"), c=INK):
        for i, (v, nm) in enumerate(zip([(l, 0, 0), (0, l, 0), (0, 0, l)], names)):
            q = s.proj(o, *v); s.arrow(o, q, c=c, lw=0.7, head=0.6)
            d = unit(q - np.array(o)); s.text(q + d * 0.28, f"${nm}$", size=9)

    def fit(s, pad=0.12):
        """Zeichenfläche so erweitern, dass nichts abgeschnitten wird (Maßstab bleibt 1 Einheit = 1 cm)."""
        for a in s.ax.get_children():
            try: a.set_clip_on(False)
            except Exception: pass
        from matplotlib.backends.backend_agg import FigureCanvasAgg
        r = FigureCanvasAgg(s.fig).get_renderer()
        bb = s.fig.get_tightbbox(r)
        x0, y0, x1, y1 = bb.x0 * 2.54, bb.y0 * 2.54, bb.x1 * 2.54, bb.y1 * 2.54
        e = 0.02
        X0 = 0 if x0 >= -e else x0 - pad; X1 = s.w if x1 <= s.w + e else x1 + pad
        Y0 = 0 if y0 >= -e else y0 - pad; Y1 = s.h if y1 <= s.h + e else y1 + pad
        if (X0, Y0, X1, Y1) != (0, 0, s.w, s.h):
            s.fig.set_size_inches((X1 - X0) / 2.54, (Y1 - Y0) / 2.54)
            s.ax.set_xlim(X0, X1); s.ax.set_ylim(Y0, Y1)
        return X1 - X0, Y1 - Y0
    def save(s, name):
        W, H = s.fit()
        if W > s.w + 0.01 or H > s.h + 0.01: print(f"  fit {name}: {s.w:.1f}x{s.h:.1f} -> {W:.2f}x{H:.2f}")
        fn = os.path.join(OUT, name + ".svg")
        s.fig.savefig(fn, format="svg", transparent=True)
        import re
        t = re.sub(r"(-?\d+\.\d{3,})", lambda m: f"{float(m.group(1)):.2f}".rstrip("0").rstrip("."), open(fn).read())
        open(fn, "w").write(re.sub(r"\n\s*(L|C|M|Q|z)", r" \1", t))
        s.fig.savefig(os.path.join(PNG, name + ".png"), dpi=220, facecolor="white")
        plt.close(s.fig)
