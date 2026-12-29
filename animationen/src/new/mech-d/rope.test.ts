import { describe, expect, it } from 'vitest';
import { capstan, catenary } from './rope';

const d = (f: (x: number) => number, x: number, h = 1e-5) => (f(x + h) - f(x - h)) / (2 * h);

describe('Kettenlinie', () => {
  it('erfüllt a y\'\' = sqrt(1 + y\'^2), y\' = s/a, y² − s² = a², S² = H² + V²', () => {
    for (const a of [0.25, 0.4, 0.8]) for (const x of [-0.5, -0.2, 0, 0.3, 0.5]) {
      const c = catenary(a);
      const y2 = (c.y(x + 1e-4) - 2 * c.y(x) + c.y(x - 1e-4)) / 1e-8;
      expect(a * y2).toBeCloseTo(Math.hypot(1, d(c.y, x)), 5);
      expect(d(c.y, x)).toBeCloseTo(c.s(x) / a, 7);
      expect(c.y(x) ** 2 - c.s(x) ** 2).toBeCloseTo(a * a, 12);
      expect(Math.hypot(c.H, c.V(x))).toBeCloseTo(c.S(x), 12);
    }
  });
  it('Länge ist das Kurvenintegral', () => {
    const c = catenary(0.3);
    let L = 0;
    for (let i = 0; i < 2000; i++) { const x0 = -0.5 + i / 2000, x1 = x0 + 1 / 2000; L += Math.hypot(x1 - x0, c.y(x1) - c.y(x0)); }
    expect(L).toBeCloseTo(c.length, 6);
  });
  it('flaches Seil: Parabel; doppelter Zug, halber Durchhang', () => {
    expect(catenary(5).sag).toBeCloseTo(catenary(5).sagParabola, 4);
    expect(catenary(10).sag / catenary(5).sag).toBeCloseTo(0.5, 3);
  });
  it('Hochspannungsleitung aus dem Skript: f ≈ 11,3 m, S ≈ 20,2 kN', () => {
    const p = 20, l = 300, H = 20000, a = H / p;
    expect((p * l * l) / (8 * H)).toBeCloseTo(11.25, 6);
    expect((H * Math.cosh(l / (2 * a))) / 1000).toBeCloseTo(20.2, 1);
  });
});

describe('Seilreibung', () => {
  it('löst dS/dφ = μ S', () => {
    const f = (x: number) => capstan(0.3, x);
    expect(d(f, 2)).toBeCloseTo(0.3 * f(2), 7);
    expect(f(0)).toBe(1);
  });
  it('Zahlen: halbe, ganze, zwei, drei Umschlingungen bei μ = 0,3', () => {
    expect(capstan(0.3, Math.PI)).toBeCloseTo(2.57, 2);
    expect(capstan(0.3, 2 * Math.PI)).toBeCloseTo(6.59, 2);
    expect(capstan(0.3, 4 * Math.PI)).toBeCloseTo(43.4, 1);
    expect(capstan(0.3, 6 * Math.PI)).toBeCloseTo(285.7, 0);
  });
  it('Gleichgewicht am Element: dN ≈ S dφ, dS ≈ μ dN', () => {
    const mu = 0.3, S = 5, dphi = 1e-4, S2 = S * capstan(mu, dphi);
    const radial = (S + S2) * Math.sin(dphi / 2), tangential = (S2 - S) * Math.cos(dphi / 2);
    expect(radial / (S * dphi)).toBeCloseTo(1, 4);
    expect(tangential / (mu * radial)).toBeCloseTo(1, 4);
  });
});
