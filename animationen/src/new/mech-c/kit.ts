/**
 * Zeichenwerkzeuge der Szenen von mech-c: Pfeile und Formen aus dem gemeinsamen Kit (k7Draw), dazu Lagersymbole,
 * Schraffur und eine Beschriftung, die aus mehreren Kandidaten eine freie Stelle wählt.
 */
import { arrowHead, labelBox, labelOverlap, type Anchor, type Ink, type SceneLabel } from '../../viz/anim/scene';
import type { P2 } from '../../viz/anim/geometry';
import { makeScene } from '../../viz/force/K7Svg';
import { draw } from '../../viz/force/k7Draw';

export const add = (a: P2, b: P2): P2 => [a[0] + b[0], a[1] + b[1]];
export const sub = (a: P2, b: P2): P2 => [a[0] - b[0], a[1] - b[1]];
export const mul = (a: P2, k: number): P2 => [a[0] * k, a[1] * k];
export const unit = (a: P2): P2 => { const l = Math.hypot(a[0], a[1]) || 1; return [a[0] / l, a[1] / l]; };
/** Rotation auf dem Bildschirm um c; positiver Winkel = gegen den Uhrzeigersinn, wie man ihn sieht. */
export const rot = (p: P2, c: P2, a: number): P2 => {
  const dx = p[0] - c[0], dy = p[1] - c[1], co = Math.cos(a), si = Math.sin(a);
  return [c[0] + co * dx + si * dy, c[1] - si * dx + co * dy];
};

export function kit(W: number, H: number) {
  const sb = makeScene(W, H);
  const d = draw(sb);
  const { S } = d;
  /** Schraffur entlang a → b auf der Seite `side` (Bildschirmvektor). */
  const hatch = (key: string, a: P2, b: P2, side: P2, o = 1, gap = 9, len = 7) => {
    const l = Math.hypot(b[0] - a[0], b[1] - a[1]), u = unit(sub(b, a)), s = unit(side);
    const n = Math.floor((l - 2) / gap);
    for (let i = 0; i <= n; i++) {
      const p = add(a, mul(u, 2 + i * gap));
      S(`${key}${i}`, 'line', 'mc-hatch', [p, add(p, add(mul(s, len), mul(u, -len * 0.7)))], o);
    }
  };
  const ground = (key: string, x0: number, x1: number, y: number, o = 1) => {
    S(key, 'line', 'mc-ground', [[x0, y], [x1, y]], o);
    hatch(key + 'h', [x0, y], [x1, y], [0, 1], o);
  };
  const dot = (key: string, p: P2, cls: string, r = 4, o = 1) => S(key, 'circle', cls, [p], o, r);
  /** Spitze eines Lagerdreiecks in p. */
  const triangle = (key: string, p: P2, h: number, w: number, o = 1) => S(key, 'polygon', 'mc-support', [p, [p[0] - w, p[1] + h], [p[0] + w, p[1] + h]], o);

  /**
   * Beschriftung an der ersten freien Kandidatenstelle (keine Überdeckung früherer Beschriftungen, ganz im Bild);
   * sonst an der Stelle mit der kleinsten Überdeckung.
   */
  const place = (key: string, cands: (P2 | [P2, Anchor])[], tex: string, ink: Ink, o = 1, avoid: P2[] = []) => {
    if (o <= 0.02) return;
    let best: SceneLabel | null = null, bestScore = Infinity;
    for (const c of cands) {
      const [at, anchor] = (Array.isArray(c[0]) ? c : [c, 'c']) as [P2, Anchor];
      const l: SceneLabel = { key, at, tex, ink, anchor, o };
      const b = labelBox(l);
      let score = sb.labels.reduce((s, m) => s + labelOverlap(l, m), 0);
      score += avoid.filter((p) => p[0] > b.x0 - 3 && p[0] < b.x1 + 3 && p[1] > b.y0 - 3 && p[1] < b.y1 + 3).length * 0.3;
      if (b.x0 < 2 || b.y0 < 2 || b.x1 > W - 2 || b.y1 > H - 2) score += 0.5;
      if (score < bestScore) { bestScore = score; best = l; }
      if (score === 0) break;
    }
    if (best) sb.labels.push(best);
  };
  /** Punkte entlang a → b, die `place` meiden soll. */
  const along = (a: P2, b: P2, step = 6): P2[] => {
    const n = Math.max(1, Math.ceil(Math.hypot(b[0] - a[0], b[1] - a[1]) / step));
    return Array.from({ length: n + 1 }, (_, i) => [a[0] + ((b[0] - a[0]) * i) / n, a[1] + ((b[1] - a[1]) * i) / n] as P2);
  };
  return { sb, ...d, hatch, ground, dot, triangle, place, along, arrowHead };
}
export type Kit = ReturnType<typeof kit>;

/** Die unendliche Gerade p + s·u auf das Rechteck [x0, x1] × [y0, y1] zugeschnitten. */
export function clipLine(p: P2, u: P2, x0: number, y0: number, x1: number, y1: number): [P2, P2] | null {
  let lo = -Infinity, hi = Infinity;
  for (const [q, v, min, max] of [[p[0], u[0], x0, x1], [p[1], u[1], y0, y1]] as const) {
    if (Math.abs(v) < 1e-9) { if (q < min || q > max) return null; continue; }
    const a = (min - q) / v, b = (max - q) / v;
    lo = Math.max(lo, Math.min(a, b)); hi = Math.min(hi, Math.max(a, b));
  }
  return lo < hi ? [add(p, mul(u, lo)), add(p, mul(u, hi))] : null;
}
