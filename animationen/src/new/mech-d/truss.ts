/**
 * Ebene statisch bestimmte Fachwerke: Stabkräfte und Lagerkräfte aus dem Knotengleichgewicht
 * (2k Gleichungen für s + r Unbekannte). Koordinaten mit y nach oben; Stabkraft S > 0 = Zug.
 */
export interface Truss {
  nodes: Record<string, readonly [number, number]>;
  bars: readonly (readonly [string, string])[];
  /** Lagerkraftkomponenten: an `node`, Richtung `dir`. */
  supports: readonly { key: string; node: string; dir: readonly [number, number] }[];
}

/** Gauss mit Spaltenpivot; wirft bei singulärem (beweglichem) System. */
export function solveLinear(A: number[][], b: number[]): number[] {
  const n = b.length;
  const M = A.map((r, i) => [...r, b[i]]);
  for (let c = 0; c < n; c++) {
    let p = c;
    for (let r = c + 1; r < n; r++) if (Math.abs(M[r][c]) > Math.abs(M[p][c])) p = r;
    if (Math.abs(M[p][c]) < 1e-10) throw new Error('singular');
    [M[c], M[p]] = [M[p], M[c]];
    for (let r = 0; r < n; r++) {
      if (r === c) continue;
      const f = M[r][c] / M[c][c];
      for (let k = c; k <= n; k++) M[r][k] -= f * M[c][k];
    }
  }
  return M.map((r, i) => r[n] / r[i]);
}

export function solveForces(T: Truss, loads: Record<string, readonly [number, number]>): { S: number[]; R: Record<string, number> } {
  const names = Object.keys(T.nodes);
  const nU = T.bars.length + T.supports.length;
  if (nU !== 2 * names.length) throw new Error('nicht statisch bestimmt abzählbar');
  const A = Array.from({ length: nU }, () => new Array<number>(nU).fill(0));
  const b = new Array<number>(nU).fill(0);
  names.forEach((name, i) => {
    T.bars.forEach(([p, q], j) => {
      if (p !== name && q !== name) return;
      const a = T.nodes[name], o = T.nodes[p === name ? q : p];
      const l = Math.hypot(o[0] - a[0], o[1] - a[1]);
      A[2 * i][j] = (o[0] - a[0]) / l; // Zug am Knoten: zeigt zum anderen Knoten
      A[2 * i + 1][j] = (o[1] - a[1]) / l;
    });
    T.supports.forEach((s, j) => {
      if (s.node !== name) return;
      A[2 * i][T.bars.length + j] = s.dir[0];
      A[2 * i + 1][T.bars.length + j] = s.dir[1];
    });
    b[2 * i] = -(loads[name]?.[0] ?? 0);
    b[2 * i + 1] = -(loads[name]?.[1] ?? 0);
  });
  const x = solveLinear(A, b).map((v) => (Math.abs(v) < 1e-10 ? 0 : v));
  return { S: x.slice(0, T.bars.length), R: Object.fromEntries(T.supports.map((s, j) => [s.key, x[T.bars.length + j]])) };
}

const AB_SUPPORTS = [
  { key: 'Ax', node: 'A', dir: [1, 0] }, { key: 'Ay', node: 'A', dir: [0, 1] }, { key: 'By', node: 'B', dir: [0, 1] },
] as const;

/** Das Beispielfachwerk des Skripts (Masseinheit a). Stäbe in der Reihenfolge 1 … 7. */
export const SCRIPT_TRUSS: Truss = {
  nodes: { A: [0, 0], C: [2, 0], B: [4, 0], D: [1, 1], E: [3, 1] },
  bars: [['A', 'D'], ['A', 'C'], ['D', 'C'], ['C', 'E'], ['C', 'B'], ['D', 'E'], ['E', 'B']],
  supports: AB_SUPPORTS,
};

/** Brückenträger der interaktiven Figur: u = 13 + 3 − 2·8 = 0. */
export const BRIDGE: Truss = {
  nodes: { A: [0, 0], C: [1, 0], D: [2, 0], E: [3, 0], B: [4, 0], F: [1, 1], G: [2, 1], H: [3, 1] },
  bars: [['A', 'C'], ['C', 'D'], ['D', 'E'], ['E', 'B'], ['A', 'F'], ['F', 'G'], ['G', 'H'], ['H', 'B'], ['F', 'C'], ['G', 'D'], ['H', 'E'], ['F', 'D'], ['H', 'D']],
  supports: AB_SUPPORTS,
};

export interface NullRule { bar: number; node: string; rule: 'zwei' | 'drei' | 'last' | 'eins' }

/**
 * Nullstäbe nach den Regeln am Knoten (ohne Rechnung), wiederholt angewandt: ein erkannter Nullstab fällt weg.
 * Knoten mit Lager werden nicht betrachtet.
 */
export function nullBars(T: Truss, loads: Record<string, readonly [number, number]>): NullRule[] {
  const found: NullRule[] = [];
  const zero = new Set<number>();
  const supported = new Set(T.supports.map((s) => s.node));
  const dir = (from: string, bar: number) => {
    const [p, q] = T.bars[bar], a = T.nodes[from], o = T.nodes[p === from ? q : p];
    const l = Math.hypot(o[0] - a[0], o[1] - a[1]);
    return [(o[0] - a[0]) / l, (o[1] - a[1]) / l] as const;
  };
  const parallel = (u: readonly [number, number], v: readonly [number, number]) => Math.abs(u[0] * v[1] - u[1] * v[0]) < 1e-9;
  let changed = true;
  while (changed) {
    changed = false;
    for (const n of Object.keys(T.nodes)) {
      if (supported.has(n)) continue;
      const act = T.bars.map((_, i) => i).filter((i) => (T.bars[i][0] === n || T.bars[i][1] === n) && !zero.has(i));
      const F = loads[n];
      const loaded = !!F && Math.hypot(F[0], F[1]) > 1e-12;
      const mark = (i: number, rule: NullRule['rule']) => { if (!zero.has(i)) { zero.add(i); found.push({ bar: i, node: n, rule }); changed = true; } };
      if (!loaded && act.length === 1) mark(act[0], 'eins');
      else if (!loaded && act.length === 2 && !parallel(dir(n, act[0]), dir(n, act[1]))) { mark(act[0], 'zwei'); mark(act[1], 'zwei'); }
      else if (!loaded && act.length === 3) {
        for (let k = 0; k < 3; k++) {
          const [a, b] = act.filter((_, j) => j !== k);
          if (parallel(dir(n, a), dir(n, b)) && !parallel(dir(n, a), dir(n, act[k]))) mark(act[k], 'drei');
        }
      } else if (loaded && act.length === 2) {
        const u = [F![0], F![1]] as const, l = Math.hypot(u[0], u[1]);
        const e = [u[0] / l, u[1] / l] as const;
        if (parallel(e, dir(n, act[0])) && !parallel(e, dir(n, act[1]))) mark(act[1], 'last');
        else if (parallel(e, dir(n, act[1])) && !parallel(e, dir(n, act[0]))) mark(act[0], 'last');
      }
    }
  }
  return found;
}

export const loadVector = (deg: number): [number, number] => [Math.sin((deg * Math.PI) / 180), -Math.cos((deg * Math.PI) / 180)];
