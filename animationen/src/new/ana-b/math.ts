/**
 * Rechenlogik der Figuren zu Analysis, Wochen 8 bis 14. Ohne React, jede angezeigte Zahl kommt von hier
 * und ist in math.test.ts numerisch geprüft.
 */
export type P2 = [number, number];
const TAU = 2 * Math.PI;

/** n + 1 gleich verteilte Werte von a bis b. */
export const lin = (a: number, b: number, n: number): number[] => Array.from({ length: n + 1 }, (_, i) => a + ((b - a) * i) / n);
export const smooth = (s: number) => { const c = Math.max(0, Math.min(1, s)); return c * c * (3 - 2 * c); };
/** Anteil von t im Fenster [a, b], auf [0, 1] begrenzt. */
export const seg = (t: number, a: number, b: number) => Math.max(0, Math.min(1, (t - a) / (b - a)));

/** Simpson-Regel (n gerade); dient den Tests und den Kontrollwerten. */
export function simpson(f: (x: number) => number, a: number, b: number, n = 2000): number {
  const h = (b - a) / n;
  let s = f(a) + f(b);
  for (let i = 1; i < n; i++) s += (i % 2 ? 4 : 2) * f(a + i * h);
  return (s * h) / 3;
}

/* ---------------------------------------------------------------- Zykloide (Radradius a = 1, Punktabstand b) */
export const cycCenter = (t: number): P2 => [t, 1];
export const cycPoint = (t: number, b = 1): P2 => [t - b * Math.sin(t), 1 - b * Math.cos(t)];
/** Geschwindigkeit der Drehung um den Mittelpunkt. */
export const cycSpin = (t: number, b = 1): P2 => [-b * Math.cos(t), b * Math.sin(t)];
/** Geschwindigkeit: Mittelpunkt (1, 0) plus Drehung. */
export const cycVel = (t: number, b = 1): P2 => { const s = cycSpin(t, b); return [1 + s[0], s[1]]; };

/* ---------------------------------------------------------------- Ellipse, Krümmungskreis, Evolute */
export const ELL = { a: 2, b: 1.25 };
export const ellPoint = (t: number, a = ELL.a, b = ELL.b): P2 => [a * Math.cos(t), b * Math.sin(t)];
export const ellCurvature = (t: number, a = ELL.a, b = ELL.b) =>
  (a * b) / (a * a * Math.sin(t) ** 2 + b * b * Math.cos(t) ** 2) ** 1.5;
/** Mittelpunkt des Krümmungskreises: r + (1/k)·n mit der Einheitsnormalen (-y', x')/|r'|. */
export function ellCenter(t: number, a = ELL.a, b = ELL.b): P2 {
  const p = ellPoint(t, a, b), dx = -a * Math.sin(t), dy = b * Math.cos(t), l = Math.hypot(dx, dy), k = ellCurvature(t, a, b);
  return [p[0] - dy / l / k, p[1] + dx / l / k];
}
export const ellEvolute = (t: number, a = ELL.a, b = ELL.b): P2 => [
  ((a * a - b * b) / a) * Math.cos(t) ** 3, (-(a * a - b * b) / b) * Math.sin(t) ** 3,
];

/* ---------------------------------------------------------------- Riemann-Summen */
export const rf = (x: number) => x ** 3 / 4 - (5 * x * x) / 4 + (3 * x) / 2 + 3 / 2;
export const R_INT = 22 / 3;
const R_CRIT = [(2.5 - Math.sqrt(1.75)) / 1.5, (2.5 + Math.sqrt(1.75)) / 1.5];
export interface Strip { x0: number; x1: number; min: number; max: number }
/** Streifen von [0, 4] mit Minimum und Maximum von f (Randwerte und kritische Stellen). */
export function strips(n: number): Strip[] {
  const xs = lin(0, 4, n);
  return xs.slice(0, -1).map((x0, i) => {
    const x1 = xs[i + 1];
    const vals = [x0, x1, ...R_CRIT.filter((c) => c > x0 && c < x1)].map(rf);
    return { x0, x1, min: Math.min(...vals), max: Math.max(...vals) };
  });
}
export const lowerSum = (n: number) => strips(n).reduce((s, q) => s + q.min * (q.x1 - q.x0), 0);
export const upperSum = (n: number) => strips(n).reduce((s, q) => s + q.max * (q.x1 - q.x0), 0);

/* ---------------------------------------------------------------- Hauptsatz */
export const hf = (t: number) => 1.5 * Math.cos(t) + 0.5;
export const hF = (x: number) => 1.5 * Math.sin(x) + 0.5 * x;
export const H_ZEROS = [Math.acos(-1 / 3), TAU - Math.acos(-1 / 3)];

/* ---------------------------------------------------------------- Partielle Integration: u = e^x, v = x */
export const PI_A = 0.4, PI_B = 1.4;
export const partial = () => {
  const uv = PI_B * Math.exp(PI_B) - PI_A * Math.exp(PI_A);
  const udv = Math.exp(PI_B) - Math.exp(PI_A);
  return { uv, udv, vdu: uv - udv };
};

/* ---------------------------------------------------------------- Substitution u = x², f(u) = 2 e^(-u/2) */
export const subF = (u: number) => 2 * Math.exp(-u / 2);
export const subIntegrand = (x: number) => subF(x * x) * 2 * x;
export const SUB_VALUE = 4 * (1 - Math.exp(-2));
/** Lage auf der Achse, wenn die Umrechnung zum Anteil s ausgeführt ist: s = 0 gibt x, s = 1 gibt u = x². */
export const subPos = (x: number, s: number) => (1 - s) * x + s * x * x;
/** Höhe an dieser Lage, so dass die Fläche erhalten bleibt: Integrand durch die Ableitung der Lage. */
export function subHeight(x: number, s: number): number {
  const d = 1 - s + 2 * s * x;
  return d < 1e-9 ? subF(x * x) : subIntegrand(x) / d;
}
export interface SubStrip { xm: number; X0: number; X1: number; h: number; area: number }
export function subStrips(n: number, s: number): SubStrip[] {
  const xs = lin(0, 2, n);
  return xs.slice(0, -1).map((x0, i) => {
    const x1 = xs[i + 1], xm = (x0 + x1) / 2, area = subIntegrand(xm) * (x1 - x0);
    const X0 = subPos(x0, s), X1 = subPos(x1, s);
    return { xm, X0, X1, h: area / (X1 - X0), area };
  });
}

/* ---------------------------------------------------------------- Fläche in Polarkoordinaten: r = 1 + φ */
export const polR = (phi: number) => 1 + phi;
export const POL = { from: Math.PI / 6, to: (5 * Math.PI) / 6 };
export const POL_AREA = (31 * Math.PI ** 3) / 324 + Math.PI ** 2 / 3 + Math.PI / 3;
export const polar = (r: number, phi: number): P2 => [r * Math.cos(phi), r * Math.sin(phi)];
export interface Sector { a: number; b: number; r: number; area: number }
export function sectors(n: number): Sector[] {
  const ps = lin(POL.from, POL.to, n);
  return ps.slice(0, -1).map((a, i) => {
    const b = ps[i + 1], r = polR((a + b) / 2);
    return { a, b, r, area: 0.5 * r * r * (b - a) };
  });
}
export const sectorSum = (n: number) => sectors(n).reduce((s, q) => s + q.area, 0);

/* ---------------------------------------------------------------- Bogenlänge: ein Zykloidenbogen */
export const ARC_LENGTH = 8;
export const chordPoints = (n: number): P2[] => lin(0, TAU, n).map((t) => cycPoint(t));
export function chords(n: number) {
  const p = chordPoints(n);
  return p.slice(1).map((q, i) => ({ a: p[i], b: q, dx: q[0] - p[i][0], dy: q[1] - p[i][1], ds: Math.hypot(q[0] - p[i][0], q[1] - p[i][1]) }));
}
export const polygonLength = (n: number) => chords(n).reduce((s, c) => s + c.ds, 0);

/* ---------------------------------------------------------------- Potenzreihe von 1/(1 + x²) um x0 */
export const lorentz = (x: number) => 1 / (1 + x * x);
export const radius = (x0: number) => Math.hypot(x0, 1);
/** a_k = (-1)^k · Im (x0 - i)^-(k+1). */
export function lorentzCoeffs(x0: number, n: number): number[] {
  const d = x0 * x0 + 1, cr = x0 / d, ci = 1 / d; // c = 1/(x0 - i)
  let pr = cr, pi = ci;
  const out: number[] = [];
  for (let k = 0; k <= n; k++) {
    out.push((k % 2 ? -1 : 1) * pi);
    [pr, pi] = [pr * cr - pi * ci, pr * ci + pi * cr];
  }
  return out;
}
export function polyAt(c: readonly number[], h: number): number {
  let s = 0;
  for (let k = c.length - 1; k >= 0; k--) s = s * h + c[k];
  return s;
}

/* ---------------------------------------------------------------- Taylorpolynome um 0 */
export type TaylorId = 'sin' | 'cos' | 'exp' | 'ln';
export const fact = (n: number) => { let p = 1; for (let k = 2; k <= n; k++) p *= k; return p; };
export const TAYLOR_F: Record<TaylorId, (x: number) => number> = {
  sin: Math.sin, cos: Math.cos, exp: Math.exp, ln: (x) => (x > -1 ? Math.log(1 + x) : NaN),
};
export function taylorCoeffs(id: TaylorId, n: number): number[] {
  return Array.from({ length: n + 1 }, (_, k) => {
    if (id === 'exp') return 1 / fact(k);
    if (id === 'sin') return k % 2 ? ((k - 1) % 4 === 0 ? 1 : -1) / fact(k) : 0;
    if (id === 'cos') return k % 2 ? 0 : (k % 4 === 0 ? 1 : -1) / fact(k);
    return k === 0 ? 0 : (k % 2 ? 1 : -1) / k;
  });
}
export const taylorAt = (id: TaylorId, n: number, x: number) => polyAt(taylorCoeffs(id, n), x);
/**
 * Schranke für das Restglied: nach Lagrange; für ln(1+x) mit x < 0 wäre diese Form zwar richtig, aber um viele
 * Grössenordnungen zu grob. Dort haben alle Reihenglieder dasselbe Vorzeichen, und die geometrische Reihe
 * schätzt den Rest ab: Σ_{k>n} |x|^k/k ≤ |x|^{n+1} / ((n+1)(1−|x|)).
 */
export function taylorBound(id: TaylorId, n: number, x: number): number {
  const a = Math.abs(x) ** (n + 1);
  if (id === 'sin' || id === 'cos') return a / fact(n + 1);
  if (id === 'exp') return (Math.exp(Math.max(0, x)) * a) / fact(n + 1);
  if (x < 0) return a / ((n + 1) * (1 + x)); // 1 − |x| = 1 + x
  return a / (n + 1); // Lagrange: |f^(n+1)(ξ)| = n!/(1+ξ)^(n+1) ≤ n! für ξ ≥ 0
}
/** Zusammenhängendes Intervall um 0, auf dem |f − P_n| ≤ tol gilt, begrenzt auf [lo, hi]. */
export function goodInterval(id: TaylorId, n: number, lo: number, hi: number, tol: number): [number, number] {
  const c = taylorCoeffs(id, n), f = TAYLOR_F[id];
  const walk = (end: number) => {
    const N = 1200;
    let last = 0;
    for (let i = 1; i <= N; i++) {
      const x = (end * i) / N, e = Math.abs(f(x) - polyAt(c, x));
      if (!(e <= tol)) break;
      last = x;
    }
    return last;
  };
  return [walk(lo), walk(hi)];
}

/* ---------------------------------------------------------------- Scheiben: f = √x auf [0, 4] um die x-Achse */
export const DISK_V = 8 * Math.PI;
/** Innenscheiben (Radius am linken Rand). */
export const disks = (n: number) => lin(0, 4, n).slice(0, -1).map((x0) => ({ x0, dx: 4 / n, r: Math.sqrt(x0) }));
export const diskSum = (n: number) => disks(n).reduce((s, d) => s + Math.PI * d.r * d.r * d.dx, 0);

/* ---------------------------------------------------------------- Schalen: f = 1,6·x(2−x) auf [0, 2] um die z-Achse */
export const shellF = (x: number) => 1.6 * x * (2 - x);
export const SHELL_V = (64 * Math.PI) / 15;
export const shells = (n: number) => lin(0, 2, n).slice(0, -1).map((x0) => { const x = x0 + 1 / n; return { x, dx: 2 / n, h: shellF(x) }; });
export const shellSum = (n: number) => shells(n).reduce((s, q) => s + 2 * Math.PI * q.x * q.h * q.dx, 0);
/**
 * Mittellinie einer Schale vom Radius r beim Aufrollen: beta = 1 ist der geschlossene Kreis um den Ursprung,
 * beta = 0 die gerade Strecke der Länge 2πr bei y = -r. u ∈ [-πr, πr] ist die Bogenlänge (bleibt erhalten).
 * Liefert Punkt und Einheitsnormale zur Krümmungsseite.
 */
export function unroll(r: number, beta: number, u: number): { p: P2; n: P2 } {
  const k = beta / r;
  if (k < 1e-6) return { p: [u, -r], n: [0, 1] };
  return { p: [Math.sin(k * u) / k, (1 - Math.cos(k * u)) / k - r], n: [-Math.sin(k * u), Math.cos(k * u)] };
}

/* ---------------------------------------------------------------- uneigentliche Integrale von x^-p */
export type Side = 'inf' | 'null';
/** Fläche von 1 bis 10^d (Seite inf) bzw. von 10^-d bis 1 (Seite null). */
export function cutArea(side: Side, p: number, d: number): number {
  const L = d * Math.LN10, q = side === 'inf' ? 1 - p : p - 1; // ∫ = (e^{qL} − 1)/q
  return Math.abs(q) < 1e-9 ? L : Math.expm1(q * L) / q;
}
export function improperLimit(side: Side, p: number): number {
  if (side === 'inf') return p > 1 + 1e-9 ? 1 / (p - 1) : Infinity;
  return p < 1 - 1e-9 ? 1 / (1 - p) : Infinity;
}
