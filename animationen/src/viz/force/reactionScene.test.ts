import { describe, expect, it } from 'vitest';
import { reaction, resultant, type PointForce } from '../../physics/force';
import { expectInside, expectNoOverlap, lab, shape } from '../anim/sceneTestKit';
import { P, reactionScene } from './reactionScene';

const STEPS = 4;
const near = (p: readonly number[], q: readonly number[], tol = 1e-6) => { expect(Math.abs(p[0] - q[0])).toBeLessThan(tol); expect(Math.abs(p[1] - q[1])).toBeLessThan(tol); };

describe('Reaktionsprinzip animation (p. 30)', () => {
  it('step 1 (final frame): only the Actio, an arrow that STARTS at the contact point and points down into A₂', () => {
    const f = reactionScene(0, 1, 'de');
    const a = shape(f, 'actio')!;
    near(a.pts[0], P);
    expect(a.pts[1][1]).toBeGreaterThan(a.pts[0][1]); // screen y grows downwards
    expect(a.pts[0][0]).toBeCloseTo(a.pts[1][0], 9); // vertical
    expect(shape(f, 'reactio')).toBeUndefined();
    expect(lab(f, 'lab-actio')?.o).toBe(1);
    expect(lab(f, 'lab-reactio')).toBeUndefined();
  });
  it('step 2 (final frame): the Reactio acts at the same point, same line, same length, opposite way', () => {
    const f = reactionScene(1, 1, 'de');
    const a = shape(f, 'actio')!, r = shape(f, 'reactio')!;
    near(r.pts[0], P); near(a.pts[0], P);
    const va = [a.pts[1][0] - a.pts[0][0], a.pts[1][1] - a.pts[0][1]], vr = [r.pts[1][0] - r.pts[0][0], r.pts[1][1] - r.pts[0][1]];
    near(va, [-vr[0], -vr[1]]); // equal and opposite
    expect(lab(f, 'lab-reactio')?.o).toBe(1);
  });
  it('the two arrows are the physics pair: {A₂|F} and its reaction {A₁|−F} (force.ts)', () => {
    const f = reactionScene(1, 1, 'de');
    const a = shape(f, 'actio')!, r = shape(f, 'reactio')!;
    // screen → physics (y up)
    const F: [number, number, number] = [a.pts[1][0] - a.pts[0][0], -(a.pts[1][1] - a.pts[0][1]), 0];
    const act: PointForce = { A: [P[0], -P[1], 0], F };
    const re = reaction(act, [P[0], -P[1], 0]);
    near([r.pts[1][0] - r.pts[0][0], -(r.pts[1][1] - r.pts[0][1])], [re.F[0], re.F[1]]);
    expect(resultant([act, re])).toEqual([0, 0, 0]);
  });
  it('step 3 (final frame): the bodies are apart, each keeps its own arrow on the common line of action', () => {
    const f = reactionScene(2, 1, 'de');
    expect(f.data.split).toBe(1);
    const a = shape(f, 'actio')!, r = shape(f, 'reactio')!;
    expect(r.pts[0][1]).toBeLessThan(a.pts[0][1] - 40); // the two points of application are separated
    expect(a.pts[0][0]).toBeCloseTo(r.pts[0][0], 9);
    expect(shape(f, 'line')?.o).toBe(1);
  });
  it('step 4 (final frame): back together, named Actio and Reactio', () => {
    const f = reactionScene(3, 1, 'de');
    expect(f.data.split).toBe(0);
    expect(shape(f, 'line')).toBeUndefined();
    expect(lab(f, 'tag-actio')?.o).toBe(1); expect(lab(f, 'tag-reactio')?.o).toBe(1);
    near(shape(f, 'actio')!.pts[0], P); near(shape(f, 'reactio')!.pts[0], P);
  });
  it('every frame inside the figure; final-frame labels do not overlap', () => {
    expectInside(reactionScene, STEPS);
    expectNoOverlap(reactionScene, STEPS, 0.12);
  });
});
