import { describe, expect, it } from 'vitest';
import {
  beamReactions, blocks, discWithHole, forceCenter, incline, inclinePowers, ladder, ladderForce, ladderPowers, lineOfAction, rodMoments,
  standing, threeHinge, trapezLoad, twoRods, unknowns, virtualVelocity, type Motion,
} from './calc';
import { clampHole } from './scenes7';

const DEG = Math.PI / 180;
/** Numerisches Integral über [a, b] (Mittelpunktsregel). */
const integ = (f: (x: number) => number, a: number, b: number, n = 4000) => {
  const h = (b - a) / n;
  let s = 0;
  for (let i = 0; i < n; i++) s += f(a + (i + 0.5) * h) * h;
  return s;
};

describe('Kräftemittelpunkt', () => {
  const pts = [{ x: 2, y: 2 }, { x: 7.5, y: 1.5 }, { x: 5, y: 5.5 }], F = [1, 2, 1.5];
  const S = forceCenter(pts, F);
  it('liegt für jede Richtung auf der Wirkungslinie (unabhängig aus der Dyname berechnet)', () => {
    for (let a = 0; a < 360; a += 7) {
      const l = lineOfAction(pts, F, a * DEG);
      expect((S.x - l.p0.x) * l.e.y - (S.y - l.p0.y) * l.e.x).toBeCloseTo(0, 10);
      expect(l.p0.x * l.R.y - l.p0.y * l.R.x).toBeCloseTo(l.M, 10);
    }
  });
  it('Wippe aus dem Skript: 30 kg und 20 kg im Abstand 3 m', () => {
    expect(forceCenter([{ x: 0, y: 0 }, { x: 3, y: 0 }], [30, 20]).x).toBeCloseTo(1.2, 12);
  });
});

describe('Streckenlast', () => {
  it('R ist die Fläche, x_S und y_S der Flächenschwerpunkt', () => {
    for (const [q1, q2] of [[3, 3], [0, 3], [3, 0], [1.5, 3.5], [4, 1]] as const) {
      const L = 6, q = (x: number) => q1 + ((q2 - q1) * x) / L;
      const t = trapezLoad(q1, q2, L);
      const R = integ(q, 0, L);
      expect(t.R).toBeCloseTo(R, 8);
      expect(t.xS).toBeCloseTo(integ((x) => x * q(x), 0, L) / R, 6);
      expect(t.yS).toBeCloseTo(integ((x) => (q(x) * q(x)) / 2, 0, L) / R, 6);
      expect(t.rect.R + t.tri.R).toBeCloseTo(t.R, 12);
      expect(t.rect.R * t.rect.x + t.tri.R * t.tri.x).toBeCloseTo(t.R * t.xS, 12);
    }
  });
  it('Standardfälle', () => {
    expect(trapezLoad(3, 3, 6).xS).toBeCloseTo(3, 12);
    expect(trapezLoad(0, 3, 6).xS).toBeCloseTo(4, 12);
    expect(trapezLoad(3, 0, 6).xS).toBeCloseTo(2, 12);
  });
});

describe('Scheibe mit Loch', () => {
  it('Loch R/2 bei R/2 ist einstellbar und gibt x_S = -R/6', () => {
    expect(clampHole({ x: 0.5, y: 0 }, 0.5)).toEqual({ x: 0.5, y: 0 });
    expect(discWithHole({ x: 0.5, y: 0 }, 0.5).S.x).toBeCloseTo(-1 / 6, 12);
  });
  it('stimmt mit einer Rasterintegration überein', () => {
    const c = { x: 0.3, y: -0.25 }, r = 0.45, n = 1200;
    let A = 0, Mx = 0, My = 0;
    for (let i = 0; i < n; i++) for (let j = 0; j < n; j++) {
      const x = -1 + (2 * (i + 0.5)) / n, y = -1 + (2 * (j + 0.5)) / n;
      if (x * x + y * y > 1 || (x - c.x) ** 2 + (y - c.y) ** 2 < r * r) continue;
      A += 1; Mx += x; My += y;
    }
    const d = discWithHole(c, r);
    expect(d.S.x).toBeCloseTo(Mx / A, 3);
    expect(d.S.y).toBeCloseTo(My / A, 3);
    expect(d.A).toBeCloseTo(A * (2 / n) ** 2, 2);
  });
});

describe('Klotz auf der schiefen Ebene (PdvL)', () => {
  const a = 2, b = 1.6;
  it('jede virtuelle Bewegung gibt Gesamtleistung null', () => {
    for (let al = 5; al <= 55; al += 5) for (const m of ['parallel', 'normal', 'rotation'] as Motion[]) {
      expect(inclinePowers(m, al * DEG, a, b).sum).toBeCloseTo(0, 12);
    }
  });
  it('nur bei den richtigen Bewegungen leisten die erwarteten Kräfte nichts', () => {
    const al = 30 * DEG;
    expect(inclinePowers('parallel', al, a, b).N).toBe(0);
    expect(inclinePowers('normal', al, a, b).N).toBeGreaterThan(0);
    expect(inclinePowers('rotation', al, a, b).G).toBeCloseTo(0, 12);
    expect(inclinePowers('parallel', al, a, b).F).toBeCloseTo(Math.tan(al) * Math.cos(al), 12);
  });
  it('Hauptsatz am Klotz: Kräftesumme und Momentensumme verschwinden, N greift in der Standfläche an', () => {
    for (let al = 5; al <= 55; al += 5) {
      const s = incline(al * DEG, a, b), all = Object.values(s.forces);
      expect(all.reduce((u, k) => u + k.f.t, 0)).toBeCloseTo(0, 12);
      expect(all.reduce((u, k) => u + k.f.n, 0)).toBeCloseTo(0, 12);
      expect(all.reduce((u, k) => u + k.at.t * k.f.n - k.at.n * k.f.t, 0)).toBeCloseTo(0, 12);
      expect(Math.abs(s.xN)).toBeLessThan(a / 2);
    }
  });
  it('virtuelle Geschwindigkeiten der Drehung sind senkrecht auf dem Ortsvektor', () => {
    const v = virtualVelocity('rotation', { t: -1, n: 0.4 });
    expect(v.t * -1 + v.n * 0.4).toBeCloseTo(0, 12);
  });
});

describe('Zwei Stäbe: Hauptsatz am Ganzen genügt nicht', () => {
  it('Momente am Einzelstab sind F·h, entgegengesetzt, und verschwinden nur gestreckt', () => {
    const l = 140, F = 1;
    for (const th of [0, 0.2, 0.6, 0.9]) {
      const m = rodMoments(th, l, F), h = l * Math.sin(th);
      expect(m.AB).toBeCloseTo(-F * h, 9);
      expect(m.BC).toBeCloseTo(F * h, 9);
    }
    expect(rodMoments(0, l, F).AB).toBeCloseTo(0, 12);
  });
  it('Stäbe bleiben starr, Massenmittelpunkt bleibt liegen', () => {
    for (const th of [0, 0.3, 0.87]) {
      const { A, B, C } = twoRods(th, 140);
      expect(Math.hypot(B.x - A.x, B.y - A.y)).toBeCloseTo(140, 9);
      expect(Math.hypot(B.x - C.x, B.y - C.y)).toBeCloseTo(140, 9);
      expect((A.y + B.y) / 2 + (C.y + B.y) / 2).toBeCloseTo(0, 9);
    }
  });
});

describe('Lagertypen', () => {
  it('Zahl der Unbekannten = Zahl der verhinderten Bewegungsmöglichkeiten', () => {
    for (const s of ['los', 'pendel', 'fest', 'ein'] as const) {
      const dofs = [blocks(s, 'quer'), blocks(s, 'ab'), blocks(s, 'dreh')].filter(Boolean).length;
      expect(dofs).toBe(unknowns[s]);
    }
    expect(blocks('los', 'auf')).toBe(false);
    expect(blocks('pendel', 'auf')).toBe(true);
  });
});

describe('Balken auf zwei Auflagern', () => {
  const G = 1, L = 4, Lb = 6;
  it('Kräfte- und Momentengleichgewicht', () => {
    for (let a = 0; a <= 6; a += 0.25) for (const F of [0.5, 1, 2, 3]) {
      const r = beamReactions(a, F, G, L, Lb);
      expect(r.Ay + r.By).toBeCloseTo(G + F, 12);
      expect(r.By * L - G * (Lb / 2) - F * a).toBeCloseTo(0, 12);
      expect(r.lifts).toBe(a > r.aCrit + 1e-9);
    }
  });
  it('Kippgrenze', () => {
    const r = beamReactions(5, 1, G, L, Lb);
    expect(r.aCrit).toBeCloseTo(5, 12);
    expect(r.Ay).toBeCloseTo(0, 12);
  });
});

describe('Standfestigkeit', () => {
  it('N greift bei x = K h / G an: Momente um die Mitte am Boden', () => {
    const r = standing(0.3, 1.2, 1.2, 0.8);
    // Gewicht durch die Mitte (kein Moment), K im Uhrzeigersinn K·h, N = G bei x
    expect(-0.3 * 1.2 + 1 * r.x).toBeCloseTo(0, 12);
  });
  it('die kleinere Grenze entscheidet', () => {
    expect(standing(0.6, 1.5, 1.2, 0.8).state).toBe('kippt'); // K_kipp = 0,4
    expect(standing(0.4, 0.3, 1.2, 0.3).state).toBe('gleitet'); // K_kipp = 2
    expect(standing(0.39, 1.5, 1.2, 0.8).state).toBe('steht');
    expect(standing(0.9, 1.5, 1.2, 0.2).state).toBe('gleitet'); // beide überschritten, Gleiten zuerst
  });
});

describe('Dreigelenkbogen', () => {
  const r = 2, xF = -1, F = 4;
  const s = threeHinge(r, xF, F);
  const moment = (P: { x: number; y: number }, list: { at: { x: number; y: number }; f: { x: number; y: number } }[]) =>
    list.reduce((u, k) => u + (k.at.x - P.x) * k.f.y - (k.at.y - P.y) * k.f.x, 0);
  const A = { at: { x: -r, y: 0 }, f: { x: s.Ax, y: s.Ay } };
  const B = { at: { x: r, y: 0 }, f: { x: s.Bx, y: s.By } };
  const load = { at: { x: xF, y: Math.sqrt(r * r - xF * xF) }, f: { x: 0, y: -F } };
  const CL = { at: { x: 0, y: r }, f: s.C }, CR = { at: { x: 0, y: r }, f: { x: -s.C.x, y: -s.C.y } };
  it('Ganzes System und beide Teile sind im Gleichgewicht', () => {
    for (const list of [[A, B, load], [A, load, CL], [B, CR]]) {
      expect(list.reduce((u, k) => u + k.f.x, 0)).toBeCloseTo(0, 12);
      expect(list.reduce((u, k) => u + k.f.y, 0)).toBeCloseTo(0, 12);
      expect(moment({ x: 0.3, y: 0.7 }, list)).toBeCloseTo(0, 12);
    }
  });
  it('Zahlenwerte und gemeinsamer Schnittpunkt der drei Wirkungslinien', () => {
    expect([s.Ax, s.Ay, s.Bx, s.By]).toEqual([1, 3, -1, 1]);
    expect(s.meet).toEqual({ x: -1, y: 3 });
    // B-Linie geht durch C und durch den Schnittpunkt (Zweikraftkörper)
    expect((s.meet.x - r) * s.By - s.meet.y * s.Bx).toBeCloseTo(0, 12);
    expect((0 - r) * s.By - r * s.Bx).toBeCloseTo(0, 12);
  });
});

describe('Stehleiter (PdvL)', () => {
  const L = 1;
  it('virtuelle Geschwindigkeiten = Ableitung der Lage nach β', () => {
    for (const b of [15, 30, 50]) {
      const h = 1e-6, p = ladder(b * DEG + h, L), m = ladder(b * DEG - h, L), k = ladder(b * DEG, L);
      for (const [pt, v] of [['top', 'vTop'], ['footR', 'vFootR'], ['ropeR', 'vRopeR']] as const) {
        expect((p[pt].x - m[pt].x) / (2 * h)).toBeCloseTo(k[v].x, 6);
        expect((p[pt].y - m[pt].y) / (2 * h)).toBeCloseTo(k[v].y, 6);
      }
    }
  });
  it('Gesamtleistung null genau für S = G tan β', () => {
    for (const b of [15, 30, 45, 55]) {
      expect(ladderPowers(b * DEG, L, 1, ladderForce(b * DEG, 1)).sum).toBeCloseTo(0, 12);
      expect(ladderPowers(b * DEG, L, 1, 0).sum).toBeGreaterThan(0); // ohne Seil spreizt sie sich
      expect(ladderPowers(b * DEG, L, 1, 3).sum).toBeLessThan(0);
    }
  });
  it('Vergleich mit der Momentenbedingung am Holm: N_A L sin β = S (L/2) cos β mit N_A = G/2', () => {
    const b = 35 * DEG;
    expect(0.5 * L * Math.sin(b) - ladderForce(b, 1) * (L / 2) * Math.cos(b)).toBeCloseTo(0, 12);
  });
});
