/**
 * Rechenlogik der Figuren zu Kapitel 7–10 (Gruppe mech-c). Reine Funktionen, geprüft in calc.test.ts.
 * Koordinaten hier immer mathematisch (x nach rechts, y nach oben); die Szenen rechnen in Bildschirmkoordinaten um.
 */
export interface XY { x: number; y: number }

/* ------------------------------------------------ Kapitel 7: parallele Kräfte */

/** Kräftemittelpunkt paralleler Kräfte F_i (mit Vorzeichen) an den Punkten r_i: r_S = ΣF_i r_i / ΣF_i. */
export function forceCenter(pts: XY[], F: number[]): XY & { R: number } {
  const R = F.reduce((s, f) => s + f, 0);
  return { x: pts.reduce((s, p, i) => s + F[i] * p.x, 0) / R, y: pts.reduce((s, p, i) => s + F[i] * p.y, 0) / R, R };
}

/**
 * Wirkungslinie der Resultierenden, nur aus Dyname (R, M_O) bestimmt, ohne den Kräftemittelpunkt zu benutzen:
 * Alle Kräfte haben die Richtung e = (cos θ, sin θ). p0 ist der Punkt der Linie, der O am nächsten liegt.
 */
export function lineOfAction(pts: XY[], F: number[], theta: number): { p0: XY; e: XY; R: XY; M: number } {
  const e = { x: Math.cos(theta), y: Math.sin(theta) };
  const Rm = F.reduce((s, f) => s + f, 0);
  const R = { x: Rm * e.x, y: Rm * e.y };
  const M = pts.reduce((s, p, i) => s + F[i] * (p.x * e.y - p.y * e.x), 0);
  const R2 = R.x * R.x + R.y * R.y;
  return { p0: { x: (M * R.y) / R2, y: (-M * R.x) / R2 }, e, R, M };
}

/** Trapezlast von q1 (links, x = 0) bis q2 (rechts, x = L): Betrag, Angriffsort, Schwerpunktshöhe und die beiden Teile. */
export function trapezLoad(q1: number, q2: number, L: number) {
  const R = ((q1 + q2) * L) / 2;
  const xS = R > 0 ? (L * (q1 + 2 * q2)) / (3 * (q1 + q2)) : L / 2;
  const yS = R > 0 ? (q1 * q1 + q1 * q2 + q2 * q2) / (3 * (q1 + q2)) : 0;
  const qMin = Math.min(q1, q2), dq = Math.abs(q2 - q1);
  return {
    R, xS, yS,
    rect: { R: qMin * L, x: L / 2, q: qMin },
    tri: { R: (dq * L) / 2, x: q2 >= q1 ? (2 * L) / 3 : L / 3, q: dq },
  };
}

/** Homogene Kreisscheibe (Radius 1, Mitte O) mit kreisförmigem Loch (Mitte c, Radius r): das Loch zählt negativ. */
export function discWithHole(c: XY, r: number) {
  const A1 = Math.PI, A2 = -Math.PI * r * r, A = A1 + A2;
  return { A1, A2, A, S: { x: (A2 * c.x) / A, y: (A2 * c.y) / A } };
}

/* ------------------------------------------------ Kapitel 8: PdvL am Klotz */

export type Motion = 'parallel' | 'normal' | 'rotation';
export interface Vec { t: number; n: number }
/**
 * Klotz (Länge a längs der Ebene, Höhe b) auf reibungsfreier schiefer Ebene, gehalten von der horizontalen Kraft F in der
 * Mitte der talseitigen Seitenfläche. Koordinaten (t längs der Ebene bergauf, n von der Ebene weg), Ursprung S. G = 1.
 */
export function incline(alpha: number, a: number, b: number) {
  const F = Math.tan(alpha), N = 1 / Math.cos(alpha);
  const xN = -(a / 2) * Math.sin(alpha) ** 2; // Angriffspunkt von N, von der Mitte der Standfläche aus (bergauf positiv)
  return {
    F, N, xN,
    forces: {
      G: { f: { t: -Math.sin(alpha), n: -Math.cos(alpha) }, at: { t: 0, n: 0 } },
      F: { f: { t: F * Math.cos(alpha), n: -F * Math.sin(alpha) }, at: { t: -a / 2, n: 0 } },
      N: { f: { t: 0, n: N }, at: { t: xN, n: -b / 2 } },
    } satisfies Record<string, { f: Vec; at: Vec }>,
  };
}
/** Virtuelle Geschwindigkeit des Punktes p: Translation längs bzw. senkrecht (ṽ = 1) oder Drehung um S (ω̃ = 1). */
export function virtualVelocity(m: Motion, p: Vec): Vec {
  if (m === 'parallel') return { t: 1, n: 0 };
  if (m === 'normal') return { t: 0, n: 1 };
  return { t: -p.n, n: p.t };
}
/** Virtuelle Leistungen der drei Kräfte (je Einheit ṽ bzw. ω̃). */
export function inclinePowers(m: Motion, alpha: number, a: number, b: number) {
  const s = incline(alpha, a, b);
  const P = (k: 'G' | 'F' | 'N') => { const { f, at } = s.forces[k]; const v = virtualVelocity(m, at); return f.t * v.t + f.n * v.n; };
  const G = P('G'), F = P('F'), N = P('N');
  return { G, F, N, sum: G + F + N };
}

/* ------------------------------------------------ Kapitel 8: Hauptsatz an zwei Stäben */

/** Zwei Stäbe der Länge l, gelenkig in B, symmetrisch mit Winkel θ zur Linie AC; der gemeinsame Massenmittelpunkt bleibt bei (0, 0). */
export function twoRods(theta: number, l: number) {
  const h = l * Math.sin(theta), d = l * Math.cos(theta);
  return { A: { x: -d, y: -h / 2 }, B: { x: 0, y: h / 2 }, C: { x: d, y: -h / 2 }, h };
}
/** Moment am Stab AB bzw. BC um B (positiv gegen den Uhrzeigersinn): Kraft F zieht in A nach links, in C nach rechts. */
export function rodMoments(theta: number, l: number, F: number) {
  const { A, B, C } = twoRods(theta, l);
  const m = (P: XY, Fx: number) => (P.x - B.x) * 0 - (P.y - B.y) * Fx;
  return { AB: m(A, -F), BC: m(C, F) };
}

/* ------------------------------------------------ Kapitel 9: Lager */

export type Support = 'los' | 'pendel' | 'fest' | 'ein';
export type Try = 'quer' | 'ab' | 'auf' | 'dreh';
/** Welche Bewegung des Lagerpunkts verhindert das Lager (dann bringt es die zugehörige Komponente auf)? */
export function blocks(s: Support, m: Try): boolean {
  if (m === 'quer') return s === 'fest' || s === 'ein';
  if (m === 'ab') return true;
  if (m === 'auf') return s !== 'los'; // das Auflager kann nur drücken
  return s === 'ein';
}
export const unknowns: Record<Support, number> = { los: 1, pendel: 1, fest: 2, ein: 3 };

/**
 * Träger auf zwei Auflagern (A bei x = 0, B bei x = L), Länge Lb ≥ L, Eigengewicht G in der Mitte, Last F bei x = a.
 * ΣM_B und ΣM_A liefern die Lagerkräfte; A_y < 0 heisst: Das einseitige Auflager müsste ziehen, der Träger hebt ab.
 */
export function beamReactions(a: number, F: number, G: number, L: number, Lb: number) {
  const xG = Lb / 2;
  const Ay = (G * (L - xG) + F * (L - a)) / L;
  const By = (G * xG + F * a) / L;
  const aCrit = L + (G * (L - xG)) / F;
  return { Ay, By, aCrit, lifts: Ay < -1e-9 };
}

export type StandState = 'steht' | 'kippt' | 'gleitet';
/**
 * Klotz (Breite b, Gewicht G = 1) auf rauem Boden, waagrechte Kraft K (in Einheiten von G) in der Höhe h.
 * N greift im Abstand x = K h / G von der Mitte an; kippt für x > b/2, gleitet für K > μ0 G. Die kleinere Grenze zählt.
 */
export function standing(K: number, h: number, b: number, mu: number) {
  const x = K * h, Kkipp = b / (2 * h), Kgleit = mu;
  let state: StandState = 'steht';
  if (K > Math.min(Kkipp, Kgleit) + 1e-9) state = Kkipp <= Kgleit ? 'kippt' : 'gleitet';
  return { x, Kkipp, Kgleit, state };
}

/* ------------------------------------------------ Kapitel 10: Systeme */

/** Dreigelenkbogen mit A(-r, 0), B(r, 0), C(0, r) und vertikaler Last F (nach unten) bei x = xF < 0 auf dem linken Teil. */
export function threeHinge(r: number, xF: number, F: number) {
  const By = (F * (xF + r)) / (2 * r), Ay = F - By; // ΣM um A bzw. B am Ganzen
  const Bx = -By; // ΣM um C am rechten (unbelasteten) Teil: r·B_y + r·B_x = 0
  const Ax = -Bx; // ΣX am Ganzen
  const C = { x: Bx, y: By }; // Kraft auf den LINKEN Teil in C (rechter Teil: entgegengesetzt)
  return { Ax, Ay, Bx, By, C, meet: { x: xF, y: (Ay / Ax) * (xF + r) } };
}

/** Stehleiter (Holme L, Winkel β zur Vertikalen): Punkte und virtuelle Geschwindigkeiten für β̇ = 1. */
export function ladder(beta: number, L: number) {
  const s = Math.sin(beta), c = Math.cos(beta);
  return {
    top: { x: 0, y: L * c }, footR: { x: L * s, y: 0 }, ropeR: { x: (L / 2) * s, y: (L / 2) * c },
    vTop: { x: 0, y: -L * s }, vFootR: { x: L * c, y: 0 }, vRopeR: { x: (L / 2) * c, y: -(L / 2) * s },
  };
}
/** Virtuelle Leistungen: Last G in C, Seilkräfte S (nach innen) in halber Höhe, Bodenkräfte senkrecht. */
export function ladderPowers(beta: number, L: number, G: number, S: number) {
  const k = ladder(beta, L);
  const PG = -G * k.vTop.y; // G zeigt nach unten
  const PS = 2 * (-S * k.vRopeR.x); // rechts zeigt S nach links, links spiegelbildlich
  const PN = 0; // N senkrecht, v der Füsse waagrecht
  return { PG, PS, PN, sum: PG + PS + PN };
}
export const ladderForce = (beta: number, G: number) => G * Math.tan(beta);
