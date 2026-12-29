/** Haftreibung: Klotz auf der schiefen Ebene, Schrank (Kippen/Gleiten), Leiter. Winkel in Grad. */
const R = Math.PI / 180;

/** Gleitreibungszahl der Figur: 80 % der Haftreibungszahl (nur als Beispiel; es gilt mu1 < mu0). */
export const mu1Of = (mu0: number) => 0.8 * mu0;

/** Klotz auf der schiefen Ebene, Kräfte in Vielfachen von G; a in Vielfachen von g. */
export function incline(alphaDeg: number, mu0: number) {
  const a = alphaDeg * R;
  const slides = Math.tan(a) > mu0 + 1e-12;
  const mu1 = mu1Of(mu0);
  const N = Math.cos(a);
  const FR = slides ? mu1 * N : Math.sin(a);
  return { slides, N, FR, acc: slides ? Math.sin(a) - mu1 * N : 0, rho0: Math.atan(mu0) / R, ratio: FR / N };
}

/** Schrank der Breite b = 1, Kraft F (in G) in der Höhe y (in b). */
export function cabinet(F: number, y: number, mu0: number) {
  const tipAt = 1 / (2 * y), slideAt = mu0;
  const moves = F > Math.min(tipAt, slideAt) + 1e-12;
  const first: 'kippen' | 'gleiten' = tipAt < slideAt ? 'kippen' : 'gleiten';
  return { tipAt, slideAt, first, state: moves ? first : ('ruhe' as const), e: F * y, crossover: 1 / (2 * mu0) };
}

/**
 * Leiter (Länge 1, Gewicht G = 1) an glatter Wand auf rauem Boden, Person mit Gewicht P an der Stelle s
 * (Abstand von A längs der Leiter).
 */
export function ladder(alphaDeg: number, s: number, P: number, mu0: number) {
  const a = alphaDeg * R;
  const NA = 1 + P;
  const NB = (0.5 + P * s) / Math.tan(a);
  /** Lage der Gesamtlast längs der Leiter, von A aus. */
  const sW = (0.5 + P * s) / (1 + P);
  return { NA, NB, FR: NB, sW, ratio: NB / NA, slips: NB > mu0 * NA + 1e-12, beta: Math.atan(NB / NA) / R, rho0: Math.atan(mu0) / R };
}
