/** Gemeinsame Prüfungen der Szenen (nur für die *.test.ts dieser Gruppe). */
import { expect } from 'vitest';
import { labelBox, labelOverlap } from '../../viz/anim/scene';
import { W, forEstimate, type Scene } from './kit';

export function inside(sc: Scene, H: number, tag = '') {
  for (const sh of sc.shapes) for (const p of sh.pts) {
    expect(Number.isFinite(p[0]) && Number.isFinite(p[1]), `${tag} ${sh.key}`).toBe(true);
    expect(p[0], `${tag} ${sh.key}`).toBeGreaterThanOrEqual(-0.5); expect(p[0], `${tag} ${sh.key}`).toBeLessThanOrEqual(W + 0.5);
    expect(p[1], `${tag} ${sh.key}`).toBeGreaterThanOrEqual(-0.5); expect(p[1], `${tag} ${sh.key}`).toBeLessThanOrEqual(H + 0.5);
  }
  for (const l of sc.labels) {
    const b = labelBox(forEstimate(l));
    expect(b.x0, `${tag} ${l.key}`).toBeGreaterThanOrEqual(0); expect(b.x1, `${tag} ${l.key}`).toBeLessThanOrEqual(W);
    expect(b.y0, `${tag} ${l.key}`).toBeGreaterThanOrEqual(0); expect(b.y1, `${tag} ${l.key}`).toBeLessThanOrEqual(H);
  }
}

export function noOverlap(sc: Scene, tag = '', max = 0.12) {
  const ls = sc.labels.filter((l) => l.o > 0.5);
  for (let i = 0; i < ls.length; i++) for (let j = i + 1; j < ls.length; j++)
    expect(labelOverlap(forEstimate(ls[i]), forEstimate(ls[j])), `${tag}: ${ls[i].key} / ${ls[j].key}`).toBeLessThanOrEqual(max);
}

export const shape = (s: Scene, k: string) => s.shapes.find((x) => x.key === k);
export const lab = (s: Scene, k: string) => s.labels.find((x) => x.key === k);
