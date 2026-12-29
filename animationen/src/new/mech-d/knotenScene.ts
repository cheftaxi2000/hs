/**
 * Knotengleichgewicht am Beispielfachwerk des Skripts (Last F in C). Schritte:
 * 0 Lagerkräfte · 1 Knoten A frei · 2 A gelöst · 3 Knoten D frei · 4 D gelöst · 5 Kontrolle in C · 6 Ergebnis
 */
import { ease, seg } from '../../viz/anim/geometry';
import { builder, lerp2, mid, add, mul, sub, unit, type MInk, type P2, type Scene } from './kit';
import { nodeForce, pinSupport, rollerSupport, toward } from './trussDraw';
import { SCRIPT_TRUSS, solveForces } from './truss';

export const KNOTEN_H = 310;
export const KNOTEN_SOL = solveForces(SCRIPT_TRUSS, { C: [0, -1] });
const A0: P2 = [80, 88], U = 60;
export const tp = (n: string): P2 => { const [x, y] = SCRIPT_TRUSS.nodes[n]; return [A0[0] + U * x, A0[1] - U * y]; };

/** Ab welchem Schritt die Kraft im Stab i (0-basiert) bekannt ist. */
const KNOWN_AT = [2, 2, 4, 5, 5, 4, 5];
const BAR_TEX = [
  String.raw`-\tfrac{F}{\sqrt2}`, String.raw`\tfrac F2`, String.raw`\tfrac{F}{\sqrt2}`, String.raw`\tfrac{F}{\sqrt2}`,
  String.raw`\tfrac F2`, String.raw`-F`, String.raw`-\tfrac{F}{\sqrt2}`,
];

/** Krafteck: Schritte (Richtung in Vielfachen von k, Bildschirm) eines Knotens. */
export interface Leg { key: string; v: P2; cls: string; tex: string; ink: MInk; off: P2 }
export const POLY: Record<'A' | 'D' | 'C', { start: P2; legs: Leg[] }> = {
  A: {
    start: [305, 270], legs: [
      { key: 'Ay', v: [0, -0.5], cls: 'md-f', tex: String.raw`A_y`, ink: 'force', off: [14, 0] },
      { key: 'S1', v: [-0.5, 0.5], cls: 'md-druckf', tex: 'S_1', ink: 'x', off: [-13, -8] },
      { key: 'S2', v: [0.5, 0], cls: 'md-zugf', tex: 'S_2', ink: 'point', off: [0, 13] },
    ],
  },
  D: {
    start: [280, 232], legs: [
      { key: 'S1', v: [0.5, -0.5], cls: 'md-druckf', tex: 'S_1', ink: 'x', off: [-13, -8] },
      { key: 'S3', v: [0.5, 0.5], cls: 'md-zugf', tex: 'S_3', ink: 'point', off: [13, -8] },
      { key: 'S6', v: [-1, 0], cls: 'md-druckf', tex: 'S_6', ink: 'x', off: [0, 14] },
    ],
  },
  C: {
    start: [305, 200], legs: [
      { key: 'F', v: [0, 1], cls: 'md-f', tex: String.raw`F`, ink: 'force', off: [-12, 0] },
      { key: 'S5', v: [0.5, 0], cls: 'md-zugf', tex: 'S_5', ink: 'point', off: [0, 13] },
      { key: 'S4', v: [0.5, -0.5], cls: 'md-zugf', tex: 'S_4', ink: 'point', off: [13, 8] },
      { key: 'S3', v: [-0.5, -0.5], cls: 'md-zugf', tex: 'S_3', ink: 'point', off: [13, -8] },
      { key: 'S2', v: [-0.5, 0], cls: 'md-zugf', tex: 'S_2', ink: 'point', off: [0, -13] },
    ],
  },
};
export const K = 76; // Länge von F im Krafteck

const NODE_C: P2 = [110, 232];
const L = 66; // Länge von F am freigeschnittenen Knoten

export function knotenScene(step: number, t: number): Scene {
  const sb = builder(KNOTEN_H);
  const S = KNOTEN_SOL.S;
  const node: 'A' | 'D' | 'C' | null = step === 1 || step === 2 ? 'A' : step === 3 || step === 4 ? 'D' : step === 5 ? 'C' : null;

  // Fachwerk
  pinSupport(sb, 'pA', tp('A'));
  rollerSupport(sb, 'pB', tp('B'));
  SCRIPT_TRUSS.bars.forEach(([p, q], i) => {
    const known = step > KNOWN_AT[i] || (step === KNOWN_AT[i] && t > 0.75);
    const cls = !known ? 'md-bar' : S[i] > 0 ? 'md-zug' : 'md-druck';
    sb.line(`bar${i + 1}`, tp(p), tp(q), cls);
  });
  if (node) sb.circle('halo', tp(node), 15, 'md-halo', ease(seg(t, 0, 0.35)) || (step === 2 || step === 4 ? 1 : 0));
  for (const n of ['A', 'B', 'C', 'D', 'E']) sb.circle(`n${n}`, tp(n), 4.5, 'md-node' + (node === n ? ' on' : ''));
  const nameOff: Record<string, P2> = { A: [-15, -5], B: [15, -5], C: [-11, 11], D: [-10, -12], E: [10, -12] };
  for (const n of Object.keys(nameOff)) sb.label(`name${n}`, add(tp(n), nameOff[n]), n, 'fg');
  // Stabnummern bzw. Stabkräfte am Fachwerk
  const numOff: P2[] = [[-9, -6], [0, -9], [9, -5], [-9, -5], [0, -9], [0, -9], [9, -6]];
  const valOff: P2[] = [[-20, -10], [0, 13], [-18, 8], [18, 8], [0, 13], [0, -13], [20, -10]];
  SCRIPT_TRUSS.bars.forEach(([p, q], i) => {
    const m = mid(tp(p), tp(q));
    if (step < 6) sb.label(`num${i + 1}`, add(m, numOff[i]), String(i + 1), 'muted');
    else sb.label(`val${i + 1}`, add(m, valOff[i]), BAR_TEX[i], S[i] > 0 ? 'point' : 'x', 'c', ease(seg(t, 0.1, 0.5)));
  });
  // Last und Lagerkräfte
  sb.arrow('F', add(tp('C'), [0, 6]), add(tp('C'), [0, 40]), 'md-f');
  sb.label('lF', add(tp('C'), [11, 33]), String.raw`\v F`, 'force');
  const reac = step === 0 ? ease(seg(t, 0.3, 0.8)) : 1;
  for (const n of ['A', 'B'] as const) {
    const base = add(tp(n), [0, 21]);
    sb.arrow(`R${n}`, add(base, [0, 28]), base, 'md-f', { grow: reac });
    sb.label(`lR${n}`, add(base, [n === 'A' ? -15 : 15, 17]), String.raw`\tfrac F2`, 'force', 'c', reac > 0.9 ? 1 : 0);
  }
  sb.line('sep', [12, 148], [388, 148], 'md-guide', step > 0 ? 1 : 0);

  if (step === 0) {
    const o = ease(seg(t, 0.5, 1));
    sb.box('eq0', [200, 215], [
      { tex: String.raw`\sum M_A:\ \ 4a\,B_y - 2a\,F = 0` },
      { tex: String.raw`B_y = \tfrac F2,\quad A_y = \tfrac F2,\quad A_x = 0`, ink: 'force' },
    ], 'c', o);
  }

  if (node) {
    const solved = step === 2 || step === 4 || step === 5;
    const appear = step === 1 || step === 3 ? ease(seg(t, 0.25, 0.85)) : 1;
    const P = NODE_C;
    sb.label('title', [P[0], 160], String.raw`\text{Knoten }${node}`, 'angle');
    // Kräfte am Knoten: [Schlüssel, Nachbar, Betrag/F, Stabindex]
    const forces: [string, string, number, number][] = node === 'A'
      ? [['S1', 'D', Math.abs(S[0]), 0], ['S2', 'C', Math.abs(S[1]), 1]]
      : node === 'D'
        ? [['S1', 'A', Math.abs(S[0]), 0], ['S3', 'C', Math.abs(S[2]), 2], ['S6', 'E', Math.abs(S[5]), 5]]
        : [['S2', 'A', Math.abs(S[1]), 1], ['S3', 'D', Math.abs(S[2]), 2], ['S4', 'E', Math.abs(S[3]), 3], ['S5', 'B', Math.abs(S[4]), 4]];
    for (const [key, other, mag, i] of forces) {
      const dir = toward(tp(node), tp(other));
      const knownBar = (key === 'S1' && node === 'D') || node === 'C' || (solved && (t > 0.6));
      const zug = S[i] > 0;
      // Stabstummel
      sb.line(`stub${key}`, P, add(P, mul(dir, 30)), 'md-bar faint');
      let l: number, tip: P2;
      if (knownBar) {
        l = Math.max(30, mag * L);
        nodeForce(sb, `f${key}`, P, zug ? dir : mul(dir, -1), l, zug ? 'md-zugf' : 'md-druckf', { push: !zug });
        tip = add(P, mul(dir, 7 + l));
      } else {
        l = 40;
        nodeForce(sb, `u${key}`, P, dir, l, 'md-unk dash', { grow: appear });
        tip = add(P, mul(dir, 7 + l));
      }
      const lp = add(tip, mul(dir, 11));
      sb.label(`l${key}`, lp, `S_${key.slice(1)}`, knownBar ? (zug ? 'point' : 'x') : 'fg', 'c', appear > 0.9 ? 1 : 0);
    }
    if (node === 'A') {
      const gA = step === 1 ? ease(seg(t, 0.1, 0.6)) : 1;
      sb.arrow('fAy', add(P, [0, 7 + 0.5 * L]), add(P, [0, 7]), 'md-f', { grow: gA });
      sb.label('lAy', add(P, [15, 30]), String.raw`A_y`, 'force', 'c', gA > 0.9 ? 1 : 0);
    }
    if (node === 'C') {
      sb.arrow('fF', add(P, [0, 7]), add(P, [0, 7 + L]), 'md-f');
      sb.label('lFn', add(P, [12, 58]), 'F', 'force');
    }
    sb.circle('bignode', P, 6, 'md-node on');

    // Krafteck
    const poly = POLY[node];
    sb.label('ktitle', [300, 160], String.raw`\text{Krafteck}`, 'muted');
    let q: P2 = poly.start;
    const knownLegs = 1; // die erste Kraft ist schon bekannt
    poly.legs.forEach((leg, j) => {
      const next: P2 = add(q, mul(leg.v, K));
      let g: number;
      if (j < knownLegs) g = step === 1 || step === 3 ? ease(seg(t, 0.4, 0.9)) : 1;
      else if (step === 1 || step === 3) g = 0;
      else if (node === 'C') g = ease(seg(t, 0.15 + 0.17 * (j - 1), 0.32 + 0.17 * (j - 1)));
      else g = ease(seg(t, 0.05 + 0.4 * (j - 1), 0.45 + 0.4 * (j - 1)));
      if (g > 0.01) {
        sb.arrow(`k${leg.key}`, q, next, leg.cls, { grow: g });
        sb.label(`kl${leg.key}`, add(mid(q, lerp2(q, next, g)), leg.off), leg.tex, leg.ink, 'c', g > 0.9 ? 1 : 0);
      }
      q = next;
    });
    sb.circle('kstart', poly.start, 3, 'md-dot-fg', step === 1 || step === 3 ? ease(seg(t, 0.4, 0.9)) : 1);
    if (step === 1 || step === 3) {
      // gesucht: die beiden Richtungen, die das Krafteck schliessen
      const tip = add(poly.start, mul(poly.legs[0].v, K));
      const second = add(tip, mul(poly.legs[1].v, K));
      const o = ease(seg(t, 0.7, 1));
      for (const [key, from, to] of [['d1', tip, second], ['d2', poly.start, second]] as const) {
        const d = unit(sub(to, from));
        sb.line(key, add(from, mul(d, -14)), add(to, mul(d, 14)), 'md-guide', o);
      }
    }
  }

  if (step === 6) {
    const o = ease(seg(t, 0.3, 0.8));
    sb.line('legz', [58, 188], [92, 188], 'md-zug', o);
    sb.label('tz', [100, 188], String.raw`\text{Zugstab, } S>0`, 'point', 'l', o);
    sb.line('legd', [232, 188], [266, 188], 'md-druck', o);
    sb.label('td', [274, 188], String.raw`\text{Druckstab, } S<0`, 'x', 'l', o);
    sb.box('res', [200, 250], [
      { tex: String.raw`S_1=S_7=-\tfrac{F}{\sqrt2},\qquad S_6=-F`, ink: 'x' },
      { tex: String.raw`S_2=S_5=\tfrac F2,\qquad S_3=S_4=\tfrac{F}{\sqrt2}`, ink: 'point' },
    ], 'c', o);
  }
  return sb.finish({ step });
}
