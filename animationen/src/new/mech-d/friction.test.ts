import { describe, expect, it } from 'vitest';
import { cabinet, incline, ladder, mu1Of } from './friction';

const R = Math.PI / 180;

describe('schiefe Ebene', () => {
  it('in Ruhe: F_R = G sin a, N = G cos a, Haften genau für tan a <= mu0', () => {
    for (let a = 0; a <= 50; a++) for (const mu of [0.1, 0.3, 0.55, 0.9]) {
      const r = incline(a, mu);
      expect(r.slides).toBe(Math.tan(a * R) > mu);
      expect(r.N).toBeCloseTo(Math.cos(a * R), 12);
      if (!r.slides) {
        // Gleichgewicht längs und quer
        expect(r.FR * Math.cos(a * R) - r.N * Math.sin(a * R)).toBeCloseTo(0, 12);
        expect(r.FR * Math.sin(a * R) + r.N * Math.cos(a * R)).toBeCloseTo(1, 12);
        expect(a).toBeLessThanOrEqual(r.rho0 + 1e-9);
      } else {
        expect(r.FR).toBeCloseTo(mu1Of(mu) * r.N, 12);
        expect(r.acc).toBeGreaterThan(0);
      }
    }
  });
});

describe('Schrank', () => {
  it('Momente um die Mitte der Standfläche: N e = F y', () => expect(cabinet(0.3, 1.2, 0.5).e).toBeCloseTo(0.36, 12));
  it('Kippen zuerst genau für y > b/(2 mu0)', () => {
    for (const mu of [0.2, 0.5, 0.8]) for (let y = 0.1; y <= 1.9; y += 0.1) {
      const c = cabinet(0, y, mu);
      expect(c.first).toBe(y > 1 / (2 * mu) + 1e-9 ? 'kippen' : 'gleiten');
    }
  });
  it('Zustände', () => {
    expect(cabinet(0.4, 0.8, 0.5).state).toBe('ruhe');
    expect(cabinet(0.6, 0.8, 0.5).state).toBe('gleiten');
    expect(cabinet(0.45, 1.5, 0.5).state).toBe('kippen'); // e = 0,675 > 0,5
  });
});

describe('Leiter', () => {
  it('Gleichgewicht: Momente um A', () => {
    for (const a of [35, 50, 75]) for (const s of [0, 0.4, 1]) for (const P of [0, 2]) {
      const l = ladder(a, s, P, 0.4);
      const m = l.NB * Math.sin(a * R) - 1 * 0.5 * Math.cos(a * R) - P * s * Math.cos(a * R);
      expect(m).toBeCloseTo(0, 12);
    }
  });
  it('ohne Person: rutscht für tan a < 1/(2 mu0), bei mu0 = 0,5 also unter 45 Grad', () => {
    expect(ladder(46, 0, 0, 0.5).slips).toBe(false);
    expect(ladder(44, 0, 0, 0.5).slips).toBe(true);
  });
  it('Person oben ist gefährlicher als unten', () => expect(ladder(60, 1, 2, 0.4).ratio).toBeGreaterThan(ladder(60, 0.1, 2, 0.4).ratio));
  it('die Bodenkraft zielt durch den Schnittpunkt von N_B und der Gesamtlast', () => {
    const a = 62, l = ladder(a, 0.7, 1.5, 0.4);
    const A = [Math.cos(a * R), 0], B = [0, Math.sin(a * R)];
    const xW = A[0] * (1 - l.sW); // x der Gesamtlast (Wand bei x = 0)
    expect((A[0] - xW) / B[1]).toBeCloseTo(l.ratio, 12);
  });
});
