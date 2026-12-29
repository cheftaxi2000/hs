/** Last, Querkraft und Biegemoment untereinander; am Cursor die Tangente an M mit Steigung −Q. */
import { builder, num, type MInk, type P2, type Scene } from './kit';
import { beyond, qAt, simple, stations, type Load } from './beam';
import { pinSupport, rollerSupport } from './trussDraw';

export const VL_H = 360;
export const VX0 = 56, VX1 = 360;
const W3 = VX1 - VX0, X = (x: number) => VX0 + W3 * x;
const YB = 68, YQ = 172, YM = 302, AMP = 42;

export type LoadType = 'F' | 'q' | 'dreieck' | 'M';
/** F = 1, L = 1; alle verteilten Lasten haben die Resultierende F. */
export const M0 = 0.5, QLEN = 0.4;

export function loadsOf(type: LoadType, a: number): Load[] {
  if (type === 'F') return [{ kind: 'F', x: a, fx: 0, fy: -1 }];
  if (type === 'q') return [{ kind: 'q', x0: a, x1: a + QLEN, q0: -1 / QLEN, q1: -1 / QLEN }];
  if (type === 'dreieck') return [{ kind: 'q', x0: 0, x1: 1, q0: 0, q1: -2 }];
  return [{ kind: 'M', x: a, m: M0 }];
}
/** Erlaubter Bereich der Lastposition. */
export const RANGE: Record<LoadType, [number, number]> = { F: [0.1, 0.9], q: [0, 0.6], dreieck: [0, 0], M: [0.1, 0.9] };
/** Feste Massstäbe je Lastart, damit beim Verschieben nichts umskaliert. */
export const SCALE: Record<LoadType, { Q: number; M: number }> = {
  F: { Q: 0.9, M: 0.25 }, q: { Q: 0.8, M: 0.21 }, dreieck: { Q: 2 / 3, M: 0.13 }, M: { Q: 0.5, M: 0.5 },
};

/** Stellen mit Vorzeichenwechsel der Querkraft (auch Sprünge): dort ist M extremal. */
export function extrema(loads: Load[]): number[] {
  const s = simple(loads).all, xs = stations(s);
  const out: number[] = [];
  for (let i = 1; i < xs.length; i++) {
    const a = beyond(s, xs[i - 1]).Q, b = beyond(s, xs[i]).Q;
    if (a * b < 0 || (a !== 0 && Math.abs(b) < 1e-12)) out.push(xs[i - 1] + ((xs[i] - xs[i - 1]) * Math.abs(a)) / (Math.abs(a) + Math.abs(b)));
  }
  return out;
}

export function verlaufScene(type: LoadType, a: number, x: number): Scene {
  const sb = builder(VL_H);
  const r = simple(loadsOf(type, a)), all = r.all;
  const sQ = AMP / SCALE[type].Q, sM = AMP / SCALE[type].M;
  const here = beyond(all, x), cx = X(x);

  // Achsenkreuz
  sb.arrow('ex', [12, 26], [38, 26], 'md-axis', { head: 7 });
  sb.arrow('ey', [12, 26], [12, 3], 'md-axis', { head: 7 });
  sb.label('lex', [38, 36], String.raw`\v e_x`, 'muted');
  sb.label('ley', [25, 8], String.raw`\v e_y`, 'muted');

  // Balken und Last
  sb.polygon('beam', [[X(0), YB - 4], [X(1), YB - 4], [X(1), YB + 4], [X(0), YB + 4]], 'md-beam');
  pinSupport(sb, 'A', [X(0), YB + 4]);
  rollerSupport(sb, 'B', [X(1), YB + 4]);
  if (type === 'F') {
    sb.arrow('F', [X(a), YB - 50], [X(a), YB - 5], 'md-f', { head: 11 });
    sb.label('lF', [X(a) + 12, YB - 42], 'F', 'force');
  }
  if (type === 'q' || type === 'dreieck') {
    const l = loadsOf(type, a)[0] as Extract<Load, { kind: 'q' }>;
    const h = (u: number) => (type === 'q' ? 26 : 42 * u);
    const n = type === 'q' ? 8 : 15, tops: P2[] = [];
    for (let i = 0; i <= n; i++) {
      const u = i / n, xx = l.x0 + (l.x1 - l.x0) * u;
      tops.push([X(xx), YB - 5 - h(u)]);
      if (h(u) > 7) sb.arrow(`q${i}`, [X(xx), YB - 5 - h(u)], [X(xx), YB - 5], 'md-load', { head: 7 });
    }
    sb.poly('qtop', tops, 'md-load-line');
    sb.label('lq', type === 'q' ? [X(a + QLEN / 2), YB - 44] : [X(0.72), YB - 52], 'q_y', 'force');
  }
  if (type === 'M') {
    sb.arc('M0', [X(a), YB], 22, -0.4, Math.PI + 0.4, 'md-m', { headCls: 'md-m-head' });
    sb.label('lM0', [X(a), YB - 36], 'M_0', 'z');
    sb.circle('M0p', [X(a), YB], 3, 'md-dot-m');
  }

  // Verläufe
  const xs = stations(all);
  const pts = xs.map((u) => ({ u, ...beyond(all, u) }));
  const Qp = pts.map((p): P2 => [X(p.u), YQ - p.Q * sQ]), Mp = pts.map((p): P2 => [X(p.u), YM - p.M * sM]);
  const upto = [...pts.filter((p) => p.u < x), { u: x, ...here }];
  sb.polygon('areaQ', [[X(0), YQ], ...upto.map((p): P2 => [X(p.u), YQ - p.Q * sQ]), [cx, YQ]], 'md-area-q');
  sb.line('baseQ', [X(0), YQ], [X(1), YQ], 'md-axis');
  sb.line('baseM', [X(0), YM], [X(1), YM], 'md-axis');
  sb.poly('cQ', [[X(0), YQ], ...Qp, [X(1), YQ]], 'md-cq');
  sb.polygon('areaM', [[X(0), YM], ...Mp, [X(1), YM]], 'md-area-m');
  sb.poly('cM', Mp, 'md-cm');
  sb.label('nQ', [26, YQ], 'Q_y', 'y');
  sb.label('nM', [26, YM], 'M_z', 'z');

  // Extrema
  extrema(loadsOf(type, a)).forEach((e, i) => {
    const m = beyond(all, e).M;
    sb.line(`ex${i}`, [X(e), YQ], [X(e), YM - m * sM], 'md-guide');
    sb.circle(`exq${i}`, [X(e), YQ], 3.5, 'md-dot-fg');
    sb.circle(`exm${i}`, [X(e), YM - m * sM], 3.5, 'md-dot-fg');
  });

  // Cursor und Tangente
  sb.line('cursor', [cx, YB + 8], [cx, YM + AMP + 6], 'md-cut');
  const yM = YM - here.M * sM, slope = (here.Q * sM) / W3; // dy/dx im Bild
  const dx = 34 / Math.hypot(1, slope);
  sb.line('tan', [cx - dx, yM - slope * dx], [cx + dx, yM + slope * dx], 'md-tangent');
  sb.circle('dotQ', [cx, YQ - here.Q * sQ], 4.5, 'md-dot-q');
  sb.circle('dotM', [cx, yM], 4.5, 'md-dot-m');
  sb.label('lx', [cx, YM + AMP + 16], 'x', 'angle');

  const val = (v: number, d: number) => (Math.abs(v) < 0.5 * 10 ** -d ? '0' : `${v > 0 ? '+' : ''}${num(v, d)}`);
  const right = x < 0.68;
  const tag = (key: string, y: number, tex: string, ink: MInk) => sb.label(key, [cx + (right ? 9 : -9), y], tex, ink, right ? 'l' : 'r');
  tag('vQ', YQ - here.Q * sQ + (here.Q < 0 ? 14 : -12), `${val(here.Q, 2)}\\,F`, 'y');
  // Momentenwert über bzw. unter die Kurve, auf die Seite mit dem freien Platz
  const neg = here.M < -0.0005;
  const left = x > 0.82 || (x > 0.2 && (neg ? here.Q > 0 : here.Q < 0));
  const yv = neg ? Math.min(yM + 16, YM + AMP + 4) : Math.max(yM - 16, YM - AMP - 14);
  sb.label('vM', [cx + (left ? -9 : 9), yv], `${val(here.M, 3)}\\,FL`, 'z', left ? 'r' : 'l');
  return sb.finish({ Q: here.Q, M: here.M, q: qAt(all, x), Ay: r.Ay, By: r.By });
}
