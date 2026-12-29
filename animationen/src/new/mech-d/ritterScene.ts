/**
 * Ritter-Schnitt durch die Stäbe 2, 3, 6 des Beispielfachwerks.
 * 0 gesucht S6 · 1 Schnitt · 2 linker Teil frei · 3 Momente um C · 4 Momente um D · 5 Summe Y
 */
import { ease, seg } from '../../viz/anim/geometry';
import { add, builder, mid, mul, num, unit, sub, type P2, type Scene } from './kit';
import { dimension, nodeForce, pinSupport, rollerSupport, toward } from './trussDraw';
import { SCRIPT_TRUSS, solveForces } from './truss';

export const RITTER_H = 336;
export const RITTER_SOL = solveForces(SCRIPT_TRUSS, { C: [0, -1] });
export const U = 72;
const A0: P2 = [52, 150];
export const rp = (n: string): P2 => { const [x, y] = SCRIPT_TRUSS.nodes[n]; return [A0[0] + U * x, A0[1] - U * y]; };
export const CUT_X = rp('A')[0] + 1.3 * U;
/** Massstab: Länge eines Kraftpfeils der Grösse F (gilt für Last, Lagerkräfte und bekannte Stabkräfte). */
export const F_LEN = 48;

/** Schnittpunkte der Schnittgeraden mit den Stäben 2, 3, 6. */
export const CUTS = { S2: [CUT_X, rp('A')[1]] as P2, S3: [CUT_X, rp('D')[1] + (CUT_X - rp('D')[0])] as P2, S6: [CUT_X, rp('D')[1]] as P2 };

export function ritterScene(step: number, t: number): Scene {
  const sb = builder(RITTER_H);
  const S = RITTER_SOL.S;
  const gone = step >= 2 ? (step === 2 ? ease(seg(t, 0, 0.4)) : 1) : 0;
  const rightO = 1 - 0.78 * gone;
  const hi = step === 1 ? seg(t, 0.6, 1) : 0;

  pinSupport(sb, 'pA', rp('A'));
  rollerSupport(sb, 'pB', rp('B'), rightO);
  SCRIPT_TRUSS.bars.forEach(([p, q], i) => {
    const P = rp(p), Q = rp(q);
    const cut = i === 1 ? CUTS.S2 : i === 2 ? CUTS.S3 : i === 5 ? CUTS.S6 : null;
    if (cut) {
      // linkes Stück bleibt, rechtes verblasst
      const cls = hi > 0.5 ? 'md-bar md-cutbar' : 'md-bar';
      sb.line(`bar${i + 1}`, P, step >= 2 ? cut : Q, cls);
      if (step >= 2) sb.line(`bar${i + 1}r`, cut, Q, 'md-bar', rightO);
    } else {
      sb.line(`bar${i + 1}`, P, Q, 'md-bar', i === 0 ? 1 : rightO);
    }
  });
  for (const n of ['A', 'D', 'C', 'E', 'B']) {
    const left = n === 'A' || n === 'D';
    sb.circle(`n${n}`, rp(n), 4.5, 'md-node', left ? 1 : rightO);
  }
  const nameOff: Record<string, P2> = { A: [-15, -5], B: [15, -5], C: [13, 12], D: [-8, -14], E: [10, -12] };
  for (const n of Object.keys(nameOff)) sb.label(`name${n}`, add(rp(n), nameOff[n]), n, 'fg', 'c', n === 'A' || n === 'D' || n === 'C' ? 1 : rightO);
  if (step < 2) {
    const offs: P2[] = [[-10, -6], [-20, -9], [13, -3], [-9, -5], [0, -9], [0, -10], [9, -6]];
    SCRIPT_TRUSS.bars.forEach(([p, q], i) => sb.label(`num${i + 1}`, add(mid(rp(p), rp(q)), offs[i]), String(i + 1), 'muted'));
  }

  // Lagerkräfte und Last
  const base = add(rp('A'), [0, 21]);
  sb.arrow('RA', add(base, [0, F_LEN / 2]), base, 'md-f');
  sb.label('lRA', add(base, [-15, 16]), String.raw`\tfrac F2`, 'force');
  sb.arrow('RB', add(rp('B'), [0, 21 + F_LEN / 2]), add(rp('B'), [0, 21]), 'md-f', { o: rightO });
  sb.label('lRB', add(rp('B'), [15, 37]), String.raw`\tfrac F2`, 'force', 'c', rightO);
  sb.arrow('F', add(rp('C'), [0, 6]), add(rp('C'), [0, 6 + F_LEN]), 'md-f', { o: rightO });
  sb.label('lF', add(rp('C'), [11, 44]), String.raw`\v F`, 'force', 'c', rightO);

  if (step === 0) {
    const o = ease(seg(t, 0.3, 0.8));
    sb.line('want', rp('D'), rp('E'), 'md-bar md-cutbar', o);
    sb.label('q', add(mid(rp('D'), rp('E')), [0, -31]), String.raw`S_6=\,?`, 'angle', 'c', o);
  }
  if (step >= 1) {
    const g = step === 1 ? ease(seg(t, 0, 0.6)) : 1;
    const top: P2 = [CUT_X, rp('D')[1] - 40], bot: P2 = [CUT_X, rp('A')[1] + 24];
    sb.line('cut', top, add(top, mul(sub(bot, top), g)), 'md-cut');
  }

  // Schnittkräfte
  const known = { S6: step > 3 || (step === 3 && t > 0.75), S2: step > 4 || (step === 4 && t > 0.75), S3: step === 5 && t > 0.6 };
  if (step >= 2) {
    const g = step === 2 ? ease(seg(t, 0.35, 0.9)) : 1;
    const items = [
      { key: 'S2', i: 1, p: CUTS.S2, dir: [1, 0] as P2, off: [-12, 13] as P2 },
      { key: 'S3', i: 2, p: CUTS.S3, dir: toward(rp('D'), rp('C')), off: [11, -5] as P2 },
      { key: 'S6', i: 5, p: CUTS.S6, dir: [1, 0] as P2, off: [6, -13] as P2 },
    ];
    for (const it of items) {
      const k = known[it.key as 'S2'];
      const zug = S[it.i] > 0;
      const l = k ? Math.abs(S[it.i]) * F_LEN : 40;
      if (k) nodeForce(sb, `f${it.key}`, it.p, zug ? it.dir : mul(it.dir, -1), l, zug ? 'md-zugf' : 'md-druckf', { push: !zug, gap: 0 });
      // Druck: der Pfeil endet am Schnitt und kommt von aussen
      else nodeForce(sb, `u${it.key}`, it.p, it.dir, l, 'md-unk', { gap: 0, grow: g });
      const tip = add(it.p, mul(it.dir, l));
      sb.label(`l${it.key}`, add(tip, it.off), `S_${it.key[1]}`, k ? (zug ? 'point' : 'x') : 'fg', 'c', g > 0.9 ? 1 : 0);
    }
  }

  const eq = (rows: { tex: string; ink?: 'angle' | 'point' | 'x' | 'fg' }[]) => sb.box('eq', [200, 292], rows, 'c', ease(seg(t, 0.55, 0.9)));
  if (step === 2) eq([{ tex: String.raw`\text{drei Unbekannte: } S_2,\ S_3,\ S_6` }, { tex: String.raw`\text{alle als Zug angesetzt}` }]);

  const positive = (p: P2, o: number) => {
    sb.arc('plus', p, 17, -0.4, 4.2, 'md-ang', { o, headCls: 'md-ang-head' });
  };
  if (step === 3) {
    const o = ease(seg(t, 0, 0.3));
    const C = rp('C');
    positive(C, o);
    sb.circle('piv', C, 6, 'md-node on', o);
    // Wirkungslinien von S2 und S3 gehen durch C
    sb.line('w3', CUTS.S3, C, 'md-guide', o);
    sb.line('w2', CUTS.S2, C, 'md-guide', o);
    // Hebelarm von S6
    sb.line('w6', [CUT_X, rp('D')[1]], [C[0] + 62, rp('D')[1]], 'md-guide', o);
    dimension(sb, 'h6', [C[0] + 54, rp('D')[1]], [C[0] + 54, C[1]], 'a', [10, 0], ease(seg(t, 0.2, 0.45)));
    sb.line('hb', [C[0] + 8, C[1]], [C[0] + 62, C[1]], 'md-guide', ease(seg(t, 0.2, 0.45)));
    dimension(sb, 'hA', [rp('A')[0], 222], [C[0], 222], '2a', [0, 13], ease(seg(t, 0.2, 0.45)));
    sb.line('va', [rp('A')[0], 204], [rp('A')[0], 228], 'md-guide', o);
    sb.line('vc', [C[0], C[1] + 8], [C[0], 228], 'md-guide', o);
    eq([
      { tex: String.raw`\sum M_C:\ \ -\,2a\cdot\tfrac F2 \;-\; a\,S_6 = 0`, ink: 'angle' },
      { tex: String.raw`S_6=-F\quad\text{(Druck)}`, ink: 'x' },
    ]);
  }
  if (step === 4) {
    const o = ease(seg(t, 0, 0.3));
    const D = rp('D');
    positive(D, o);
    sb.circle('piv', D, 6, 'md-node on', o);
    sb.line('w2', [D[0] - 40, rp('A')[1]], CUTS.S2, 'md-guide', o);
    const o2 = ease(seg(t, 0.2, 0.45));
    dimension(sb, 'h2', [D[0], D[1] + 8], [D[0], rp('A')[1]], 'a', [-10, 6], o2);
    dimension(sb, 'hA', [rp('A')[0], 222], [D[0], 222], 'a', [0, 13], o2);
    sb.line('va', [rp('A')[0], 204], [rp('A')[0], 228], 'md-guide', o);
    sb.line('vd', [D[0], rp('A')[1]], [D[0], 228], 'md-guide', o);
    eq([
      { tex: String.raw`\sum M_D:\ \ -\,a\cdot\tfrac F2 \;+\; a\,S_2 = 0`, ink: 'angle' },
      { tex: String.raw`S_2=\tfrac F2\quad\text{(Zug)}`, ink: 'point' },
    ]);
  }
  if (step === 5) {
    // senkrechte Komponente von S3
    const o = ease(seg(t, 0.1, 0.4));
    const p = CUTS.S3, d = unit(sub(rp('C'), rp('D')));
    const l = Math.abs(S[2]) * F_LEN;
    const tip = add(p, mul(d, l));
    sb.line('comp-v', p, [p[0], tip[1]], 'md-dim', o);
    sb.line('comp-h', [p[0], tip[1]], tip, 'md-guide', o);
    sb.label('lcomp', [p[0] - 5, (p[1] + tip[1]) / 2 + 4], String.raw`\tfrac{S_3}{\sqrt2}`, 'angle', 'r', o);
    eq([
      { tex: String.raw`\sum Y:\ \ \tfrac F2 \;-\; \tfrac{S_3}{\sqrt2} = 0`, ink: 'angle' },
      { tex: String.raw`S_3=\tfrac{F}{\sqrt2}\approx ${num(S[2])}\,F\quad\text{(Zug)}`, ink: 'point' },
    ]);
  }
  return sb.finish({ step });
}
