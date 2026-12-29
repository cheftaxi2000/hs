/** Szenen zu Kapitel 7 (Parallele Kräfte und Schwerpunkt). Bildschirmkoordinaten; Zahlen aus calc.ts. */
import type { P2 } from '../../viz/anim/geometry';
import type { Scene } from '../../viz/anim/scene';
import { FORCE } from '../../viz/force/k7Draw';
import { discWithHole, forceCenter, lineOfAction, trapezLoad, type XY } from './calc';
import { add, clipLine, kit, mul, sub, unit } from './kit';

const t = String.raw;

/* ============================================================ Kräftemittelpunkt */

export const CW = 420, CH = 390;
const K = 40;
export const toPx7 = (p: XY): P2 => [30 + K * p.x, 340 - K * p.y];
export const fromPx7 = (p: P2): XY => ({ x: (p[0] - 30) / K, y: (340 - p[1]) / K });
export const clampPt = (p: XY): XY => ({ x: Math.min(8, Math.max(1.8, p.x)), y: Math.min(4.8, Math.max(2.2, p.y)) });
export const PTS0: XY[] = [{ x: 2.2, y: 2.6 }, { x: 7.6, y: 2.3 }, { x: 4.6, y: 4.7 }];
export const F_PX = 18.5;

export function centerScene(pts: XY[], F: number[], deg: number, trail: number[]): Scene {
  const { sb, S, arrow, dot, place, along } = kit(CW, CH);
  const th = (deg * Math.PI) / 180;
  const e: P2 = [Math.cos(th), -Math.sin(th)], nrm: P2 = [-e[1], e[0]];
  const c = forceCenter(pts, F);
  const Sp = toPx7(c);
  // starrer Körper
  const blob: P2[] = Array.from({ length: 48 }, (_, i) => {
    const a = (i / 48) * 2 * Math.PI, r = 1 + 0.07 * Math.sin(3 * a + 0.6) + 0.04 * Math.cos(5 * a);
    return [222 + 178 * r * Math.cos(a), 196 + 116 * r * Math.sin(a)];
  });
  S('body', 'polygon', 'mc-body soft', blob);
  // Wirkungslinien: aus der Dyname berechnet (nicht aus S)
  const loa = (d: number, key: string, cls: string) => {
    const l = lineOfAction(pts, F, (d * Math.PI) / 180);
    const seg = clipLine(toPx7(l.p0), [l.e.x, -l.e.y], 4, 4, CW - 4, CH - 4);
    if (seg) S(key, 'line', cls, seg);
  };
  trail.forEach((d, i) => loa(d, `tr${i}`, 'mc-loa faint'));
  loa(deg, 'loa', 'mc-loa');
  const avoid: P2[] = [];
  pts.forEach((p, i) => {
    const a = toPx7(p), b = add(a, mul(e, F_PX * F[i]));
    arrow(`F${i}`, 'k7-force', a, b, 1, 10);
    dot(`A${i}`, a, 'mc-pt', 4.5);
    avoid.push(...along(a, b), a);
  });
  const Rl = F_PX * c.R, tip = add(Sp, mul(e, Rl));
  arrow('R', 'kf-r', Sp, tip, 1, 13);
  dot('S', Sp, 'mc-S', 6);
  avoid.push(...along(Sp, tip), Sp);
  place('lS', [add(Sp, mul(nrm, 16)), add(Sp, mul(nrm, -16)), add(Sp, mul(e, -18))], 'S', 'point', 1, avoid);
  place('lR', [add(tip, mul(e, 13)), add(add(tip, mul(e, -8)), mul(nrm, 17)), add(add(tip, mul(e, -8)), mul(nrm, -17)), add(add(Sp, mul(e, Rl / 2)), mul(nrm, 17))], t`\v R`, FORCE, 1, avoid);
  pts.forEach((p, i) => {
    const a = toPx7(p), b = add(a, mul(e, F_PX * F[i]));
    place(`lF${i}`, [add(b, mul(e, 13)), add(b, mul(nrm, 17)), add(b, mul(nrm, -17)), add(add(b, mul(e, 8)), mul(nrm, 18)), add(add(b, mul(e, 8)), mul(nrm, -18))], t`\v F_${i + 1}`, FORCE, 1, avoid);
    place(`lA${i}`, [add(a, mul(e, -22)), add(a, mul(nrm, -22)), add(a, mul(nrm, 22)), add(a, [-17, -15]), add(a, [17, 15])], t`A_${i + 1}`, 'fg', 1, avoid);
  });
  // Achsen
  arrow('ax', 'an-axis', [30, 370], [70, 370], 1, 7);
  arrow('ay', 'an-axis', [30, 370], [30, 330], 1, 7);
  sb.label('lx', [78, 370], 'x', 'muted');
  sb.label('ly', [30, 320], 'y', 'muted');
  return sb.finish({ xS: c.x, yS: c.y, R: c.R });
}

/* ============================================================ Streckenlast */

export const LW = 420, LH = 320, LOAD_L = 6;
const X = (x: number) => 50 + (320 / LOAD_L) * x;
const Y1 = 128, Y2 = 268, QPX = 20, RPX = 3.2;
/** Pfeillänge einer Resultierenden (proportional, mit Mindestlänge für die Spitze). */
const rLen = (R: number) => Math.max(14, RPX * R);

export function loadScene(q1: number, q2: number, parts: boolean): Scene {
  const { sb, S, arrow, dot, place, along } = kit(LW, LH);
  const tl = trapezLoad(q1, q2, LOAD_L);
  const top = (x: number) => Y1 - QPX * (q1 + ((q2 - q1) * x) / LOAD_L);
  if (parts) {
    const yr = Y1 - QPX * tl.rect.q;
    if (tl.rect.q > 0.01) S('rect', 'polygon', 'mc-area', [[X(0), Y1], [X(0), yr], [X(LOAD_L), yr], [X(LOAD_L), Y1]]);
    if (tl.tri.q > 0.01) S('tri', 'polygon', 'mc-area b', [[X(0), yr], [X(0), top(0)], [X(LOAD_L), top(LOAD_L)], [X(LOAD_L), yr]]);
  } else S('area', 'polygon', 'mc-area', [[X(0), Y1], [X(0), top(0)], [X(LOAD_L), top(LOAD_L)], [X(LOAD_L), Y1]]);
  for (let i = 0; i <= 10; i++) {
    const x = (LOAD_L * i) / 10;
    if (Y1 - top(x) > 7) arrow(`q${i}`, 'k7-force thin', [X(x), top(x)], [X(x), Y1 - 2], 1, 7);
  }
  S('b1', 'line', 'mc-beam', [[X(0), Y1 + 3], [X(LOAD_L), Y1 + 3]]);
  S('b2', 'line', 'mc-beam', [[X(0), Y2 + 3], [X(LOAD_L), Y2 + 3]]);
  if (q1 > 0.01) sb.label('q1', [X(0), top(0) - 14], t`q_1`, FORCE);
  if (q2 > 0.01) sb.label('q2', [X(LOAD_L), top(LOAD_L) - 14], t`q_2`, FORCE);
  const items = parts
    ? [
      { key: '1', x: tl.rect.x, y: tl.rect.q / 2, R: tl.rect.R, tex: t`\v R_1` },
      { key: '2', x: tl.tri.x, y: tl.rect.q + tl.tri.q / 3, R: tl.tri.R, tex: t`\v R_2` },
    ].filter((p) => p.R > 0.01)
    : tl.R > 0.01 ? [{ key: '', x: tl.xS, y: tl.yS, R: tl.R, tex: t`\v R` }] : [];
  const avoid: P2[] = [];
  items.forEach((p) => {
    const px = X(p.x), tail = Y2 - rLen(p.R);
    S(`drop${p.key}`, 'line', 'mc-guide', [[px, Y1 - QPX * p.y], [px, tail - 2]]);
    arrow(`R${p.key}`, 'kf-r', [px, tail], [px, Y2], 1, 13);
    dot(`S${p.key}`, [px, Y1 - QPX * p.y], 'mc-S', 5);
    avoid.push(...along([px, tail], [px, Y2]));
  });
  items.forEach((p) => {
    const px = X(p.x), mid = Y2 - rLen(p.R) / 2;
    place(`lR${p.key}`, [[[px + 9, Math.min(mid, Y2 - 14)], 'l'], [[px - 9, Math.min(mid, Y2 - 14)], 'r']], p.tex, FORCE, 1, avoid);
  });
  if (!parts && tl.R > 0.01) {
    const px = X(tl.xS), y = Y2 + 24;
    S('dim', 'line', 'mc-dim', [[X(0), y], [px, y]]);
    S('dt0', 'line', 'mc-dim', [[X(0), y - 6], [X(0), y + 6]]);
    S('dt1', 'line', 'mc-dim', [[px, y - 6], [px, y + 6]]);
    sb.label('xS', [(X(0) + px) / 2, y + 16], 'x_S', 'fg');
    place('lS', [[[px + 10, Y1 - QPX * tl.yS - 2], 'l'], [[px - 10, Y1 - QPX * tl.yS - 2], 'r']], 'S', 'point');
  }
  return sb.finish({ R: tl.R, xS: tl.xS });
}

/* ============================================================ Loch als negative Fläche */

export const HW = 420, HH = 320, DR = 135;
const O: P2 = [210, 160];
export const holePx = (c: XY): P2 => [O[0] + DR * c.x, O[1] - DR * c.y];
export const holeFromPx = (p: P2): XY => ({ x: (p[0] - O[0]) / DR, y: (O[1] - p[1]) / DR });
/** Das Loch bleibt ganz in der Scheibe. */
export function clampHole(c: XY, r: number): XY {
  const max = 1 - r, d = Math.hypot(c.x, c.y);
  return d <= max ? c : { x: (c.x * max) / d, y: (c.y * max) / d };
}

export function holeScene(c: XY, r: number): Scene {
  const { sb, S, dot, place, along } = kit(HW, HH);
  const d = discWithHole(c, r);
  const C = holePx(c), Sp = holePx(d.S);
  dot('disc', O, 'mc-disc', DR);
  dot('hole', C, 'mc-hole', r * DR);
  const off = Math.hypot(c.x, c.y) > 0.02;
  if (off) {
    const u = unit(sub(C, O));
    S('line', 'line', 'mc-guide', [sub(O, mul(u, 0.62 * DR)), add(C, mul(u, r * DR))]);
  }
  S('ax', 'line', 'mc-axis', [[O[0] - DR - 14, O[1]], [O[0] + DR + 22, O[1]]]);
  S('ay', 'line', 'mc-axis', [[O[0], O[1] + DR + 12], [O[0], O[1] - DR - 12]]);
  sb.label('lx', [O[0] + DR + 32, O[1]], 'x', 'muted');
  sb.label('ly', [O[0] + 12, O[1] - DR - 12], 'y', 'muted');
  S('o1', 'line', 'mc-cross', [[O[0] - 6, O[1] - 6], [O[0] + 6, O[1] + 6]]);
  S('o2', 'line', 'mc-cross', [[O[0] - 6, O[1] + 6], [O[0] + 6, O[1] - 6]]);
  dot('c', C, 'mc-pin-dot', 4);
  dot('S', Sp, 'mc-S', 6.5);
  const avoid = [O, C, Sp, ...along(O, C)];
  const n: P2 = off ? [-unit(sub(C, O))[1], unit(sub(C, O))[0]] : [0, 1];
  const up: P2 = n[1] > 0 ? [-n[0], -n[1]] : n;
  if (Math.hypot(c.x, c.y) < 0.001) {
    // konzentrisch: die drei Punkte fallen zusammen
    place('lS', [add(O, [34, -18]), add(O, [-34, -18])], 'S=S_2=O', 'point', 1, avoid);
  } else {
    place('lS', [add(Sp, mul(up, 18)), add(Sp, mul(up, -18)), add(Sp, [-18, -16]), add(Sp, [-18, 16]), add(Sp, mul(up, 30))], 'S', 'point', 1, avoid);
    place('lO', [add(O, mul(up, -17)), add(O, mul(up, 17)), add(O, [14, 16]), add(O, [-14, 16]), add(O, mul(up, -28))], 'O', 'muted', 1, avoid);
    place('lC', [add(C, mul(up, 17)), add(C, mul(up, -17)), add(C, [16, -14]), add(C, [16, 14]), add(C, mul(up, 30))], 'S_2', 'fg', 1, avoid);
  }
  // im kleinen Loch hat die Beschriftung keinen Platz: daneben setzen
  const k = r * DR < 45 ? [r * DR + 16, r * DR + 32] : [r * DR * 0.62, r * DR * 0.6];
  place('lm', [add(C, [0, k[0]]), add(C, [0, -k[0]]), add(C, [k[1], 0]), add(C, [-k[1], 0])], t`A_2<0`, 'muted', 1, avoid);
  place('l1', [[O[0] - 0.62 * DR, O[1] - 0.52 * DR], [O[0] + 0.62 * DR, O[1] + 0.52 * DR], [O[0] - 0.62 * DR, O[1] + 0.52 * DR], [O[0] + 0.62 * DR, O[1] - 0.52 * DR]], 'A_1', 'muted', 1,
    [C, add(C, [r * DR, 0]), add(C, [-r * DR, 0]), add(C, [0, r * DR]), add(C, [0, -r * DR])]);
  return sb.finish({ xS: d.S.x, yS: d.S.y });
}
