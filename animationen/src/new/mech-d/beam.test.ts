import { describe, expect, it } from 'vitest';
import { beyond, cantilever, qAt, simple, stations, type Load } from './beam';

const F = (x: number, fx: number, fy: number): Load => ({ kind: 'F', x, fx, fy });

const CASES: { name: string; loads: Load[] }[] = [
  { name: 'schräge Einzellast', loads: simple([F(0.6, 0.5, -Math.sqrt(3) / 2)]).all },
  { name: 'Gleichlast', loads: simple([{ kind: 'q', x0: 0, x1: 1, q0: -1, q1: -1 }]).all },
  { name: 'Dreieckslast', loads: simple([{ kind: 'q', x0: 0, x1: 1, q0: 0, q1: -2 }]).all },
  { name: 'Teillast', loads: simple([{ kind: 'q', x0: 0.2, x1: 0.6, q0: -2.5, q1: -2.5 }]).all },
  { name: 'Einzelmoment', loads: simple([{ kind: 'M', x: 0.4, m: 0.7 }]).all },
  { name: 'Kragarm', loads: cantilever([F(0, -0.5, -1)]).all },
  { name: 'Kragarm Dreieck', loads: cantilever([{ kind: 'q', x0: 0.3, x1: 1, q0: 0, q1: -3 }]).all },
];

describe('Balken', () => {
  for (const c of CASES) {
    it(`${c.name}: Gesamtgleichgewicht, Q' = −q, M' = −Q`, () => {
      const t = beyond(c.loads, -1);
      expect(t.N).toBeCloseTo(0, 10); expect(t.Q).toBeCloseTo(0, 10); expect(t.M).toBeCloseTo(0, 10);
      const h = 1e-6;
      for (const x of [0.07, 0.13, 0.33, 0.47, 0.71, 0.89]) {
        const a = beyond(c.loads, x - h), b = beyond(c.loads, x + h), m = beyond(c.loads, x);
        expect((b.Q - a.Q) / (2 * h)).toBeCloseTo(-qAt(c.loads, x), 4);
        expect((b.M - a.M) / (2 * h)).toBeCloseTo(-m.Q, 4);
      }
      expect(stations(c.loads).every((v, i, s) => i === 0 || v >= s[i - 1])).toBe(true);
    });
  }
  it('Gleichlast wie im Skript: Q = q₀(x − L/2), M = q₀ x (L − x)/2', () => {
    const s = CASES[1].loads;
    for (const x of [0.1, 0.5, 0.8]) {
      expect(beyond(s, x).Q).toBeCloseTo(x - 0.5, 10);
      expect(beyond(s, x).M).toBeCloseTo((x * (1 - x)) / 2, 10);
    }
  });
  it('schräge Einzellast: Werte links und rechts, Sprünge', () => {
    const s = CASES[0].loads, a = beyond(s, 0.3), b = beyond(s, 0.8);
    const Ay = (Math.sqrt(3) / 2) * 0.4;
    expect(a.N).toBeCloseTo(0.5, 10); expect(b.N).toBeCloseTo(0, 10);
    expect(a.Q).toBeCloseTo(-Ay, 10); expect(b.Q).toBeCloseTo(Math.sqrt(3) / 2 - Ay, 10);
    expect(a.M).toBeCloseTo(Ay * 0.3, 10);
    expect(beyond(s, 0.6 + 1e-9).M).toBeCloseTo(beyond(s, 0.6 - 1e-9).M, 7);
  });
  it('Einzelmoment M₀: M springt um −M₀, Q durchgehend', () => {
    const s = CASES[4].loads;
    expect(beyond(s, 0.4 + 1e-9).M - beyond(s, 0.4 - 1e-9).M).toBeCloseTo(-0.7, 7);
    expect(beyond(s, 0.2).Q).toBeCloseTo(beyond(s, 0.8).Q, 10);
  });
  it('Kragarm mit F nach unten und Zug S nach links: N = S, Q = F, M = −F x', () => {
    const r = beyond(CASES[5].loads, 0.6);
    expect(r.N).toBeCloseTo(0.5, 10); expect(r.Q).toBeCloseTo(1, 10); expect(r.M).toBeCloseTo(-0.6, 10);
  });
});
