/**
 * Three figures of chapter 6 that the figure library did not have: moving a force to another point (couple),
 * three forces in equilibrium, and the reduction of a plane group to one single force.
 * Pure functions: numbers and scenes (viewBox units, y down). Tested in neu.test.ts.
 */
import type { P2 } from '../../viz/anim/geometry';
import type { Ink, Scene } from '../../viz/anim/scene';
import { makeScene } from '../../viz/force/K7Svg';
import { FORCE, OMEGA, appear, draw, num } from '../../viz/force/k7Draw';

const t = String.raw;
export const W = 420, H = 300;
const BLUE: Ink = 'x';
const kit = (w = W, h = H) => { const sb = makeScene(w, h); return { sb, ...draw(sb) }; };

/** Force in the plane (math coordinates, y up) with its point of application. */
export interface F2 { at: P2; f: P2 }
/** Resultant and moment about `o` of a plane group (counter-clockwise positive). */
export function reduce(group: F2[], o: P2 = [0, 0]): { R: P2; M: number } {
  const R: P2 = [group.reduce((s, g) => s + g.f[0], 0), group.reduce((s, g) => s + g.f[1], 0)];
  const M = group.reduce((s, g) => s + (g.at[0] - o[0]) * g.f[1] - (g.at[1] - o[1]) * g.f[0], 0);
  return { R, M };
}

/* ------------------------------------------------------------------ 1. moving a force: A → B */

export const SHIFT = { d: 0.4, F: 50 };
/** The group {A | F̲} and the group {B | F̲} + couple have the same R̲ and M̲; here A = (0, 0), B = (d, 0), F̲ upwards. */
export const shiftNumbers = () => {
  const a: F2[] = [{ at: [0, 0], f: [0, SHIFT.F] }];
  const B: P2 = [SHIFT.d, 0];
  return { original: reduce(a, B), M: -SHIFT.d * SHIFT.F };
};

export const SHIFT_STEPS = 4;
/** 0 = F̲ at A; 1 = add the null group {F̲, −F̲} at B; 2 = F̲ at A and −F̲ at B are a couple; 3 = result: F̲ at B and M. */
export function shiftScene(step: number, tt: number): Scene {
  const { sb, S, arrow, spin } = kit(W, 290);
  const A: P2 = [105, 150], B: P2 = [305, 150], L = 78;
  const p = (k: number) => appear(step, k, tt, 0, 0.7);
  S('body', 'polygon', 'k7-body', Array.from({ length: 48 }, (_, i) => {
    const a = (i / 48) * 2 * Math.PI;
    return [205 + 165 * Math.cos(a) * (1 + 0.05 * Math.sin(3 * a)), 150 + 88 * Math.sin(a) * (1 + 0.06 * Math.cos(2 * a))] as P2;
  }));
  S('lineA', 'line', 'st-line', [[A[0], 34], [A[0], 244]], 0.55);
  S('lineB', 'line', 'st-line', [[B[0], 34], [B[0], 244]], p(1) * 0.55);

  // the original force at A: it becomes one half of the couple (blue), then it is replaced by the moment
  const pair = p(2), gone = p(3);
  arrow('FA', 'k7-force', A, [A[0], A[1] - L], (1 - pair), 11);
  arrow('FAc', 'st-blue', A, [A[0], A[1] - L], pair * (1 - 0.82 * gone), 11);
  sb.label('FAl', [A[0] - 9, A[1] - L + 8], t`\v F`, pair > 0.5 ? BLUE : FORCE, 1 - 0.75 * gone, 'r');
  // the null group at B
  const n = p(1);
  arrow('FB', 'k7-force', B, [B[0], B[1] - L], n, 11);
  sb.label('FBl', [B[0] + 9, B[1] - L + 8], t`\v F`, FORCE, n, 'l');
  arrow('mFB', 'k7-force', B, [B[0], B[1] + L], n * (1 - pair), 11);
  arrow('mFBc', 'st-blue', B, [B[0], B[1] + L], pair * (1 - 0.82 * gone), 11);
  sb.label('mFBl', [B[0] + 9, B[1] + L - 8], t`-\v F`, pair > 0.5 ? BLUE : FORCE, n * (1 - 0.75 * gone), 'l');

  // the distance of the two lines of action
  S('dim', 'line', 'st-lever', [[A[0], 252], [B[0], 252]], pair);
  S('dimA', 'line', 'st-lever', [[A[0], 246], [A[0], 258]], pair);
  S('dimB', 'line', 'st-lever', [[B[0], 246], [B[0], 258]], pair);
  sb.label('dl', [(A[0] + B[0]) / 2, 242], t`d`, 'z', pair, 'c');

  // the couple as a moment (clockwise: left up, right down)
  if (gone > 0.01) spin('M', 'k7-om', [(A[0] + B[0]) / 2, A[1]], 26, gone, false);
  sb.label('Ml', [(A[0] + B[0]) / 2, A[1] - 42], t`M = d\,F`, OMEGA, gone, 'c');

  S('A', 'circle', 'st-pt', [A], 1, 4.5);
  S('B', 'circle', 'st-pt', [B], 1, 4.5);
  sb.label('Al', [A[0] - 10, A[1] + 12], 'A', 'muted', 1, 'r');
  sb.label('Bl', [B[0] - 10, B[1] + 12], 'B', 'muted', 1, 'r');

  const lines = [
    t`\{A\,|\,\v F\}`,
    t`\{B\,|\,\v F\},\ \{B\,|\,{-\v F}\}:\quad \v R = \v 0,\ \v M = \v 0`,
    t`\text{Kräftepaar:}\quad M = d\,F = ${num(SHIFT.d, 2, true)}\,\mathrm{m}\cdot ${num(SHIFT.F, 0, true)}\,\mathrm{N} = ${num(SHIFT.d * SHIFT.F, 0, true)}\,\mathrm{N\,m}`,
    t`\{A\,|\,\v F\}\ \sim\ \{B\,|\,\v F\} + \v M_B,\quad \v M_B = \v{BA}\times\v F`,
  ];
  sb.label('line', [W / 2, 276], lines[Math.min(step, 3)], step === 3 ? 'z' : 'fg', 1, 'c');
  return sb.finish({ step });
}

/* ------------------------------------------------------------------ 2. three forces in equilibrium */

export const BEAM = { L: 4, G: 100 };
/**
 * Beam of length L, pin support at A = (0, 0), rope at B = (L, 0) under the angle beta to the horizontal (up and to the left),
 * weight G at distance c from A. Moments about A give the rope force; the forces give the support force.
 * Q is the point where the lines of action of G and S meet.
 */
export function threeForces(c: number, beta: number) {
  const { L, G } = BEAM;
  const S = (G * c) / (L * Math.sin(beta));
  const Sv: P2 = [-S * Math.cos(beta), S * Math.sin(beta)];
  const Av: P2 = [-Sv[0], G - Sv[1]];
  const Q: P2 = [c, (L - c) * Math.tan(beta)];
  return { S, Sv, A: Math.hypot(Av[0], Av[1]), Av, G, Gv: [0, -G] as P2, Q };
}

export const TF = { k: 46, A: [34, 228] as P2, kf: 0.56, P0: [398, 74] as P2 };
export function threeScene(c: number, beta: number): Scene {
  const { sb, S, arrow } = kit();
  const n = threeForces(c, beta), { L } = BEAM, { k, kf } = TF;
  const px = (x: number, y: number): P2 => [TF.A[0] + k * x, TF.A[1] - k * y];
  const A = px(0, 0), B = px(L, 0), C = px(c, 0), Q = px(n.Q[0], n.Q[1]);
  const tip = (p: P2, f: P2): P2 => [p[0] + kf * f[0], p[1] - kf * f[1]];
  // lines of action through Q
  const ext = (p: P2, q: P2, e: number): P2 => { const l = Math.hypot(q[0] - p[0], q[1] - p[1]) || 1; return [q[0] + (e * (q[0] - p[0])) / l, q[1] + (e * (q[1] - p[1])) / l]; };
  S('lG', 'line', 'st-line', [[C[0], 290], ext(C, Q, 14)]);
  S('lS', 'line', 'st-line', [B, ext(B, Q, 22)]);
  S('lA', 'line', 'st-line', [A, ext(A, Q, 22)]);
  // the rope: from B up to a fixing at the border of the figure
  const u: P2 = [-Math.cos(beta), -Math.sin(beta)], len = Math.min((B[0] - 16) / -u[0], (B[1] - 16) / -u[1]);
  const E: P2 = [B[0] + len * u[0], B[1] + len * u[1]], q: P2 = [-u[1], u[0]];
  S('rope', 'line', 'k7-axis', [B, E]);
  S('fix', 'line', 'st-wall', [[E[0] - 11 * q[0], E[1] - 11 * q[1]], [E[0] + 11 * q[0], E[1] + 11 * q[1]]]);
  // support, beam
  S('sup', 'polygon', 'st-support', [A, [A[0] - 13, A[1] + 20], [A[0] + 13, A[1] + 20]]);
  S('beam', 'line', 'st-link', [A, B]);
  arrow('G', 'k7-force', C, tip(C, n.Gv), 1, 11);
  const St = tip(B, n.Sv), At = tip(A, n.Av);
  arrow('S', 'k7-force', B, St, 1, 11);
  arrow('A', 'st-blue', A, At, 1, 11);
  S('Ap', 'circle', 'st-pt', [A], 1, 4.5);
  S('Bp', 'circle', 'st-pt', [B], 1, 4.5);
  S('Cp', 'circle', 'st-pt', [C], 1, 3.6);
  S('Qp', 'circle', 'st-pin', [Q], 1, 4.5);
  sb.label('Al', [A[0] - 10, A[1] - 4], 'A', 'muted', 1, 'r');
  sb.label('Bl', [B[0] + 10, B[1] + 6], 'B', 'muted', 1, 'l');
  sb.label('Ql', [Q[0] - 7, Q[1] - 11], 'Q', 'fg', 1, 'r');
  const tip2 = tip(C, n.Gv);
  sb.label('Gl', [tip2[0] + 9, tip2[1] - 8], t`\v G`, FORCE, 1, 'l');
  // force names beside the middle of their arrows, so that they stay clear of Q at every slider position
  sb.label('Sl', [(B[0] + St[0]) / 2 + 9 * Math.sin(beta), (B[1] + St[1]) / 2 - 16 * Math.cos(beta)], t`\v S`, FORCE, 1, 'l');
  sb.label('Fal', [(A[0] + At[0]) / 2 - (9 * n.Av[1]) / n.A, (A[1] + At[1]) / 2 - (18 * n.Av[0]) / n.A], t`\v F_A`, BLUE, 1, 'r');

  // the closed force triangle: G, then S, then F_A back to the start
  const P0 = TF.P0, P1 = tip(P0, n.Gv), P2p = tip(P1, n.Sv);
  arrow('tG', 'k7-force', P0, P1, 1, 10);
  arrow('tS', 'k7-force', P1, P2p, 1, 10);
  arrow('tA', 'st-blue', P2p, P0, 1, 10);
  sb.label('tGl', [P0[0] + 7, (P0[1] + P1[1]) / 2], t`\v G`, FORCE, 1, 'l');
  sb.label('tSl', [(P1[0] + P2p[0]) / 2 - 4, (P1[1] + P2p[1]) / 2 + 13], t`\v S`, FORCE, 1, 'r');
  sb.label('tAl', [(P2p[0] + P0[0]) / 2 - 6, (P2p[1] + P0[1]) / 2 - 12], t`\v F_A`, BLUE, 1, 'r');
  return sb.finish({ S: n.S, A: n.A });
}

/* ------------------------------------------------------------------ 3. reduction of a plane group to one force */

/** Square plate of side a = 1 with corners O, P, Q, S and the forces F (= 1) up in P, F to the left in Q, 2F down in S. */
export const PLATE: F2[] = [
  { at: [1, 0], f: [0, 1] },
  { at: [1, 1], f: [-1, 0] },
  { at: [0, 1], f: [0, -2] },
];
export const RED = { a: 92, F: 40, O: [252, 214] as P2 };

export const RED_STEPS = 5;
/** 0 = the three forces; 1 = R̲ by the force polygon; 2 = M_O; 3 = dyname in O; 4 = the single force on its line y = x + 2a. */
export function reduceScene(step: number, tt: number): Scene {
  const { sb, S, arrow, spin } = kit();
  const { a, F, O } = RED;
  const p = (k: number) => appear(step, k, tt, 0, 0.7);
  const px = (q: P2): P2 => [O[0] + a * q[0], O[1] - a * q[1]];
  const P = px([1, 0]), Q = px([1, 1]), Sq = px([0, 1]);
  S('plate', 'polygon', 'k7-body', [O, P, Q, Sq]);

  const dim = 1 - 0.75 * p(3); // the given forces fade once they are replaced
  PLATE.forEach((g, i) => {
    const from = px(g.at);
    arrow(`F${i}`, 'k7-force', from, [from[0] + F * g.f[0], from[1] - F * g.f[1]], dim, 11);
  });
  sb.label('F0', [P[0] + 9, P[1] - F + 6], 'F', FORCE, dim, 'l');
  sb.label('F1', [Q[0] - F + 4, Q[1] - 11], 'F', FORCE, dim, 'c');
  sb.label('F2', [Sq[0] - 8, Sq[1] + F + 8], '2F', FORCE, dim, 'r');

  // force polygon (free vectors), top left: up, left, down; R from start to end
  const o1 = p(1) * (1 - 0.6 * p(3));
  let cur: P2 = [96, 72];
  const start = cur;
  PLATE.forEach((g, i) => {
    const nxt: P2 = [cur[0] + F * g.f[0], cur[1] - F * g.f[1]];
    arrow(`P${i}`, 'k7-force thin', cur, nxt, o1, 8);
    cur = nxt;
  });
  arrow('PR', 'st-res', start, cur, o1, 10);
  sb.label('PRl', [(start[0] + cur[0]) / 2 + 10, (start[1] + cur[1]) / 2 + 12], t`\v R`, 'fg', o1, 'l');

  // lever arms about O
  const o2 = p(2) * (step >= 3 ? 1 - p(3) : 1);
  S('aP', 'line', 'st-lever', [O, P], o2);
  S('aS', 'line', 'st-lever', [O, Sq], o2);
  sb.label('aPl', [(O[0] + P[0]) / 2 + 8, O[1] + 14], 'a', 'z', o2, 'c');
  sb.label('aSl', [O[0] + 10, (O[1] + Sq[1]) / 2 + 12], 'a', 'z', o2, 'l');

  // dyname in O, then the shift of R onto its line of action
  const o3 = p(3), o4 = p(4);
  const foot = px([-1, 1]);
  const vec: P2 = [-F, F]; // R = (-F, -F) in pixels
  S('W', 'line', 'st-line-res', [px([-2.05, -0.05]), px([0.12, 2.12])], o4);
  arrow('R0', 'st-res', O, [O[0] + vec[0], O[1] + vec[1]], o3 * (1 - 0.82 * o4), 11);
  sb.label('R0l', [O[0] + vec[0] - 8, O[1] + vec[1] - 2], t`\v R`, 'fg', o3 * (1 - o4), 'r');
  const moment = p(2) * (1 - o4);
  if (moment > 0.01) spin('M', 'k7-om', O, 20, moment, true);
  sb.label('Ml', [O[0] + 14, O[1] + 38], t`M_O = 2aF`, OMEGA, moment, 'l');
  if (o4 > 0.01) {
    S('lev', 'line', 'st-lever', [O, foot], o4);
    const e: P2 = [Math.SQRT1_2, Math.SQRT1_2], w: P2 = [Math.SQRT1_2, -Math.SQRT1_2], q = 10;
    S('ra', 'polyline', 'k7-axis', [[foot[0] + q * e[0], foot[1] + q * e[1]], [foot[0] + q * (e[0] + w[0]), foot[1] + q * (e[1] + w[1])], [foot[0] + q * w[0], foot[1] + q * w[1]]], o4);
    arrow('R1', 'st-res', foot, [foot[0] + vec[0], foot[1] + vec[1]], o4, 11);
    S('foot', 'circle', 'st-pt', [foot], o4, 3.6);
  }
  sb.label('levl', [(O[0] + foot[0]) / 2 - 6, (O[1] + foot[1]) / 2 + 14], t`\sqrt2\,a`, 'z', o4, 'r');
  sb.label('R1l', [foot[0] + vec[0] - 8, foot[1] + vec[1] - 6], t`\v R`, 'fg', o4, 'r');
  sb.label('Wl', [px([0.12, 2.12])[0] + 8, px([0.12, 2.12])[1] + 2], t`y = x + 2a`, 'fg', o4, 'l');

  // corners
  ([['O', O, 10, 12, 'l'], ['P', P, 8, 12, 'l'], ['Q', Q, 8, -8, 'l'], ['S', Sq, -8, -10, 'r']] as const).forEach(([name, q, dx, dy, an]) => {
    S(`c${name}`, 'circle', 'st-pt', [q], 1, 3.6);
    sb.label(`c${name}l`, [q[0] + dx, q[1] + dy], name, 'muted', 1, an);
  });

  const lines = [
    t`\text{Quadrat mit Seite } a`,
    t`R_x = -F,\quad R_y = F - 2F = -F`,
    t`M_O = aF + aF + 0 = 2aF`,
    t`\text{Dyname in } O:\ \ \{\v R,\ \v M_O\}`,
    t`x\,R_y - y\,R_x = M_O\ \ \Rightarrow\ \ y = x + 2a`,
  ];
  sb.label('line', [W / 2, 280], lines[Math.min(step, 4)], step === 4 ? 'z' : 'fg', 1, 'c');
  return sb.finish({ step });
}
