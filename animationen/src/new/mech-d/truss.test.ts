import { describe, expect, it } from 'vitest';
import { BRIDGE, SCRIPT_TRUSS, loadVector, nullBars, solveForces, type Truss } from './truss';

/** Summe aller Kräfte an jedem Knoten ist null (unabhängig vom Löser nachgerechnet). */
function residual(T: Truss, loads: Record<string, readonly [number, number]>, sol: ReturnType<typeof solveForces>) {
  let max = 0;
  for (const [n, a] of Object.entries(T.nodes)) {
    let x = loads[n]?.[0] ?? 0, y = loads[n]?.[1] ?? 0;
    T.bars.forEach(([p, q], j) => {
      if (p !== n && q !== n) return;
      const o = T.nodes[p === n ? q : p], l = Math.hypot(o[0] - a[0], o[1] - a[1]);
      x += (sol.S[j] * (o[0] - a[0])) / l; y += (sol.S[j] * (o[1] - a[1])) / l;
    });
    for (const s of T.supports) if (s.node === n) { x += sol.R[s.key] * s.dir[0]; y += sol.R[s.key] * s.dir[1]; }
    max = Math.max(max, Math.abs(x), Math.abs(y));
  }
  return max;
}

describe('Beispielfachwerk des Skripts', () => {
  const sol = solveForces(SCRIPT_TRUSS, { C: [0, -1] });
  const r2 = Math.SQRT2;
  it('Lagerkräfte F/2', () => { expect(sol.R.Ax).toBeCloseTo(0, 12); expect(sol.R.Ay).toBeCloseTo(0.5, 12); expect(sol.R.By).toBeCloseTo(0.5, 12); });
  it('Stabkräfte wie im Skript', () => {
    [-1 / r2, 0.5, 1 / r2, 1 / r2, 0.5, -1, -1 / r2].forEach((v, i) => expect(sol.S[i]).toBeCloseTo(v, 12));
  });
  it('Gleichgewicht an jedem Knoten', () => expect(residual(SCRIPT_TRUSS, { C: [0, -1] }, sol)).toBeLessThan(1e-9));
});

describe('Brückenträger', () => {
  it('ist für jede Last im Gleichgewicht', () => {
    for (const n of ['C', 'D', 'E', 'F', 'G', 'H']) for (const deg of [-45, -20, 0, 30, 45]) {
      const loads = { [n]: [Math.sin((deg * Math.PI) / 180), -Math.cos((deg * Math.PI) / 180)] as const };
      expect(residual(BRIDGE, loads, solveForces(BRIDGE, loads))).toBeLessThan(1e-9);
    }
  });
  it('Nullstabregeln: Last in D senkrecht', () => {
    const { S } = solveForces(BRIDGE, { D: [0, -1] });
    const bar = (a: string, b: string) => S[BRIDGE.bars.findIndex(([p, q]) => p === a && q === b)];
    expect(bar('F', 'C')).toBe(0); // unbelasteter Knoten C, AC und CD in einer Linie
    expect(bar('H', 'E')).toBe(0); // Knoten E ebenso
    expect(bar('G', 'D')).toBe(0); // unbelasteter Knoten G, FG und GH in einer Linie
    expect(Math.abs(bar('F', 'D'))).toBeGreaterThan(0.1);
  });
  it('Obergurt Druck, Untergurt Zug bei Lasten nach unten', () => {
    for (const n of ['C', 'D', 'E']) {
      const { S } = solveForces(BRIDGE, { [n]: [0, -1] });
      for (let i = 0; i < 4; i++) expect(S[i]).toBeGreaterThan(0);
      for (const i of [4, 5, 6, 7]) expect(S[i]).toBeLessThan(0);
    }
  });
});

describe('Nullstabregeln', () => {
  it('nennen nur Stäbe, deren berechnete Kraft wirklich null ist; alle, ausser die Last läuft längs eines Endstabs ins Lager', () => {
    for (const n of ['C', 'D', 'E', 'F', 'G', 'H']) for (let deg = -45; deg <= 45; deg += 5) {
      const loads = { [n]: loadVector(deg) };
      const { S } = solveForces(BRIDGE, loads);
      const rules = nullBars(BRIDGE, loads).map((r) => r.bar).sort((a, b) => a - b);
      const zeros = S.map((v, i) => [v, i]).filter(([v]) => Math.abs(v) < 1e-9).map(([, i]) => i);
      for (const i of rules) expect(zeros, `${n} ${deg}`).toContain(i);
      const special = (n === 'F' && deg === -45) || (n === 'H' && deg === 45);
      if (!special) expect(rules, `${n} ${deg}`).toEqual(zeros);
      else expect(zeros.length).toBeGreaterThan(rules.length);
    }
  });
});
