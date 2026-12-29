import { describe, expect, it } from 'vitest';
import * as M from './math';

const d = (f: (x: number) => number, x: number, h = 1e-5) => (f(x + h) - f(x - h)) / (2 * h);
const xs = M.lin(0.1, 6.1, 13);

describe('Zykloide', () => {
  it('Geschwindigkeit ist die Ableitung der Bahn und die Summe aus Mittelpunkt und Drehung', () => {
    for (const b of [0.5, 1, 1.5]) for (const t of xs) {
      const v = M.cycVel(t, b), s = M.cycSpin(t, b);
      expect(v[0]).toBeCloseTo(d((u) => M.cycPoint(u, b)[0], t), 6);
      expect(v[1]).toBeCloseTo(d((u) => M.cycPoint(u, b)[1], t), 6);
      expect([1 + s[0], s[1]]).toEqual(v);
      expect(Math.hypot(...v)).toBeCloseTo(Math.sqrt(1 - 2 * b * Math.cos(t) + b * b), 10);
    }
  });
  it('Spitze: bei t = 0 und 2π steht der Randpunkt, oben ist er doppelt so schnell wie der Mittelpunkt', () => {
    expect(Math.hypot(...M.cycVel(0))).toBeCloseTo(0, 12);
    expect(Math.hypot(...M.cycVel(2 * Math.PI))).toBeCloseTo(0, 12);
    expect(Math.hypot(...M.cycVel(Math.PI))).toBeCloseTo(2, 12);
  });
});

describe('Krümmungskreis und Evolute', () => {
  it('Krümmung stimmt mit der allgemeinen Formel, Mittelpunkt liegt auf der Evolute im Abstand 1/k', () => {
    const X = (t: number) => M.ellPoint(t)[0], Y = (t: number) => M.ellPoint(t)[1];
    for (const t of xs) {
      const x1 = d(X, t), y1 = d(Y, t), x2 = d((u) => d(X, u, 1e-4), t, 1e-4), y2 = d((u) => d(Y, u, 1e-4), t, 1e-4);
      expect(M.ellCurvature(t)).toBeCloseTo((x1 * y2 - x2 * y1) / (x1 * x1 + y1 * y1) ** 1.5, 4);
      const c = M.ellCenter(t), e = M.ellEvolute(t), p = M.ellPoint(t);
      expect(c[0]).toBeCloseTo(e[0], 10);
      expect(c[1]).toBeCloseTo(e[1], 10);
      expect(Math.hypot(c[0] - p[0], c[1] - p[1])).toBeCloseTo(1 / M.ellCurvature(t), 10);
      expect((c[0] - p[0]) * x1 + (c[1] - p[1]) * y1).toBeCloseTo(0, 6); // Radius steht senkrecht auf der Tangente
    }
  });
  it('Extremwerte b²/a und a²/b', () => {
    expect(1 / M.ellCurvature(0)).toBeCloseTo(1.25 ** 2 / 2, 12);
    expect(1 / M.ellCurvature(Math.PI / 2)).toBeCloseTo(4 / 1.25, 12);
  });
});

describe('Riemann-Summen', () => {
  it('Integral 22/3', () => expect(M.simpson(M.rf, 0, 4)).toBeCloseTo(M.R_INT, 10));
  it('Untersumme ≤ Integral ≤ Obersumme, Abstand geht gegen 0', () => {
    for (let n = 1; n <= 80; n++) {
      expect(M.lowerSum(n)).toBeLessThanOrEqual(M.R_INT + 1e-12);
      expect(M.upperSum(n)).toBeGreaterThanOrEqual(M.R_INT - 1e-12);
    }
    expect(M.upperSum(80) - M.lowerSum(80)).toBeLessThan(0.3);
    expect(M.upperSum(4000) - M.lowerSum(4000)).toBeLessThan(0.006);
  });
  it('min und max jedes Streifens sind echt', () => {
    for (const n of [1, 3, 7, 16]) for (const q of M.strips(n)) {
      const v = M.lin(q.x0, q.x1, 2000).map(M.rf);
      expect(q.min).toBeCloseTo(Math.min(...v), 5);
      expect(q.max).toBeCloseTo(Math.max(...v), 5);
    }
  });
});

describe('Hauptsatz', () => {
  it('F(x) ist das Integral von f ab 0 und F′ = f', () => {
    for (const x of xs) {
      expect(M.hF(x)).toBeCloseTo(M.simpson(M.hf, 0, x), 9);
      expect(d(M.hF, x)).toBeCloseTo(M.hf(x), 8);
    }
  });
  it('Vorzeichenwechsel von f', () => { for (const z of M.H_ZEROS) expect(M.hf(z)).toBeCloseTo(0, 12); });
});

describe('Partielle Integration', () => {
  it('Flächen: [uv] = ∫u v′ + ∫u′ v', () => {
    const { uv, udv, vdu } = M.partial();
    expect(udv).toBeCloseTo(M.simpson(Math.exp, M.PI_A, M.PI_B), 9);
    expect(vdu).toBeCloseTo(M.simpson((x) => Math.exp(x) * x, M.PI_A, M.PI_B), 9);
    expect([uv.toFixed(2), udv.toFixed(2), vdu.toFixed(2)]).toEqual(['5.08', '2.56', '2.52']);
  });
});

describe('Substitution', () => {
  it('Wert', () => {
    expect(M.simpson(M.subIntegrand, 0, 2)).toBeCloseTo(M.SUB_VALUE, 10);
    expect(M.simpson(M.subF, 0, 4)).toBeCloseTo(M.SUB_VALUE, 10);
  });
  it('jeder Streifen behält bei jedem Zwischenstand seine Fläche; die Höhe liegt auf der Kurve', () => {
    for (const s of [0, 0.3, 0.7, 1]) M.subStrips(10, s).forEach((q, i) => {
      expect((q.X1 - q.X0) * q.h).toBeCloseTo(M.subStrips(10, 0)[i].area, 12);
      expect(q.h).toBeCloseTo(M.subHeight(q.xm, s), 10);
    });
  });
  it('am Ende ist die Höhe f(u) und die Breite g′·Δx', () => {
    for (const q of M.subStrips(10, 1)) {
      expect(q.h).toBeCloseTo(M.subF(q.xm ** 2), 12);
      expect(q.X1 - q.X0).toBeCloseTo(2 * q.xm * 0.2, 12);
    }
  });
  it('auch die Kurve behält bei jedem Zwischenstand die Fläche', () => {
    for (const s of [0.25, 0.5, 0.9]) {
      const area = M.simpson((x) => M.subHeight(x, s) * (1 - s + 2 * s * x), 0, 2);
      expect(area).toBeCloseTo(M.SUB_VALUE, 8);
    }
  });
});

describe('Polarfläche', () => {
  it('exakter Wert', () => expect(M.simpson((p) => 0.5 * M.polR(p) ** 2, M.POL.from, M.POL.to)).toBeCloseTo(M.POL_AREA, 10));
  it('Sektorsumme konvergiert', () => {
    expect(M.sectorSum(1000)).toBeCloseTo(M.POL_AREA, 5);
    expect(M.POL_AREA).toBeCloseTo(7.30, 2);
  });
});

describe('Bogenlänge', () => {
  it('Polygonlänge wächst bei Verdoppeln gegen 8', () => {
    expect(M.polygonLength(1)).toBeCloseTo(2 * Math.PI, 12);
    let last = 0;
    for (const n of [1, 2, 4, 8, 16, 32, 64]) { const l = M.polygonLength(n); expect(l).toBeGreaterThan(last); expect(l).toBeLessThan(8); last = l; }
    expect(M.polygonLength(4000)).toBeCloseTo(M.ARC_LENGTH, 5);
    for (let n = 1; n <= 48; n++) expect(M.polygonLength(n)).toBeLessThan(8);
  });
});

describe('Potenzreihe von 1/(1+x²)', () => {
  it('Koeffizienten sind f^(k)(x0)/k!', () => {
    for (const x0 of [-1.5, 0, 0.5, 2]) {
      const c = M.lorentzCoeffs(x0, 3), f = M.lorentz;
      expect(c[0]).toBeCloseTo(f(x0), 12);
      expect(c[1]).toBeCloseTo(d(f, x0), 6);
      expect(c[2]).toBeCloseTo(d((u) => d(f, u, 1e-4), x0, 1e-4) / 2, 4);
    }
  });
  it('innerhalb von ρ konvergiert die Reihe gegen f, ausserhalb läuft sie weg', () => {
    for (const x0 of [-2, -0.75, 0, 1, 2]) {
      const c = M.lorentzCoeffs(x0, 400), rho = M.radius(x0);
      for (const s of [-1, 1]) {
        expect(M.polyAt(c, s * 0.9 * rho)).toBeCloseTo(M.lorentz(x0 + s * 0.9 * rho), 8);
      }
      const big = Math.max(Math.abs(M.polyAt(c.slice(0, 397), 1.15 * rho)), Math.abs(M.polyAt(c.slice(0, 398), 1.15 * rho)), Math.abs(M.polyAt(c.slice(0, 399), 1.15 * rho)));
      expect(big).toBeGreaterThan(1e3);
    }
  });
});

describe('Taylor', () => {
  const ids: M.TaylorId[] = ['sin', 'cos', 'exp', 'ln'];
  it('Koeffizienten: Näherung nahe 0 ist sehr genau', () => {
    for (const id of ids) expect(M.taylorAt(id, 12, 0.3)).toBeCloseTo(M.TAYLOR_F[id](0.3), 6);
  });
  it('die Schranke für ln(1+x) bleibt auch links von 0 brauchbar und gültig', () => {
    for (const x of [-0.9, -0.5, -0.1]) {
      for (const n of [1, 5, 15]) {
        const err = Math.abs(M.TAYLOR_F.ln(x) - M.taylorAt('ln', n, x));
        const bound = M.taylorBound('ln', n, x);
        expect(err).toBeLessThanOrEqual(bound * (1 + 1e-9) + 1e-12); // 1e-12: Rundungsrauschen
        expect(bound).toBeLessThan(10);
      }
    }
  });
  it('der wirkliche Fehler liegt unter der Lagrange-Schranke', () => {
    for (const id of ids) for (let n = 0; n <= 15; n++) for (const x of [-0.8, -0.3, 0.4, 0.9, 1.7, 3]) {
      if (id === 'ln' && x <= -1) continue;
      expect(Math.abs(M.TAYLOR_F[id](x) - M.taylorAt(id, n, x))).toBeLessThanOrEqual(M.taylorBound(id, n, x) * (1 + 1e-9) + 1e-12);
    }
  });
  it('brauchbares Intervall', () => {
    const [a, b] = M.goodInterval('sin', 5, -7, 7, 0.1);
    expect(a).toBeCloseTo(-b, 2);
    expect(Math.abs(Math.sin(b) - M.taylorAt('sin', 5, b))).toBeLessThanOrEqual(0.1);
    expect(M.goodInterval('ln', 40, -0.999, 3, 0.1)[1]).toBeLessThan(1.3);
  });
});

describe('Rotationskörper', () => {
  it('Scheiben: 8π, Innensumme π(8 − 2Δx)', () => {
    expect(Math.PI * M.simpson((x) => x, 0, 4)).toBeCloseTo(M.DISK_V, 10);
    for (const n of [8, 16, 32]) expect(M.diskSum(n)).toBeCloseTo(Math.PI * (8 - 8 / n), 10);
  });
  it('Schalen: 2π∫x f = 64π/15', () => {
    expect(2 * Math.PI * M.simpson((x) => x * M.shellF(x), 0, 2)).toBeCloseTo(M.SHELL_V, 10);
    expect(M.shellSum(400)).toBeCloseTo(M.SHELL_V, 3);
    expect(M.shellSum(10)).toBeCloseTo(M.SHELL_V, 0);
  });
  it('Aufrollen erhält die Länge und schliesst bei beta = 1 den Kreis', () => {
    const r = 0.75;
    for (const beta of [0, 0.4, 1]) {
      const pts = M.lin(-Math.PI * r, Math.PI * r, 4000).map((u) => M.unroll(r, beta, u).p);
      const len = pts.slice(1).reduce((s, p, i) => s + Math.hypot(p[0] - pts[i][0], p[1] - pts[i][1]), 0);
      expect(len).toBeCloseTo(2 * Math.PI * r, 5);
    }
    for (const u of [-2, 0, 1.3]) expect(Math.hypot(...M.unroll(r, 1, u).p)).toBeCloseTo(r, 12);
  });
});

describe('uneigentliche Integrale', () => {
  it('abgeschnittene Flächen', () => {
    for (const p of [0.5, 1, 1.5, 2.4]) {
      expect(M.cutArea('inf', p, 1)).toBeCloseTo(M.simpson((x) => x ** -p, 1, 10), 6);
      expect(M.cutArea('null', p, 1)).toBeCloseTo(M.simpson((x) => x ** -p, 0.1, 1, 20000), 6);
    }
  });
  it('Grenzwerte', () => {
    expect(M.improperLimit('inf', 2)).toBe(1);
    expect(M.improperLimit('inf', 1)).toBe(Infinity);
    expect(M.improperLimit('null', 0.5)).toBe(2);
    expect(M.improperLimit('null', 1)).toBe(Infinity);
    expect(M.cutArea('inf', 2, 8)).toBeCloseTo(1, 7);
    expect(M.cutArea('null', 0.5, 16)).toBeCloseTo(2, 7);
  });
});

describe('fest angezeigte Zahlen', () => {
  it('Schale, Scheibe und Streifenbreite', () => {
    expect(2 * Math.PI * 0.75 * M.shellF(0.75) * 0.2).toBeCloseTo(1.41, 2);
    expect(Math.PI * 1.5 ** 2 * 0.5).toBeCloseTo(3.53, 2);
    expect(M.subPos(1.4, 1) - M.subPos(1.2, 1)).toBeCloseTo(0.52, 12);
    expect(M.SUB_VALUE).toBeCloseTo(3.46, 2);
  });
  it('Streckenzug wächst mit jeder zusätzlichen Strecke', () => {
    for (let n = 2; n <= 48; n++) expect(M.polygonLength(n)).toBeGreaterThan(M.polygonLength(n - 1));
  });
});
