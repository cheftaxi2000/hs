import { describe, expect, it } from 'vitest';
import { labelOverlap, type Scene } from '../../viz/anim/scene';
import { BEAM, PLATE, RED_STEPS, SHIFT, SHIFT_STEPS, TF, W, H, reduce, reduceScene, shiftNumbers, shiftScene, threeForces, threeScene } from './neu';

describe('parallel shift of a force', () => {
  it('F at B plus the couple has the same R and the same moment about B as F at A', () => {
    const { original, M } = shiftNumbers();
    expect(original.R).toEqual([0, SHIFT.F]);
    expect(original.M).toBeCloseTo(M, 12);
    expect(M).toBeCloseTo(-20, 12); // clockwise, |M| = d F = 0.40 m * 50 N
  });
});

describe('three forces in equilibrium', () => {
  const grid = [1.2, 2, 2.6, 3.2].flatMap((c) => [25, 40, 55].map((deg) => [c, (deg * Math.PI) / 180] as const));
  it('sum of forces and of moments vanish', () => {
    for (const [c, b] of grid) {
      const n = threeForces(c, b);
      const g = reduce([{ at: [0, 0], f: n.Av }, { at: [BEAM.L, 0], f: n.Sv }, { at: [c, 0], f: n.Gv }]);
      expect(g.R[0]).toBeCloseTo(0, 9);
      expect(g.R[1]).toBeCloseTo(0, 9);
      expect(g.M).toBeCloseTo(0, 9);
    }
  });
  it('the three lines of action meet in Q', () => {
    for (const [c, b] of grid) {
      const n = threeForces(c, b);
      for (const [at, f] of [[[0, 0], n.Av], [[BEAM.L, 0], n.Sv], [[c, 0], n.Gv]] as const)
        expect((n.Q[0] - at[0]) * f[1] - (n.Q[1] - at[1]) * f[0]).toBeCloseTo(0, 9);
    }
  });
  it('everything stays inside the figure over the whole slider range', () => {
    for (const [c, b] of grid) {
      for (const s of threeScene(c, b).shapes) for (const p of s.pts) {
        expect(p[0], `${s.key} c=${c} b=${b}`).toBeGreaterThanOrEqual(0); expect(p[0], s.key).toBeLessThanOrEqual(W);
        expect(p[1], `${s.key} c=${c} b=${b}`).toBeGreaterThanOrEqual(0); expect(p[1], s.key).toBeLessThanOrEqual(H);
      }
    }
    expect(TF.P0[0]).toBeLessThan(W);
  });
});

describe('reduction of the plate', () => {
  it('R = (-F, -F), M_O = 2aF', () => {
    const { R, M } = reduce(PLATE);
    expect(R).toEqual([-1, -1]);
    expect(M).toBe(2);
  });
  it('the single force on y = x + 2a is equivalent', () => {
    for (const x of [-2, -1, 0, 0.5]) expect(reduce([{ at: [x, x + 2], f: [-1, -1] }])).toEqual({ R: [-1, -1], M: 2 });
  });
});

/** no two visible labels cover each other noticeably */
function clean(s: Scene, where: string) {
  const ls = s.labels.filter((l) => l.o > 0.6);
  for (let i = 0; i < ls.length; i++) for (let j = i + 1; j < ls.length; j++)
    expect(labelOverlap(ls[i], ls[j]), `${where}: ${ls[i].key} / ${ls[j].key}`).toBeLessThan(0.15);
}
describe('labels of the final frames', () => {
  it('shift', () => { for (let k = 0; k < SHIFT_STEPS; k++) clean(shiftScene(k, 1), `shift ${k}`); });
  it('reduction', () => { for (let k = 0; k < RED_STEPS; k++) clean(reduceScene(k, 1), `reduce ${k}`); });
  it('three forces', () => { for (const c of [1.2, 2.4, 3.2]) for (const d of [25, 40, 55]) clean(threeScene(c, (d * Math.PI) / 180), `three c=${c} beta=${d}`); });
});
