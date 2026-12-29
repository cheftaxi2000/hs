import { describe, expect, it } from 'vitest';
import { CHAIN_DX, CHAIN_W, CHAIN_X0, CHAIN_K, chain, isRounded, short } from './chain';

describe('Kettenregel-Figur: x -> x^2 -> (x^2)^2 bei x = 1', () => {
  it('Werte bei Delta x = 0,5', () => {
    const c = chain(0.5);
    expect(c.u1).toBeCloseTo(2.25, 12);
    expect(c.y1).toBeCloseTo(5.0625, 12);
    expect(c.qU).toBeCloseTo(2.5, 12);
    expect(c.qY).toBeCloseTo(3.25, 12);
    expect(c.q).toBeCloseTo(8.125, 12);
  });
  it('Faktoren multiplizieren sich und streben gegen 2 * 2 = 4', () => {
    for (const dx of CHAIN_DX) {
      const c = chain(dx);
      expect(c.qY * c.qU).toBeCloseTo(c.q, 9);
      expect(c.qU).toBeCloseTo(2 + dx, 9);
      expect(c.qY).toBeCloseTo(2 + 2 * dx + dx * dx, 9);
    }
    const c = chain(0.001);
    expect(c.qU).toBeCloseTo(2.001, 9);
    expect(c.qY).toBeCloseTo(2.002001, 9);
    expect(Math.abs(c.q - 4)).toBeLessThan(0.01);
  });
  it('Delta x ist im Bild immer gleich lang, alle Endpunkte liegen im Fenster', () => {
    for (const dx of CHAIN_DX) {
      const c = chain(dx);
      expect(c.px - CHAIN_X0).toBeCloseTo(CHAIN_K, 9);
      expect((c.pu - CHAIN_X0) / (c.px - CHAIN_X0)).toBeCloseTo(c.qU, 9);
      expect((c.py - CHAIN_X0) / (c.pu - CHAIN_X0)).toBeCloseTo(c.qY, 9);
      expect(c.py).toBeLessThan(CHAIN_W - 12);
    }
  });
  it('Zahlenformat', () => {
    expect(short(1.5)).toBe('1{,}5');
    expect(short(2)).toBe('2');
    expect(short(chain(0.001).y1)).toBe('1{,}004006');
    expect(isRounded(chain(0.001).y1, 6)).toBe(true);
    expect(isRounded(chain(0.5).y1, 6)).toBe(false);
  });
});
