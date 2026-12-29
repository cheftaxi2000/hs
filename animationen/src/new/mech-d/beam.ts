/**
 * Gerader Balken 0 ≤ x ≤ L in der x-y-Ebene, e_y nach oben, Momente gegen den Uhrzeigersinn positiv.
 * Schnittgrössen am positiven Schnittufer = Dyname aller äusseren Kräfte jenseits des Schnitts (> x).
 */
export type Load =
  | { kind: 'F'; x: number; fx: number; fy: number }
  | { kind: 'M'; x: number; m: number }
  | { kind: 'q'; x0: number; x1: number; q0: number; q1: number };

/** Kraft-Komponenten und Moment der Lasten im Bereich > x, bezogen auf die Stelle x. */
export function beyond(loads: Load[], x: number) {
  let N = 0, Q = 0, M = 0;
  for (const l of loads) {
    if (l.kind === 'F') {
      if (l.x > x) { N += l.fx; Q += l.fy; M += (l.x - x) * l.fy; }
    } else if (l.kind === 'M') {
      if (l.x > x) M += l.m;
    } else {
      const a = Math.max(x, l.x0), b = l.x1;
      if (b <= a) continue;
      const slope = (l.q1 - l.q0) / (l.x1 - l.x0);
      const qa = l.q0 + slope * (a - l.x0), qb = l.q1;
      const h = b - a, sum = (h * (qa + qb)) / 2;
      Q += sum;
      // ∫ (s − x) q(s) ds für lineares q
      M += sum * (a - x) + (h * h * (qa + 2 * qb)) / 6;
    }
  }
  return { N, Q, M };
}

/** Gelenk bei x = 0 (A), Rollenlager bei x = L (B). */
export function simple(loads: Load[], L = 1) {
  const t = beyond(loads, -1); // alle Lasten, Moment bezogen auf x = −1
  const M0 = t.M - t.Q; // bezogen auf x = 0
  const By = -M0 / L, Ay = -t.Q - By, Ax = -t.N;
  return { Ax, Ay, By, all: [...loads, { kind: 'F', x: 0, fx: Ax, fy: Ay }, { kind: 'F', x: L, fx: 0, fy: By }] as Load[] };
}

/** Kragarm, rechts bei x = L eingespannt. */
export function cantilever(loads: Load[], L = 1) {
  const t = beyond(loads, -1);
  const M0 = t.M - t.Q;
  const Ex = -t.N, Ey = -t.Q, Em = -(M0 + L * Ey);
  return { Ex, Ey, Em, all: [...loads, { kind: 'F', x: L, fx: Ex, fy: Ey }, { kind: 'M', x: L, m: Em }] as Load[] };
}

/** q_y an der Stelle x. */
export function qAt(loads: Load[], x: number) {
  let q = 0;
  for (const l of loads) if (l.kind === 'q' && x >= l.x0 && x <= l.x1) q += l.q0 + ((l.q1 - l.q0) * (x - l.x0)) / (l.x1 - l.x0);
  return q;
}

/** Stützstellen samt beiden Seiten aller Sprungstellen, für die Diagramme. */
export function stations(loads: Load[], L = 1, n = 120): number[] {
  const xs = Array.from({ length: n + 1 }, (_, i) => (L * i) / n);
  for (const l of loads) for (const x of l.kind === 'q' ? [l.x0, l.x1] : [l.x]) if (x > 0 && x < L) xs.push(x - 1e-9, x + 1e-9);
  xs[0] = 1e-9; xs[n] = L - 1e-9;
  return xs.sort((a, b) => a - b);
}
