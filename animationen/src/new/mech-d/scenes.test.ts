import { describe, expect, it } from 'vitest';
import { inside, noOverlap, shape } from './kitTest';
import { KNOTEN_H, KNOTEN_SOL, POLY, knotenScene } from './knotenScene';
import { RITTER_H, ritterScene, RITTER_SOL, CUTS, rp } from './ritterScene';
import { LOAD_NODES, STAB_H, stabScene } from './stabScene';
import { D0, INCL_H, inclineScene } from './inclineScene';
import { incline } from './friction';
import { CAB_H, cabinetScene, dia } from './cabinetScene';
import { LAD_H, ladderScene } from './ladderScene';
import { CHAIN_H, chainScene, FK } from './chainScene';
import { CAP_H, capstanScene } from './capstanScene';
import { DRUM_H, big, drumScene } from './drumScene';
import { SCH_H, schnittScene } from './schnittScene';
import { EL_H, elementScene } from './elementScene';
import { RANGE, SCALE, VL_H, extrema, loadsOf, verlaufScene, type LoadType } from './verlaufScene';
import { beyond, simple, stations } from './beam';

const TS = Array.from({ length: 21 }, (_, i) => i / 20);
const frames = (build: (s: number, t: number) => ReturnType<typeof knotenScene>, steps: number, H: number) => {
  for (let s = 0; s < steps; s++) {
    for (const t of TS) inside(build(s, t), H, `step ${s} t ${t}`);
    noOverlap(build(s, 1), `step ${s}`);
  }
};

describe('Knotengleichgewicht', () => {
  it('alle Bilder liegen in der Zeichnung, Beschriftungen überlappen nicht', () => frames(knotenScene, 7, KNOTEN_H));
  it('jedes Krafteck schliesst sich', () => {
    for (const p of Object.values(POLY)) {
      expect(p.legs.reduce((a, l) => a + l.v[0], 0)).toBeCloseTo(0, 12);
      expect(p.legs.reduce((a, l) => a + l.v[1], 0)).toBeCloseTo(0, 12);
    }
  });
  it('Krafteck-Längen sind die berechneten Kräfte (Richtung und Betrag)', () => {
    const S = KNOTEN_SOL.S, mag = (v: readonly [number, number]) => Math.hypot(v[0], v[1]);
    const idx: Record<string, number> = { S1: 0, S2: 1, S3: 2, S4: 3, S5: 4, S6: 5 };
    for (const p of Object.values(POLY)) for (const l of p.legs) if (l.key in idx) expect(mag(l.v), l.key).toBeCloseTo(Math.abs(S[idx[l.key]]), 9);
  });
  it('Endbild: Zugstäbe rot, Druckstäbe blau', () => {
    const f = knotenScene(6, 1);
    KNOTEN_SOL.S.forEach((v, i) => expect(shape(f, `bar${i + 1}`)!.cls).toBe(v > 0 ? 'md-zug' : 'md-druck'));
  });
});

describe('Ritter-Schnitt', () => {
  it('alle Bilder liegen in der Zeichnung, Beschriftungen überlappen nicht', () => frames(ritterScene, 6, RITTER_H));
  it('Schnittpunkte liegen auf den Stäben 2, 3, 6', () => {
    const on = (p: readonly [number, number], a: readonly [number, number], b: readonly [number, number]) =>
      expect((b[0] - a[0]) * (p[1] - a[1]) - (b[1] - a[1]) * (p[0] - a[0])).toBeCloseTo(0, 6);
    on(CUTS.S2, rp('A'), rp('C')); on(CUTS.S3, rp('D'), rp('C')); on(CUTS.S6, rp('D'), rp('E'));
  });
  it('die Momentengleichungen der Bilder stimmen', () => {
    const S = RITTER_SOL.S, a = 1, A = 0.5;
    expect(-2 * a * A - a * S[5]).toBeCloseTo(0, 12);
    expect(-a * A + a * S[1]).toBeCloseTo(0, 12);
    expect(A - S[2] / Math.SQRT2).toBeCloseTo(0, 12);
  });
});

describe('Brückenträger', () => {
  it('jede Stellung liegt in der Zeichnung und ist lesbar', () => {
    for (const n of LOAD_NODES) for (let d = -45; d <= 45; d += 5) {
      const f = stabScene(n, d);
      inside(f, STAB_H, `${n} ${d}`);
      noOverlap(f, `${n} ${d}`);
    }
  });
});

describe('schiefe Ebene', () => {
  it('jede Stellung liegt in der Zeichnung und ist lesbar', () => {
    for (let a = 0; a <= 45; a += 1) for (const mu of [0.1, 0.3, 0.5, 0.75, 1]) for (const d of incline(a, mu).slides ? [D0 + 35, D0 - 60] : [D0]) {
      const f = inclineScene(a, mu, d);
      inside(f, INCL_H, `${a} ${mu} ${d}`);
      noOverlap(f, `${a} ${mu} ${d}`, 0.25);
    }
  });
});

describe('Schrank', () => {
  it('jede Stellung liegt in der Zeichnung und ist lesbar', () => {
    for (const F of [0, 0.05, 0.3, 0.6, 1.1]) for (const y of [0.2, 0.5, 1, 1.4, 1.9]) for (const mu of [0.2, 0.5, 0.8]) {
      const f = cabinetScene(F, y, mu);
      inside(f, CAB_H, `${F} ${y} ${mu}`);
      noOverlap(f, `${F} ${y} ${mu}`, 0.25);
    }
  });
  it('der Diagrammpunkt ist der aktuelle Zustand', () => expect(shape(cabinetScene(0.4, 1, 0.5), 'now')!.pts[0]).toEqual(dia(1, 0.4)));
});

describe('Leiter', () => {
  it('jede Stellung liegt in der Zeichnung und ist lesbar', () => {
    for (let a = 40; a <= 80; a += 5) for (const s of [0, 0.3, 0.5, 0.75, 1]) for (const P of [0, 1, 3]) for (const mu of [0.2, 0.8]) {
      const f = ladderScene(a, s, P, mu);
      inside(f, LAD_H, `${a} ${s} ${P}`);
      noOverlap(f, `${a} ${s} ${P}`, 0.4);
    }
  });
});

describe('Kettenlinie', () => {
  it('jede Stellung liegt in der Zeichnung und ist lesbar', () => {
    for (const a of [0.25, 0.3, 0.4, 0.55, 0.8]) for (let u = -1; u <= 1.0001; u += 0.1) {
      const f = chainScene(a, u);
      inside(f, CHAIN_H, `${a} ${u}`);
      noOverlap(f, `${a} ${u.toFixed(1)}`, 0.3);
    }
  });
  it('der gezeichnete Seilkraftpfeil ist tangential und hat die Länge S = p y', () => {
    const f = chainScene(0.35, 0.8);
    const rope = shape(f, 'rope')!.pts, S = shape(f, 'S')!.pts, tip = shape(f, 'S-h')!.pts[0];
    const Q = S[0];
    const i = rope.findIndex((p) => p[0] >= Q[0] - 1e-6);
    const slope = (rope[i + 1][1] - rope[i - 1][1]) / (rope[i + 1][0] - rope[i - 1][0]);
    expect((tip[1] - Q[1]) / (tip[0] - Q[0])).toBeCloseTo(slope, 2);
    expect(Math.hypot(tip[0] - Q[0], tip[1] - Q[1])).toBeCloseTo(FK * 220 * f.data.sx, 6);
  });
});

describe('Seilreibung am Element', () => {
  it('alle Bilder liegen in der Zeichnung, Beschriftungen überlappen nicht', () => frames(capstanScene, 6, CAP_H));
});

describe('Trommel', () => {
  it('jede Stellung liegt in der Zeichnung und ist lesbar', () => {
    for (let n = 0.25; n <= 3; n += 0.25) for (const mu of [0.1, 0.3, 0.6]) {
      const f = drumScene(n, mu);
      inside(f, DRUM_H, `${n} ${mu}`);
      noOverlap(f, `${n} ${mu}`, 0.25);
    }
  });
  it('angezeigte Zahlen', () => {
    expect(big(drumScene(0.5, 0.3).data.factor)).toBe('2{,}57');
    expect(big(drumScene(2, 0.3).data.factor)).toBe('43{,}4');
    expect(big(drumScene(3, 0.6).data.factor)).toBe('81\\,612');
  });
});

describe('Schnittmethode', () => {
  it('jede Stellung liegt in der Zeichnung und ist lesbar', () => {
    for (const id of ['schraeg', 'gleich', 'krag'] as const) for (const side of ['links', 'rechts'] as const)
      for (let x = 0.05; x <= 0.951; x += 0.05) {
        const f = schnittScene(id, side, x);
        inside(f, SCH_H, `${id} ${side} ${x}`);
        noOverlap(f, `${id} ${side} ${x.toFixed(2)}`, 0.3);
      }
  });
});

describe('Balkenelement', () => {
  it('alle Bilder liegen in der Zeichnung, Beschriftungen überlappen nicht', () => frames(elementScene, 5, EL_H));
});

describe('Verläufe', () => {
  const types: LoadType[] = ['F', 'q', 'dreieck', 'M'];
  const positions = (t: LoadType) => Array.from({ length: 5 }, (_, i) => RANGE[t][0] + ((RANGE[t][1] - RANGE[t][0]) * i) / 4);
  it('jede Stellung liegt in der Zeichnung und ist lesbar', () => {
    for (const t of types) for (const a of positions(t)) for (let x = 0.01; x <= 0.99; x += 0.07) {
      const f = verlaufScene(t, a, x);
      inside(f, VL_H, `${t} ${a} ${x}`);
      noOverlap(f, `${t} ${a.toFixed(2)} ${x.toFixed(2)}`, 0.3);
    }
  });
  it('die festen Massstäbe reichen für jede Lage', () => {
    for (const t of types) for (const a of positions(t)) {
      const s = simple(loadsOf(t, a)).all;
      for (const x of stations(s)) {
        expect(Math.abs(beyond(s, x).Q)).toBeLessThanOrEqual(SCALE[t].Q + 1e-9);
        expect(Math.abs(beyond(s, x).M)).toBeLessThanOrEqual(SCALE[t].M + 1e-9);
      }
    }
  });
  it('Extrema: Einzelkraft bei a, Dreieckslast bei L/√3', () => {
    expect(extrema(loadsOf('F', 0.6))[0]).toBeCloseTo(0.6, 6);
    expect(extrema(loadsOf('dreieck', 0))[0]).toBeCloseTo(1 / Math.sqrt(3), 4);
    expect(extrema(loadsOf('M', 0.4))).toEqual([]);
  });
});

describe('Kraftpfeile im richtigen Verhältnis', () => {
  // Länge eines Pfeils: vom Schaftanfang bis zur Spitze
  const L = (sc: ReturnType<typeof knotenScene>, key: string) => {
    const a = shape(sc, key)!.pts[0];
    return Math.max(...shape(sc, `${key}-h`)!.pts.map((p) => Math.hypot(p[0] - a[0], p[1] - a[1])));
  };
  it('Ritter: die Lagerkräfte sind halb so lang wie die Last', () => {
    const sc = ritterScene(1, 1);
    expect(L(sc, 'RA')).toBeCloseTo(L(sc, 'F') / 2, 0);
    expect(L(sc, 'RB')).toBeCloseTo(L(sc, 'F') / 2, 0);
  });
  it('Balkenelement: Q links = Q rechts + Gleichlast auf dem Element', () => {
    const sc = elementScene(3, 1);
    expect(L(sc, 'QL')).toBeCloseTo(L(sc, 'QR') + L(sc, 'res'), 0);
  });
  it('Schrank in Ruhe: N = G und F_R = F', () => {
    const sc = cabinetScene(0.3, 1.4, 0.5);
    expect(L(sc, 'N')).toBeCloseTo(L(sc, 'G'), 0);
    expect(L(sc, 'FR')).toBeCloseTo(L(sc, 'F'), -0.5);
  });
});
