/** Interaktiver Brückenträger: Zug, Druck und Nullstäbe für eine wählbare Knotenlast. */
import { add, builder, mid, mul, num, type P2, type Scene } from './kit';
import { pinSupport, rollerSupport } from './trussDraw';
import { BRIDGE, loadVector, nullBars, solveForces } from './truss';

export const STAB_H = 258;
const U = 74, A0: P2 = [52, 160];
export const bp = (n: string): P2 => { const [x, y] = BRIDGE.nodes[n]; return [A0[0] + U * x, A0[1] - U * y]; };
export const LOAD_NODES = ['F', 'G', 'H', 'C', 'D', 'E'] as const;

/** Lage der Zahl je Stab: Anteil längs des Stabs und Versatz. */
const LABELS: { s: number; off: P2; anchor?: 'l' | 'r' }[] = [
  { s: 0.5, off: [0, 13] }, { s: 0.5, off: [0, 13] }, { s: 0.5, off: [0, 13] }, { s: 0.5, off: [0, 13] },
  { s: 0.5, off: [-8, -6], anchor: 'r' }, { s: 0.4, off: [0, -12] }, { s: 0.6, off: [0, -12] }, { s: 0.5, off: [8, -6], anchor: 'l' },
  { s: 0.5, off: [-5, 6], anchor: 'r' }, { s: 0.6, off: [4, 0], anchor: 'l' }, { s: 0.5, off: [5, 6], anchor: 'l' },
  { s: 0.34, off: [5, -5], anchor: 'l' }, { s: 0.34, off: [-5, -5], anchor: 'r' },
];

export function stabSolution(node: string, deg: number) {
  const loads = { [node]: loadVector(deg) };
  return { loads, ...solveForces(BRIDGE, loads), rules: nullBars(BRIDGE, loads) };
}

export function stabScene(node: string, deg: number): Scene {
  const sb = builder(STAB_H);
  const { S, R } = stabSolution(node, deg);
  pinSupport(sb, 'pA', bp('A'));
  rollerSupport(sb, 'pB', bp('B'));
  const max = Math.max(...S.map(Math.abs), 1e-9);
  BRIDGE.bars.forEach(([p, q], i) => {
    const zero = Math.abs(S[i]) < 1e-9;
    const w = Math.min(4, Math.floor((Math.abs(S[i]) / max) * 4.999));
    sb.line(`bar${i}`, bp(p), bp(q), zero ? 'md-null' : `${S[i] > 0 ? 'md-zug' : 'md-druck'} md-w${w}`);
    const L = LABELS[i];
    const P = bp(p), Q = bp(q);
    const at = add(add(P, mul([Q[0] - P[0], Q[1] - P[1]], L.s)), L.off);
    sb.label(`v${i}`, L.s === 0.5 ? add(mid(P, Q), L.off) : at, zero ? '0' : num(S[i]), zero ? 'muted' : S[i] > 0 ? 'point' : 'x', L.anchor ?? 'c');
  });
  for (const n of Object.keys(BRIDGE.nodes)) sb.circle(`n${n}`, bp(n), 4.5, 'md-node' + (n === node ? ' on' : ''));
  const off: Record<string, P2> = { A: [-14, -4], B: [14, -4], C: [-9, -10], D: [-7, -18], E: [9, -10], F: [-10, -10], G: [-10, -11], H: [10, -10] };
  for (const n of Object.keys(off)) if (n !== node) sb.label(`name${n}`, add(bp(n), off[n]), n, 'fg');

  // Last: obere Knoten werden gedrückt (Pfeil endet am Knoten), untere gezogen (Pfeil hängt am Knoten)
  const [fx, fy] = loadVector(deg);
  const d: P2 = [fx, -fy];
  const upper = bp(node)[1] < A0[1] - 1;
  const l = 44, P = bp(node);
  const from = upper ? add(P, mul(d, -(l + 6))) : add(P, mul(d, 6));
  sb.arrow('F', from, add(from, mul(d, l)), 'md-f');
  const tip = upper ? from : add(from, mul(d, l));
  sb.label('lF', add(tip, [13, upper ? 4 : -2]), String.raw`\v F`, 'force');
  sb.label('nameLoad', add(P, upper ? [node === 'H' ? 12 : -12, -12] : off[node]), node, 'angle');

  // Lagerkräfte (Beträge in F; Pfeil in wirklicher Richtung)
  const k = 40;
  const react = (key: string, base: P2, v: number, tex: string) => {
    if (Math.abs(v) < 1e-9) return;
    const h = Math.max(12, Math.abs(v) * k);
    const a: P2 = v > 0 ? [base[0], base[1] + h] : base;
    const b: P2 = v > 0 ? base : [base[0], base[1] + h];
    sb.arrow(key, a, b, 'md-f');
    sb.label(`l${key}`, [base[0], base[1] + h + 12], `${tex}=${num(v)}`, 'force');
  };
  react('Ay', add(bp('A'), [0, 24]), R.Ay, 'A_y');
  react('By', add(bp('B'), [0, 26]), R.By, 'B_y');
  if (Math.abs(R.Ax) > 1e-9) {
    const P0 = bp('A'), h = Math.max(12, Math.abs(R.Ax) * k);
    const a: P2 = R.Ax > 0 ? [P0[0] - 6 - h, P0[1] + 8] : [P0[0] - 6, P0[1] + 8];
    const b: P2 = R.Ax > 0 ? [P0[0] - 6, P0[1] + 8] : [P0[0] - 6 - h, P0[1] + 8];
    sb.arrow('Ax', [a[0] - 4, a[1]], [b[0] - 4, b[1]], 'md-f');
    sb.label('lAx', [P0[0] + 92, P0[1] + 82], `A_x=${num(R.Ax)}`, 'force');
  }
  return sb.finish({ zero: S.filter((v) => Math.abs(v) < 1e-9).length });
}
