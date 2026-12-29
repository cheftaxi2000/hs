/** Seilstatik: Kettenlinie (Spannweite l = 1, p = 1) und Seilreibung nach Euler-Eytelwein. */

/** a = H/p in Vielfachen der Spannweite. y wird von der Leitlinie aus gemessen. */
export function catenary(a: number) {
  const y = (x: number) => a * Math.cosh(x / a);
  const s = (x: number) => a * Math.sinh(x / a);
  return {
    y, s,
    sag: y(0.5) - a,
    length: 2 * s(0.5),
    /** Parabel-Näherung bei gleichem H: f = l²/(8a). */
    sagParabola: 1 / (8 * a),
    H: a,
    V: s,
    S: y,
  };
}

/** S₂/S₁ an der Haftgrenze. */
export const capstan = (mu: number, alpha: number) => Math.exp(mu * alpha);
