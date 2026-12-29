/**
 * Balkenelement der Länge dx: Q' = −q, M' = −Q.
 * 0 Balken mit Streckenlast · 1 Element herausgeschnitten · 2 Kräfte · 3 Momente · 4 Folgen
 */
import { ease, seg } from '../../viz/anim/geometry';
import { DEG, add, builder, type P2, type Scene } from './kit';
import { pinSupport, rollerSupport } from './trussDraw';

export const EL_H = 318;
const YC = 172, XL = 140, XR = 260, HH = 20;
/** Lastintensität (gezeichnete Pfeillänge) über dem Balken, 0 ≤ u ≤ 1. */
const qLen = (u: number) => 16 + 16 * Math.sin(Math.PI * u * 0.9 + 0.2);

export function elementScene(step: number, t: number): Scene {
  const sb = builder(EL_H);
  const axes = (o = 1) => {
    sb.arrow('ex', [20, 300], [48, 300], 'md-axis', { head: 7, o });
    sb.arrow('ey', [20, 300], [20, 274], 'md-axis', { head: 7, o });
    sb.label('lex', [58, 300], String.raw`\v e_x`, 'muted', 'c', o);
    sb.label('ley', [33, 276], String.raw`\v e_y`, 'muted', 'c', o);
  };
  if (step === 0) {
    axes();
    const a = 40, b = 360, y = 140;
    sb.polygon('beam', [[a, y - 9], [b, y - 9], [b, y + 9], [a, y + 9]], 'md-beam');
    const n = 17, tips: P2[] = [];
    for (let i = 0; i <= n; i++) {
      const x = a + ((b - a) * i) / n, l = qLen(i / n);
      sb.arrow(`q${i}`, [x, y + 10 + l], [x, y + 10], 'md-load', { head: 7 });
      tips.push([x, y + 10 + l]);
    }
    sb.poly('qtop', tips, 'md-load-line');
    sb.label('lq', [b - 34, y + 62], 'q_y(x)', 'force');
    const o = ease(seg(t, 0.3, 0.8)), x1 = 176, x2 = 214;
    sb.line('c1', [x1, y - 34], [x1, y + 62], 'md-cut', o);
    sb.line('c2', [x2, y - 34], [x2, y + 62], 'md-cut', o);
    sb.line('dim', [x1, y - 26], [x2, y - 26], 'md-dim', o);
    sb.label('ldx', [(x1 + x2) / 2, y - 39], String.raw`\mathrm dx`, 'angle', 'c', o);
    return sb.finish({ step });
  }
  if (step === 4) {
    // Gleichlast nach unten auf zwei Stützen: q → Q → M
    const a = 92, b = 350, W3 = b - a;
    const g = ease(seg(t, 0.15, 0.85));
    const xs = Array.from({ length: 61 }, (_, i) => i / 60).filter((u) => u <= g + 1e-9);
    const X = (u: number) => a + W3 * u;
    const yq = 92, yQ = 170, yM = 244;
    for (const [k, y] of [['q', yq], ['Q', yQ], ['M', yM]] as const) sb.line(`base${k}`, [a, y], [b, y], 'md-axis');
    for (let i = 0; i <= 10; i++) sb.arrow(`q${i}`, [X(i / 10), yq - 24], [X(i / 10), yq - 2], 'md-load', { head: 7 });
    sb.line('qtop', [a, yq - 24], [b, yq - 24], 'md-load-line');
    sb.label('nq', [52, yq - 12], 'q_y<0', 'force');
    pinSupport(sb, 'A', [a, yq]);
    rollerSupport(sb, 'B', [b, yq]);
    if (xs.length > 1) {
      sb.polygon('aQ', [[a, yQ], ...xs.map((u): P2 => [X(u), yQ - 56 * (u - 0.5)]), [X(xs[xs.length - 1]), yQ]], 'md-area-q');
      sb.poly('cQ', xs.map((u): P2 => [X(u), yQ - 56 * (u - 0.5)]), 'md-cq');
      sb.polygon('aM', [[a, yM], ...xs.map((u): P2 => [X(u), yM - 168 * u * (1 - u)]), [X(xs[xs.length - 1]), yM]], 'md-area-m');
      sb.poly('cM', xs.map((u): P2 => [X(u), yM - 168 * u * (1 - u)]), 'md-cm');
    }
    sb.label('nQ', [52, yQ], 'Q_y', 'y');
    sb.label('nM', [52, yM], 'M_z', 'z');
    const m = ease(seg(t, 0.75, 1));
    sb.line('zero', [X(0.5), yQ], [X(0.5), yM - 42], 'md-guide', m);
    sb.circle('z0', [X(0.5), yQ], 4, 'md-dot-q', m);
    sb.circle('zM', [X(0.5), yM - 42], 4, 'md-dot-m', m);
    sb.label('lz', [X(0.5) - 7, yQ - 13], 'Q_y=0', 'y', 'r', m);
    sb.label('lmax', [X(0.5) + 10, yM - 52], String.raw`M_z\ \text{extremal}`, 'z', 'l', m);
    sb.box('res', [200, 28], [{ tex: String.raw`Q_y'=-q_y,\qquad M_z'=-Q_y,\qquad M_z''=q_y` }], 'c', ease(seg(t, 0, 0.35)));
    sb.label('lex', [200, 288], String.raw`\text{Gleichlast nach unten auf zwei Stützen}`, 'muted');
    return sb.finish({ step });
  }

  // Element, stark vergrössert
  const o = step === 1 ? ease(seg(t, 0, 0.4)) : 1;
  const g = step === 1 ? ease(seg(t, 0.35, 0.9)) : 1;
  axes(o);
  sb.polygon('elem', [[XL, YC - HH], [XR, YC - HH], [XR, YC + HH], [XL, YC + HH]], 'md-beam', o);
  // Streckenlast
  for (let i = 0; i < 6; i++) {
    const x = XL + 12 + i * 19.2;
    sb.arrow(`q${i}`, [x, YC + HH + 30], [x, YC + HH + 1], 'md-load', { head: 7, grow: g });
  }
  sb.line('qtop', [XL + 12, YC + HH + 30], [XL + 108, YC + HH + 30], 'md-load-line', g);
  sb.label('lq', [200, YC + HH + 43], String.raw`q_y`, 'force', 'c', g > 0.9 ? 1 : 0);
  sb.line('d1', [XL, YC + HH + 8], [XL, YC + 92], 'md-guide', o);
  sb.line('d2', [XR, YC + HH + 8], [XR, YC + 92], 'md-guide', o);
  sb.line('dim', [XL, YC + 85], [XR, YC + 85], 'md-dim', o);
  sb.label('ldx', [200, YC + 99], String.raw`\mathrm dx`, 'angle', 'c', o);
  const s = (k: number) => (g > 0.9 ? k : 0);
  // linkes (negatives) Ufer: nach unten und im Uhrzeigersinn
  // Längen erfüllen das Gleichgewicht: links 74 = rechts 44 + Gleichlast 30 (dQ_y = -q_y dx)
  sb.arrow('QL', [XL - 7, YC - 2], [XL - 7, YC + 72], 'md-q', { head: 10, grow: g });
  sb.label('lQL', [XL - 14, YC + 66], 'Q_y', 'y', 'r', s(1));
  sb.arc('ML', [XL, YC], 36, 242 * DEG, 242 * DEG - 124 * DEG * g, 'md-m', { headCls: 'md-m-head' });
  sb.label('lML', [XL - 44, YC - 12], 'M_z', 'z', 'r', s(1));
  // rechtes (positives) Ufer: nach oben und gegen den Uhrzeigersinn
  sb.arrow('QR', [XR + 7, YC + 2], [XR + 7, YC - 42], 'md-q', { head: 10, grow: g });
  sb.label('lQR', [XR + 2, YC - 56], String.raw`Q_y+\mathrm dQ_y`, 'y', 'l', s(1));
  sb.arc('MR', [XR, YC], 36, -62 * DEG, -62 * DEG + 124 * DEG * g, 'md-m', { headCls: 'md-m-head' });
  sb.label('lMR', [XR + 42, YC + 14], String.raw`M_z+\mathrm dM_z`, 'z', 'l', s(1));

  const eq = (rows: { tex: string; ink?: 'y' | 'z' | 'force' | 'fg' }[]) => sb.box('eq', [200, 42], rows, 'c', ease(seg(t, 0.45, 0.85)));
  if (step === 1) eq([{ tex: String.raw`\text{ein Element der Länge }\mathrm dx` }, { tex: String.raw`\text{alle Grössen positiv angetragen}` }]);
  if (step === 2) eq([
    { tex: String.raw`\textstyle\sum Y:\ (Q_y+\mathrm dQ_y)-Q_y+q_y\,\mathrm dx=0` },
    { tex: String.raw`\Rightarrow\ \mathrm dQ_y=-q_y\,\mathrm dx`, ink: 'y' },
  ]);
  if (step === 3) {
    const c = ease(seg(t, 0.05, 0.35));
    const C: P2 = [XR, YC];
    sb.circle('C', C, 5, 'md-dot', c);
    sb.label('lC', add(C, [-13, -9]), 'C', 'point', 'c', c);
    // Hebelarme um C
    sb.line('a1', [XL - 7, YC], [XR, YC], 'md-arm', c);
    sb.arrow('res', [200, YC + HH + 30], [200, YC + HH], 'md-unk', { head: 9, o: c });
    eq([
      { tex: String.raw`\textstyle\sum M_C:\ \mathrm dM_z+Q_y\,\mathrm dx-q_y\,\mathrm dx\,\tfrac{\mathrm dx}{2}=0` },
      { tex: String.raw`\mathrm dx^2\ \text{ist viel kleiner:}\ \ \mathrm dM_z=-Q_y\,\mathrm dx`, ink: 'z' },
    ]);
  }
  return sb.finish({ step });
}
