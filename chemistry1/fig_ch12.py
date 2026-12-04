"""Figures for chapter 12: chemical equilibrium."""
from plot import *
from matplotlib.patches import Circle, Rectangle, FancyBboxPatch


def prof(pts, n=400):
    xs, ys = [], []
    for (x0, e0), (x1, e1) in zip(pts[:-1], pts[1:]):
        t = np.linspace(0, 1, n); s = t ** 3 * (10 - 15 * t + 6 * t ** 2)
        xs.append(x0 + (x1 - x0) * t); ys.append(e0 + (e1 - e0) * s)
    return np.concatenate(xs), np.concatenate(ys)


def guide(p, y, a, b):
    p.seg((a, y), (b, y), c=GREY, lw=0.6, dash=(3, 2), z=2)


# ---------- simulation of H2 + I2 <=> 2 HI (kf = 1, kr = 1/50.5) ----------
def sim(h, i, hi, kf=4.0, kr=4.0 / 50.5, T=4.0, n=40000):
    dt = T / n; out = []
    for k in range(n + 1):
        out.append((k * dt, h, i, hi, kf * h * i, kr * hi * hi))
        r = kf * h * i - kr * hi * hi
        h -= r * dt; i -= r * dt; hi += 2 * r * dt
    return np.array(out)

A = sim(1.0, 1.0, 0.0); Bsim = sim(0.0, 0.0, 2.0)
def t_eq(S):
    k = np.nonzero(np.abs(S[:, 3] - S[-1, 3]) > 0.01 * S[-1, 3])[0][-1]
    return S[k, 0]
for name, S, title in [("c12_approach_a", A, "start: $\\mathrm{H_2}+\\mathrm{I_2}$ only"),
                       ("c12_approach_b", Bsim, "start: HI only")]:
    p = Plot(7.2, 4.8, (0, 4.1), (0, 2.25), xt=[], yt=[0.5, 1.0, 1.5, 2.0], xl="$t$", yl="c (M)")
    p.curve(S[:, 0], S[:, 3], c=G); p.curve(S[:, 0], S[:, 1], c=R)
    teq = t_eq(S)
    p.vline(teq, c=GREY, a=0, b=2.05)
    p.text(3.95, S[-1, 3] - 0.06, "[HI]", c=G, ha="right", va="top"); p.text(3.95, S[-1, 1] + 0.06, "$[\\mathrm{H_2}]=[\\mathrm{I_2}]$", c=R, ha="right")
    p.text(teq + 0.07, 2.1, "equilibrium:\nconstant from here on", size=7, va="top")
    p.text(0.15, 2.22, title, size=8, va="top")
    p.save(name)

# A <=> B with kf = 2, kr = 1 (K = 2), start [A] = 1
tt = np.linspace(0, 4.0, 600); a_ = 1 / 3 + 2 / 3 * np.exp(-3 * tt)
p = Plot(7.6, 4.8, (0, 4.1), (0, 2.2), xt=[], yt=[], xl="$t$", yl="rate", grid=False)
p.curve(tt, 2 * a_, c=B); p.curve(tt, 1 - a_, c=P)
p.vline(1.55, c=GREY, a=0, b=2.0)
p.text(0.3, 1.75, "forward: $k_f[\\mathrm{A}]$", c=B, size=8)
p.text(0.3, 0.12, "reverse: $k_r[\\mathrm{B}]$", c=P, size=8)
p.text(1.62, 1.2, "equal rates: both reactions\ncontinue, net change zero", size=7.5)
p.text(4.0, 2.15, "A $\\rightleftharpoons$ B,  $K=k_f/k_r=2$", size=7.5, ha="right", va="top")
p.save("c12_rates")

# ---------- Q versus K ----------
s = Sketch(13.0, 2.6)
s.seg((0.6, 1.3), (12.4, 1.3), lw=0.8); s._head((12.4, 1.3), (1, 0))
s.text(12.4, 1.05, "$Q$", ha="right", va="top", size=9)
s.seg((6.5, 1.05), (6.5, 1.55), lw=1.2); s.text(6.5, 1.65, "$K$", ha="center", size=10)
s.arrow((2.2, 0.55), (5.6, 0.55), c=B, lw=1.2)
s.text(3.9, 0.35, "$Q<K$: too few products,\nforward reaction wins (→)", ha="center", va="top", size=7.5, c=B)
s.arrow((10.8, 0.55), (7.4, 0.55), c=R, lw=1.2)
s.text(9.1, 0.35, "$Q>K$: too many products,\nreverse reaction wins (←)", ha="center", va="top", size=7.5, c=R)
s.text(6.5, 2.35, "$Q=K$: equilibrium, no net change", ha="center", va="top", size=7.5, c=G)
s.save("c12_QK")

# ---------- Le Chatelier, concentration: bars for A + B <=> C, K = 2 ----------
x = (7 - np.sqrt(33)) / 4
stages = [("equilibrium", (1, 1, 2), None),
          ("B added: $Q<K$", (1, 2, 2), (1, 1, 2)),
          ("new equilibrium", (1 - x, 2 - x, 2 + x), (1, 2, 2))]
for k, (lab, v, old) in enumerate(stages):
    p = Plot(4.6, 4.4, (0, 3.6), (0, 2.95), xt=[], yt=[], xl="", yl="c", grid=False)
    for j, (val, col, fl) in enumerate(zip(v, (B, R, G), (FILL_B, FILL_R, FILL_G))):
        xx = 0.5 + j * 1.05
        p.ax.add_patch(Rectangle((xx, 0), 0.6, val, fc=fl, ec=col, lw=1.0, zorder=3))
        if old is not None and abs(old[j] - val) > 1e-6:
            p.seg((xx - 0.05, old[j]), (xx + 0.65, old[j]), c=INK, lw=0.7, dash=(2, 1.5), z=5)
        p.text(xx + 0.3, -0.08, "ABC"[j], ha="center", va="top", size=8.5, c=col)
        p.text(xx + 0.3, val + 0.05, f"{val:.2f}", ha="center", size=6.8)
    p.text(1.8, 2.93, lab, ha="center", va="top", size=8)
    p.save(f"c12_bars{k}")

# ---------- Le Chatelier, H2 added to N2 + 3 H2 <=> 2 NH3 (partial pressures) ----------
K = 4 / 27
def sim2(pn, ph, pa, T, n=30000, kf=0.012):
    kr = kf / K; dt = T / n; out = []
    for k in range(n + 1):
        out.append((k * dt, pn, ph, pa))
        r = kf * pn * ph ** 3 - kr * pa ** 2
        pn -= r * dt; ph -= 3 * r * dt; pa += 2 * r * dt
    return np.array(out)
S = sim2(1.0, 5.0, 2.0, 3.0)
t0 = 1.0
p = Plot(9.6, 5.2, (0, 4.3), (0, 5.6), xt=[], yt=[], xl="$t$", yl="partial pressure", grid=False)
p.ax.add_patch(Rectangle((t0, 0), 1.6, 5.5, fc="#eef3f8", ec="none", zorder=0))
for col, i0, i1, lab in [(G, 3.0, 2, "$\\mathrm{H_2}$"), (R, 2.0, 3, "$\\mathrm{NH_3}$"), (B, 1.0, 1, "$\\mathrm{N_2}$")]:
    p.seg((0, i0), (t0, i0), c=col, lw=1.3)
    p.curve(t0 + S[:, 0], S[:, i1], c=col)
    p.text(0.08, i0 + 0.1, lab, c=col, size=8.5)
p.seg((t0, 3.0), (t0, 5.0), c=G, lw=1.3)
p.vline(t0, c=GREY, a=0, b=5.5); p.vline(t0 + 1.6, c=GREY, a=0, b=5.5)
p.text(t0 + 0.05, 5.4, "$\\mathrm{H_2}$ added", size=7.5, va="top")
p.text(t0 + 1.65, 5.4, "equilibrium restored", size=7.5, va="top")
p.text(0.1, 5.0, "equilibrium", size=7.5, va="top")
p.save("c12_h2added")

# ---------- pressure: 2 A <=> A2 in a box ----------
rng = np.random.default_rng(3)
s = Sketch(13.6, 4.0)
def box(x0, w, nA, nA2, seed):
    r = np.random.default_rng(seed)
    s.ax.add_patch(Rectangle((x0, 0.6), w, w, fc="white", ec=INK, lw=0.9, zorder=2))
    pts = []
    while len(pts) < nA + nA2:
        q = (x0 + 0.3 + r.random() * (w - 0.6), 0.9 + r.random() * (w - 0.6))
        if all((q[0] - a) ** 2 + (q[1] - b) ** 2 > 0.33 ** 2 for a, b in pts): pts.append(q)
    for k, (a, b) in enumerate(pts):
        if k < nA: s.ax.add_patch(Circle((a, b), 0.09, fc=R, ec=INK, lw=0.4, zorder=4))
        else:
            for d in (-0.08, 0.08): s.ax.add_patch(Circle((a + d, b), 0.09, fc=B, ec=INK, lw=0.4, zorder=4))
box(0.3, 3.0, 8, 4, 1)
s.arrow((3.6, 2.1), (4.4, 2.1), lw=0.9)
box(4.85, 2.12, 8, 4, 2)
s.arrow((7.25, 2.1), (8.05, 2.1), lw=0.9)
box(8.5, 2.12, 4, 6, 5)
s.text(1.8, 0.45, "equilibrium\n8 A + 4 $\\mathrm{A_2}$ = 12 particles", ha="center", va="top", size=7.2)
s.text(5.9, 0.45, "volume halved:\npressure doubles", ha="center", va="top", size=7.2)
s.text(9.56, 0.45, "new equilibrium\n4 A + 6 $\\mathrm{A_2}$ = 10 particles", ha="center", va="top", size=7.2)
s.text(0.3, 3.98, "$2\\,\\mathrm{A} \\rightleftharpoons \\mathrm{A_2}$", size=8.5, va="top")
s.save("c12_pressure")

# ---------- temperature: ln K versus T ----------
p = Plot(8.0, 4.8, (0, 10), (0, 10), xt=[], yt=[], xl="$T$", yl="$\\ln K$", grid=False)
p.f(lambda T: 9.0 - 24 / (T + 1.0), a=2.0, b=9.6, c=R)
p.f(lambda T: 1.0 + 24 / (T + 1.0), a=2.0, b=9.6, c=B)
p.text(9.6, 7.1, "endothermic ($\\Delta H^\\circ>0$):\n$K$ grows with $T$", c=R, ha="right", size=7.5)
p.text(9.6, 2.9, "exothermic ($\\Delta H^\\circ<0$):\n$K$ falls with $T$", c=B, ha="right", va="top", size=7.5)
p.save("c12_KT")

# ---------- free energy versus composition ----------
p = Plot(9.0, 5.2, (0, 1.0), (0, 10), xt=[], yt=[], xl="composition", yl="$G$", grid=False)
GR, GP, RT = 7.5, 6.0, 3.0
xi = np.linspace(1e-4, 1 - 1e-4, 800)
Gx = (1 - xi) * GR + xi * GP + RT * (xi * np.log(xi) + (1 - xi) * np.log(1 - xi))
p.curve(xi, Gx, c=R)
k = np.argmin(Gx); p.dot((xi[k], Gx[k]), c=INK)
p.vline(xi[k], c=GREY, a=0, b=Gx[k])
p.text(xi[k], 0.2, "equilibrium mixture\n$\\Delta G=0$, $Q=K$", ha="center", size=7.2)
p.text(0.02, GR + 0.2, "pure reactants", size=7.2); p.text(0.98, GP + 0.2, "pure products", ha="right", size=7.2)
p.dot((0, GR), c=R, r=2.2); p.dot((1, GP), c=R, r=2.2)
p.text(0.2, 2.2, "$Q<K$: forward\nspontaneous ($\\Delta G<0$)", size=7, c=B, ha="center")
p.text(0.9, 2.2, "$Q>K$: reverse\nspontaneous", size=7, c=B, ha="center")
p.arrow((0.2, 3.3), (0.27, Gx[np.searchsorted(xi, 0.27)] - 0.3), c=B, lw=0.8)
p.arrow((0.9, 3.3), (0.88, Gx[np.searchsorted(xi, 0.88)] - 0.3), c=B, lw=0.8)
p.text(0.5, 9.6, "slope of $G$ = $\\Delta G$; minimum: slope 0", size=7.2, ha="center", va="top")
p.save("c12_G")

# ---------- exercise 0: profile ----------
p = Plot(5.8, 4.4, (0, 10), (0, 10), xt=[], yt=[], xl="reaction progress", yl="$E_\\mathrm{pot}$", grid=False)
x_, y_ = prof([(0.2, 6.6), (1.6, 6.6), (3.6, 8.8), (6.6, 1.8), (9.8, 1.8)])
p.curve(x_, y_, c=G, lw=1.3)
p.text(0.3, 6.85, "reactants", size=7.2); p.text(9.7, 2.05, "products", ha="right", size=7.2)
p.save("c12_ex0")
