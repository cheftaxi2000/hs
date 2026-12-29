/** Gemeinsame Zeichenteile der Fachwerk-Szenen. */
import { add, builder, mul, polar, unit, sub, type P2 } from './kit';

export type B = ReturnType<typeof builder>;

/** Festes Gelenklager (Dreieck auf schraffiertem Boden) unter dem Knoten p. */
export function pinSupport(b: B, key: string, p: P2, o = 1) {
  b.polygon(`${key}-tri`, [p, [p[0] - 9, p[1] + 14], [p[0] + 9, p[1] + 14]], 'md-support', o);
  b.ground(`${key}-g`, [p[0] - 15, p[1] + 14.5], [p[0] + 15, p[1] + 14.5], [0, 1], o);
}
/** Verschiebliches Lager (Dreieck auf Rollen). */
export function rollerSupport(b: B, key: string, p: P2, o = 1) {
  b.polygon(`${key}-tri`, [p, [p[0] - 9, p[1] + 11], [p[0] + 9, p[1] + 11]], 'md-support', o);
  b.circle(`${key}-r1`, [p[0] - 5, p[1] + 14.5], 3, 'md-pin', o);
  b.circle(`${key}-r2`, [p[0] + 5, p[1] + 14.5], 3, 'md-pin', o);
  b.ground(`${key}-g`, [p[0] - 15, p[1] + 18], [p[0] + 15, p[1] + 18], [0, 1], o);
}

/**
 * Kraft an einem Knoten p in Richtung `dir` (Bildschirm-Einheitsvektor, Richtung der Kraft) mit Länge l.
 * pull: Pfeil zeigt vom Knoten weg; push: Pfeil endet am Knoten.
 */
export function nodeForce(b: B, key: string, p: P2, dir: P2, l: number, cls: string, { push = false, gap = 7, grow = 1, o = 1 } = {}) {
  const u = unit(dir);
  const a = push ? add(p, mul(u, -(gap + l))) : add(p, mul(u, gap));
  b.arrow(key, a, add(a, mul(u, l)), cls, { grow, o });
}

/** Richtung von p nach q als Einheitsvektor. */
export const toward = (p: P2, q: P2): P2 => unit(sub(q, p));
export { polar };

/** Masslinie mit zwei Spitzen und Beschriftung. */
export function dimension(b: B, key: string, a: P2, c: P2, tex: string, labelOff: P2, o = 1) {
  if (o <= 0.01) return;
  const u = unit(sub(c, a));
  b.line(key, add(a, mul(u, 5)), add(c, mul(u, -5)), 'md-dim', o);
  for (const [k, p, d] of [['h1', a, -1], ['h2', c, 1]] as const) {
    const e = mul(u, d);
    b.polygon(`${key}-${k}`, [p, [p[0] - 7 * e[0] + 3 * e[1], p[1] - 7 * e[1] - 3 * e[0]], [p[0] - 7 * e[0] - 3 * e[1], p[1] - 7 * e[1] + 3 * e[0]]], 'md-dim-head', o);
  }
  b.label(`l${key}`, [(a[0] + c[0]) / 2 + labelOff[0], (a[1] + c[1]) / 2 + labelOff[1]], tex, 'angle', 'c', o);
}
