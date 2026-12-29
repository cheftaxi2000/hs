/** Kettenregel als zwei Streckungen: x -> u = x^2 -> y = u^2, betrachtet ab x = 1. */

/** Auswahl für den Regler (aufsteigend). */
export const CHAIN_DX = [0.001, 0.01, 0.02, 0.05, 0.1, 0.2, 0.3, 0.4, 0.5] as const;

/** Bildbreite (viewBox), Startpunkt (Wert 1 auf allen drei Geraden) und Bildlänge von Delta x. */
export const CHAIN_W = 540;
export const CHAIN_X0 = 46;
export const CHAIN_K = 56;

export interface Chain {
  dx: number;
  /** Endwerte auf den drei Geraden (Startwerte sind immer 1). */
  x1: number; u1: number; y1: number;
  du: number; dy: number;
  /** Streckfaktoren der beiden Stufen und ihr Produkt. */
  qU: number; qY: number; q: number;
  /** Bildkoordinaten der Endpunkte; die Lupe hält Delta x immer CHAIN_K Einheiten lang. */
  px: number; pu: number; py: number;
}

export function chain(dx: number): Chain {
  const x1 = 1 + dx, u1 = x1 * x1, y1 = u1 * u1;
  const du = u1 - 1, dy = y1 - 1;
  const qU = du / dx, qY = dy / du;
  const at = (delta: number) => CHAIN_X0 + (delta / dx) * CHAIN_K;
  return { dx, x1, u1, y1, du, dy, qU, qY, q: dy / dx, px: at(dx), pu: at(du), py: at(dy) };
}

/** Zahl mit höchstens `digits` Nachkommastellen, Nullen am Ende abgeschnitten, deutsches Komma für TeX. */
export function short(v: number, digits = 6): string {
  const s = v.toFixed(digits).replace(/\.?0+$/, '');
  return s.replace('.', '{,}');
}

/** true, wenn `short(v, digits)` den Wert nicht exakt wiedergibt (dann steht ein «ungefähr»). */
export const isRounded = (v: number, digits: number) => Math.abs(Number(v.toFixed(digits)) - v) > 1e-9;
