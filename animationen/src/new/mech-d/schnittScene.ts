/** Schnittmethode: freigeschnittener Teil mit N, Q_y, M_z und die Verläufe darunter. */
import { add, builder, mul, num, DEG, type MInk, type P2, type Scene } from './kit';
import { beyond, cantilever, simple, stations, type Load } from './beam';
import { pinSupport, rollerSupport } from './trussDraw';

export const SCH_H = 380;
export const X0 = 56, X1 = 326;
const YB = 86;
export const X = (x: number) => X0 + (X1 - X0) * x;
export const BASE = { N: 188, Q: 258, M: 340 };
const AMP = 24;

export type CaseId = 'schraeg' | 'gleich' | 'krag';
export type Side = 'links' | 'rechts';
/** F = q L = 1, L = 1. */
export const A_LOAD = 0.6, FX = 0.5, FY = Math.sqrt(3) / 2, S_PULL = 0.5;

export const LOADS: Record<CaseId, Load[]> = {
  schraeg: simple([{ kind: 'F', x: A_LOAD, fx: FX, fy: -FY }]).all,
  gleich: simple([{ kind: 'q', x0: 0, x1: 1, q0: -1, q1: -1 }]).all,
  krag: cantilever([{ kind: 'F', x: 0, fx: -S_PULL, fy: -1 }]).all,
};

export const curves = (id: CaseId) => stations(LOADS[id]).map((x) => ({ x, ...beyond(LOADS[id], x) }));
const MAX: Record<CaseId, { N: number; Q: number; M: number }> = Object.fromEntries((['schraeg', 'gleich', 'krag'] as const).map((id) => {
  const c = curves(id), m = (f: (p: { N: number; Q: number; M: number }) => number) => Math.max(...c.map((p) => Math.abs(f(p))), 1e-9);
  return [id, { N: m((p) => p.N), Q: m((p) => p.Q), M: m((p) => p.M) }];
})) as never;

const UNIT: Record<CaseId, { N: string; Q: string; M: string }> = {
  schraeg: { N: 'F', Q: 'F', M: 'FL' },
  gleich: { N: 'qL', Q: 'qL', M: 'qL^2' },
  krag: { N: 'F', Q: 'F', M: 'FL' },
};
export const valueTex = (id: CaseId, k: 'N' | 'Q' | 'M', v: number) =>
  Math.abs(v) < 0.0005 ? '0' : `${v > 0 ? '+' : ''}${num(v, k === 'M' ? 3 : 2)}\\,${UNIT[id][k]}`;

export function schnittScene(id: CaseId, side: Side, x: number): Scene {
  const sb = builder(SCH_H);
  const cx = X(x), s = side === 'links' ? 1 : -1;
  const kept = (xx: number) => (side === 'links' ? xx <= x + 1e-9 : xx >= x - 1e-9);
  const op = (xx: number) => (kept(xx) ? 1 : 0.22);
  const bar = (key: string, a: number, b: number, o: number) => sb.polygon(key, [[X(a), YB - 5], [X(b), YB - 5], [X(b), YB + 5], [X(a), YB + 5]], 'md-beam', o);
  bar('beamL', 0, x, op(0));
  bar('beamR', x, 1, op(1));

  // Achsenkreuz
  sb.arrow('ex', [12, 26], [38, 26], 'md-axis', { head: 7 });
  sb.arrow('ey', [12, 26], [12, 3], 'md-axis', { head: 7 });
  sb.label('lex', [38, 36], String.raw`\v e_x`, 'muted');
  sb.label('ley', [25, 8], String.raw`\v e_y`, 'muted');

  const react = (key: string, a: P2, b: P2, tex: string, at: P2, o: number) => {
    sb.arrow(key, a, b, 'md-f thin', { head: 8, o });
    sb.label(`l${key}`, at, tex, 'force', 'c', o > 0.5 ? 1 : 0);
  };

  // Lager, Lasten, Lagerkräfte
  if (id !== 'krag') {
    pinSupport(sb, 'A', [X0, YB + 5], op(0));
    rollerSupport(sb, 'B', [X1, YB + 5], op(1));
    const Ay = id === 'schraeg' ? FY * (1 - A_LOAD) : 0.5, By = id === 'schraeg' ? FY * A_LOAD : 0.5;
    react('Ay', [X0, YB + 36 + 40 * Ay], [X0, YB + 28], 'A_y', [X0 + 14, YB + 42], op(0));
    react('By', [X1, YB + 36 + 40 * By], [X1, YB + 28], 'B_y', [X1 + 15, YB + 42], op(1));
    if (id === 'schraeg') react('Ax', [X0 - 8, YB + 5], [X0 - 34, YB + 5], 'A_x', [X0 - 34, YB - 8], op(0));
  } else {
    sb.ground('wall', [X1, YB - 26], [X1, YB + 26], [1, 0], op(1));
    react('Ex', [X1 + 12, YB], [X1 + 40, YB], 'E_x', [X1 + 52, YB], op(1));
    react('Ey', [X1 - 4, YB + 46], [X1 - 4, YB + 8], 'E_y', [X1 + 11, YB + 40], op(1));
    sb.arc('ME', [X1, YB], 24, 75 * DEG, 15 * DEG, 'md-m', { headCls: 'md-m-head', o: op(1) });
    sb.label('lME', [X1 + 30, YB - 30], 'M_E', 'z', 'c', op(1) > 0.5 ? 1 : 0);
  }
  if (id === 'schraeg') {
    const tip: P2 = [X(A_LOAD), YB - 6], u: P2 = [FX, FY];
    const tail = add(tip, mul(u, -48));
    sb.arrow('F', tail, tip, 'md-f', { head: 10, o: op(A_LOAD) });
    sb.label('lF', add(tail, [-9, 0]), String.raw`\v F`, 'force', 'c', op(A_LOAD) > 0.5 ? 1 : 0);
  }
  if (id === 'gleich') {
    for (let i = 0; i < 12; i++) {
      const xx = (i + 0.5) / 12;
      sb.arrow(`q${i}`, [X(xx), YB - 33], [X(xx), YB - 6], 'md-load', { head: 7, o: op(xx) });
    }
    sb.line('qtopL', [X(0.04), YB - 33], [X(x), YB - 33], 'md-load', op(0));
    sb.line('qtopR', [X(x), YB - 33], [X(0.96), YB - 33], 'md-load', op(1));
    sb.label('lq', [X(side === 'links' ? Math.min(x, 0.5) / 2 : (1 + Math.max(x, 0.5)) / 2), YB - 44], 'q', 'force');
  }
  if (id === 'krag') {
    sb.arrow('F', [X0, YB - 52], [X0, YB - 7], 'md-f', { head: 10, o: op(0) });
    sb.label('lF', [X0 + 12, YB - 46], String.raw`\v F`, 'force', 'c', op(0) > 0.5 ? 1 : 0);
    sb.arrow('S', [X0 - 2, YB], [X0 - 38, YB], 'md-f', { head: 10, o: op(0) });
    sb.label('lS', [X0 - 34, YB - 13], String.raw`\v S`, 'force', 'c', op(0) > 0.5 ? 1 : 0);
  }

  // Schnitt
  sb.line('cut', [cx, YB - 26], [cx, BASE.M + 32], 'md-cut');
  // Schnittgrössen, positiv angetragen
  sb.arc('M', [cx, YB], 27, side === 'links' ? -68 * DEG : 248 * DEG, side === 'links' ? 62 * DEG : 118 * DEG, 'md-m', { headCls: 'md-m-head' });
  sb.arrow('N', [cx + s, YB], [cx + s * 46, YB], 'md-n', { head: 10 });
  sb.arrow('Q', [cx + s * 6, YB], [cx + s * 6, YB - s * 40], 'md-q', { head: 10 });
  sb.label('lN', [cx + s * 54, YB - s * 11], 'N', 'x');
  sb.label('lQ', [cx + s * 18, YB - s * 44], 'Q_y', 'y');
  sb.label('lM', [cx + s * 27, YB + s * 31], 'M_z', 'z');

  // Verläufe
  const c = curves(id), here = beyond(LOADS[id], x);
  const NAME = { N: 'N', Q: 'Q_y', M: 'M_z' }, CLS = { N: 'n', Q: 'q', M: 'm' } as const, INK: Record<'N' | 'Q' | 'M', MInk> = { N: 'x', Q: 'y', M: 'z' };
  for (const k of ['N', 'Q', 'M'] as const) {
    const y0 = BASE[k], sc = AMP / MAX[id][k];
    const pt = (p: { x: number; N: number; Q: number; M: number }): P2 => [X(p.x), y0 - p[k] * sc];
    sb.line(`base${k}`, [X0, y0], [X1, y0], 'md-axis');
    const upto = [...c.filter((p) => p.x < x), { x, ...here }];
    sb.polygon(`area${k}`, [[X0, y0], ...upto.map(pt), [cx, y0]], `md-area-${CLS[k]}`);
    sb.poly(`full${k}`, c.map(pt), `md-c${CLS[k]} faint`);
    sb.poly(`c${k}`, upto.map(pt), `md-c${CLS[k]}`);
    const now: P2 = [cx, y0 - here[k] * sc];
    sb.circle(`dot${k}`, now, 4, `md-dot-${CLS[k]}`);
    sb.label(`n${k}`, [X0 - 22, y0], NAME[k], INK[k]);
    const right = x < 0.62;
    sb.label(`v${k}`, [cx + (right ? 8 : -8), here[k] < -0.0005 ? Math.min(now[1] + 13, y0 + 34) : Math.max(now[1] - 11, y0 - 34)], valueTex(id, k, here[k]), INK[k], right ? 'l' : 'r');
  }
  return sb.finish({ N: here.N, Q: here.Q, M: here.M });
}
