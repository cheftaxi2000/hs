/** Szenen zu Kapitel 10 (Dreigelenkbogen zerlegen; Stehleiter mit dem PdvL). */
import { ease, seg, type P2 } from '../../viz/anim/geometry';
import type { Scene } from '../../viz/anim/scene';
import { FORCE, OMEGA, VEL, appear, num } from '../../viz/force/k7Draw';
import { ladder, ladderForce, ladderPowers, threeHinge } from './calc';
import { add, kit } from './kit';

const t = String.raw;

/* ============================================================ Dreigelenkbogen */

export const AW = 420, AH = 330, ARCH_STEPS = 5;
const RU = 2, XF = -1, FV = 4, U = 62, FU = 21, GY = 262, CXA = 210;
const W = (x: number, y: number): P2 => [CXA + U * x, GY - U * y];
const arcPts = (from: number, to: number, dx: number): P2[] =>
  Array.from({ length: 25 }, (_, i) => { const a = from + ((to - from) * i) / 24; const p = W(RU * Math.cos(a), RU * Math.sin(a)); return [p[0] + dx, p[1]]; });

export function archScene(step: number, tt: number): Scene {
  const { sb, S, arrow, dot, ground, triangle } = kit(AW, AH);
  const s = threeHinge(RU, XF, FV);
  const apart = step === 2 ? ease(seg(tt, 0, 0.45)) : step === 3 ? 1 : step === 4 ? 1 - ease(seg(tt, 0, 0.4)) : 0;
  const gap = 28 * apart;
  const A = add(W(-RU, 0), [-gap, 0]), B = add(W(RU, 0), [gap, 0]);
  const CL = add(W(0, RU), [-gap, 0]), CR = add(W(0, RU), [gap, 0]);
  for (const [k, p] of [['A', A], ['B', B]] as const) {
    triangle(`t${k}`, p, 17, 12);
    ground(`g${k}`, p[0] - 24, p[0] + 24, p[1] + 17);
    sb.label(`n${k}`, [p[0] + (k === 'A' ? -22 : 22), p[1] + 3], k, 'fg');
  }
  S('archL', 'polyline', 'mc-arch', arcPts(Math.PI, Math.PI / 2, -gap));
  S('archR', 'polyline', 'mc-arch', arcPts(Math.PI / 2, 0, gap));
  dot('jA', A, 'mc-joint', 5); dot('jB', B, 'mc-joint', 5);
  dot('jC', CL, 'mc-joint', 5); dot('jC2', CR, 'mc-joint', 5);
  if (apart < 0.5) sb.label('nC', [CL[0] + 14, CL[1] - 14], 'C', 'fg');
  // Last
  const Fp = add(W(XF, Math.sqrt(RU * RU - XF * XF)), [-gap, 0]);
  arrow('F', 'k7-force', [Fp[0], Fp[1] - FU * FV], Fp, 1, 12);
  sb.label('lF', [Fp[0] - 14, Fp[1] - FU * FV + 10], t`\v F`, FORCE);
  dot('pF', Fp, 'mc-pt', 3.4);
  const comp = (key: string, from: P2, to: P2, o: number, cls = 'mc-react') => arrow(key, cls, from, to, o, 10);
  // Lagerkräfte als Komponenten (Schritte 1–4)
  const final = step === 4 ? ease(seg(tt, 0.45, 0.8)) : 0;
  const oc = 1 - final;
  const Vy = appear(step, 1, tt, 0.1, 0.7);
  const Hx = appear(step, 3, tt, 0.35, 0.8);
  // unbekannt (gestrichelt, mit Fragezeichen) bis berechnet
  const qA = step === 0 ? 1 : 1 - Vy, qH = 1 - Hx;
  const AyTip: P2 = [A[0], A[1] - FU * s.Ay], ByTip: P2 = [B[0], B[1] - FU * s.By];
  comp('Ay0', [A[0], A[1]], [A[0], A[1] - 34], qA * oc, 'mc-react ghost');
  comp('By0', [B[0], B[1]], [B[0], B[1] - 34], qA * oc, 'mc-react ghost');
  comp('Ax0', A, [A[0] + 34, A[1]], qH * oc, 'mc-react ghost');
  comp('Bx0', [B[0] - 34, B[1]], B, qH * oc, 'mc-react ghost'); // unbekannt in +x angesetzt, wie A_x
  comp('Ay', A, AyTip, Vy * oc);
  comp('By', B, ByTip, Vy * oc);
  comp('Ax', A, [A[0] + FU * s.Ax, A[1]], Hx * oc);
  comp('Bx', B, [B[0] + FU * s.Bx, B[1]], Hx * oc);
  const lab = (key: string, at: P2, sym: string, val: number, known: number, anchor: 'l' | 'r' | 'c' = 'c') => {
    // gezeigt ist der Betrag; die Richtung gibt der Pfeil
    const name = val < 0 ? `|${sym}|` : sym;
    sb.label(key, at, known > 0.5 ? `${name}=${num(Math.abs(val), 0, true)}` : sym, 'x', oc, anchor);
  };
  lab('lAy', [A[0] - 8, A[1] - (Vy > 0.5 ? FU * s.Ay - 8 : 34)], 'A_y', s.Ay, Vy, 'r');
  lab('lBy', [B[0] + 8, B[1] - (Vy > 0.5 ? Math.max(30, FU * s.By) : 34)], 'B_y', s.By, Vy, 'l');
  lab('lAx', [A[0] + 28, A[1] + 34], 'A_x', s.Ax, Hx);
  lab('lBx', [B[0] - 28, B[1] + 34], 'B_x', s.Bx, Hx);
  // Gelenkkräfte nach dem Zerlegen (auf dem linken Teil C, auf dem rechten -C)
  const oj = (step === 2 ? ease(seg(tt, 0.5, 0.85)) : step === 3 ? 1 : 0) * oc;
  if (oj > 0.01) {
    const known = step === 3 ? Hx : 0;
    const dirx = Math.sign(s.C.x), diry = Math.sign(s.C.y);
    const len = 26;
    const cl = known > 0.5 ? 'mc-react' : 'mc-react ghost';
    arrow('CxL', cl, CL, [CL[0] + dirx * len, CL[1]], oj, 9);
    arrow('CyL', cl, CL, [CL[0], CL[1] - diry * len], oj, 9);
    arrow('CxR', cl, CR, [CR[0] - dirx * len, CR[1]], oj, 9);
    arrow('CyR', cl, CR, [CR[0], CR[1] + diry * len], oj, 9);
    sb.label('CxLl', [CL[0] + dirx * (len + 4), CL[1] + 14], 'C_x', 'x', oj);
    sb.label('CyLl', [CL[0] - 6, CL[1] - diry * (len + 8)], 'C_y', 'x', oj, 'r');
    sb.label('CxRl', [CR[0] - dirx * (len + 4), CR[1] - 14], 'C_x', 'x', oj);
    sb.label('CyRl', [CR[0] + 6, CR[1] + diry * (len + 8)], 'C_y', 'x', oj, 'l');
  }
  // Ergebnis: je eine Kraft, drei Wirkungslinien durch einen Punkt
  if (final > 0.01) {
    const M = W(s.meet.x, s.meet.y);
    S('lineA', 'line', 'mc-loa react', [W(-RU, 0), M], final);
    S('lineB', 'line', 'mc-loa react', [W(RU, 0), M], final);
    S('lineF', 'line', 'mc-loa', [Fp, M], final);
    dot('M', M, 'mc-pin-dot', 4, final);
    arrow('RA', 'mc-react', W(-RU, 0), add(W(-RU, 0), [FU * s.Ax, -FU * s.Ay]), final, 11);
    arrow('RB', 'mc-react', W(RU, 0), add(W(RU, 0), [FU * s.Bx, -FU * s.By]), final, 11);
    sb.label('lRA', add(W(-RU, 0), [FU * s.Ax + 16, -FU * s.Ay + 8]), t`\v A`, 'x', final);
    sb.label('lRB', add(W(RU, 0), [FU * s.Bx - 13, -FU * s.By + 10]), t`\v B`, 'x', final);
  }
  const heads = [
    t`\text{4 Unbekannte, 3 Gleichungen}`,
    t`\textstyle\sum M_A:\ B_y=1,\qquad \sum M_B:\ A_y=3`,
    t`\text{Schnitt in }C:\ \text{6 Unbekannte, 6 Gleichungen}`,
    t`\text{rechter Teil, }\textstyle\sum M_C=0:\ B_x=-B_y`,
    t`\text{drei Wirkungslinien durch einen Punkt}`,
  ];
  sb.label('head', [AW / 2, 20], heads[step], 'fg', 1, 'c', { box: true });
  sb.label('given', [AW - 8, AH - 12], t`F=4,\ \text{Radius }2,\ x_F=-1`, 'muted', 1, 'r');
  return sb.finish({ Ax: s.Ax, Ay: s.Ay, Bx: s.Bx, By: s.By, apart });
}

/* ============================================================ Stehleiter mit dem PdvL */

export const EW = 420, EH = 330;
const LL = 200, EG: P2 = [210, 278], G_PX = 44;

/** β in Grad, S in Einheiten von G, d ∈ [0, 1] gedachte Spreizung. */
export function ladderScene(betaDeg: number, S_: number, d: number): Scene {
  const { sb, S, arrow, dot, arc, ground, place, along } = kit(EW, EH);
  const b = (betaDeg * Math.PI) / 180;
  const k = ladder(b, LL);
  const P = (x: number, y: number): P2 => [EG[0] + x, EG[1] - y];
  const top = P(0, k.top.y), fr = P(k.footR.x, 0), fl = P(-k.footR.x, 0), rr = P(k.ropeR.x, k.ropeR.y), rl = P(-k.ropeR.x, k.ropeR.y);
  ground('gr', 20, 400, EG[1]);
  if (d > 0.02) {
    const g = ladder(b + 0.085 * d, LL);
    const gt = P(0, g.top.y);
    S('gl', 'line', 'mc-ghost-line', [P(-g.footR.x, 0), gt]);
    S('gr2', 'line', 'mc-ghost-line', [gt, P(g.footR.x, 0)]);
  }
  if (S_ > 0.001) S('rope', 'line', 'mc-rope', [rl, rr]);
  S('l1', 'line', 'mc-rod', [fl, top]);
  S('l2', 'line', 'mc-rod', [top, fr]);
  dot('jt', top, 'mc-joint', 5.5);
  arc('beta', 'mc-arc', top, 40, -Math.PI / 2, -Math.PI / 2 + b, 1, 1);
  S('vert', 'line', 'mc-guide', [top, add(top, [0, 60])]);
  // Kräfte
  const G0: P2 = [top[0], top[1] - 5 - G_PX];
  arrow('G', 'k7-force', G0, [top[0], top[1] - 5], 1, 11);
  const sl = S_ * G_PX;
  // die beiden Seilkräfte liegen auf derselben Geraden; zur Lesbarkeit leicht versetzt gezeichnet
  const Sl: [P2, P2] = [[rl[0], rl[1] - 4], [rl[0] + sl, rl[1] - 4]], Sr: [P2, P2] = [[rr[0], rr[1] + 4], [rr[0] - sl, rr[1] + 4]];
  if (sl > 3) {
    arrow('Sl', 'mc-react', Sl[0], Sl[1], 1, 10);
    arrow('Sr', 'mc-react', Sr[0], Sr[1], 1, 10);
  }
  // N_A = N_B = G/2: halb so lang wie der Gewichtspfeil
  arrow('NA', 'mc-react dim', [fl[0], fl[1] + 2 + G_PX / 2], [fl[0], fl[1] + 2], 1, 9);
  arrow('NB', 'mc-react dim', [fr[0], fr[1] + 2 + G_PX / 2], [fr[0], fr[1] + 2], 1, 9);
  dot('al', rl, 'mc-pt', 3.6); dot('ar', rr, 'mc-pt', 3.6);
  // virtuelle Geschwindigkeiten (Länge massstäblich zueinander)
  const sc = 42 / LL;
  const v = (p: P2, x: number, y: number): [P2, P2] => [p, [p[0] + sc * x, p[1] - sc * y]];
  const vels: Record<string, [P2, P2]> = {
    top: v([top[0] + 18, top[1] - 14], k.vTop.x, k.vTop.y), fr: v(fr, k.vFootR.x, 0), fl: v(fl, -k.vFootR.x, 0),
    rr: v(rr, k.vRopeR.x, k.vRopeR.y), rl: v(rl, -k.vRopeR.x, k.vRopeR.y),
  };
  for (const [n, [p, q]] of Object.entries(vels)) arrow(`v${n}`, 'k7-vel', p, q, 1, 8);
  const avoid = [...along(fl, top), ...along(top, fr), ...along(G0, top), ...Object.values(vels).flatMap(([p, q]) => along(p, q)),
    ...(sl > 3 ? [...along(...Sl), ...along(...Sr)] : [])];
  place('lG', [add(G0, [14, 4]), add(G0, [-14, 4])], t`\v G`, FORCE, 1, avoid);
  place('lC', [add(top, [-17, -4]), add(top, [-15, -16])], 'C', 'fg', 1, avoid);
  place('lb', [add(top, [52 * Math.sin(b / 2), 52 * Math.cos(b / 2)]), add(top, [58 * Math.sin(b / 2), 58 * Math.cos(b / 2)]), add(top, [-14, 40])], t`\beta`, OMEGA, 1, avoid);
  if (sl > 3) {
    // aussen neben dem jeweiligen Angriffspunkt
    place('lSl', [[rl[0] - 17, rl[1] - 13], [rl[0] - 24, rl[1] - 4]], t`\v S`, 'x', 1, avoid);
    place('lSr', [[rr[0] + 19, rr[1] - 13], [rr[0] + 26, rr[1] - 4]], t`-\v S`, 'x', 1, avoid);
  }
  place('lNA', [add(fl, [-14, 24]), add(fl, [14, 24])], t`\v N_A`, 'x', 1, avoid);
  place('lNB', [add(fr, [14, 24]), add(fr, [-14, 24])], t`\v N_B`, 'x', 1, avoid);
  const tv = vels.top[1];
  place('lv', [add(tv, [14, -8]), add(tv, [15, 4]), add(tv, [0, 14])], t`\tilde{\v v}`, VEL, 1, avoid);
  const p = ladderPowers(b, 1, 1, S_);
  return sb.finish({ S0: ladderForce(b, 1), sum: p.sum });
}
