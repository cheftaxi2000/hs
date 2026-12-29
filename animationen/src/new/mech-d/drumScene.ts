/** Seil mehrfach um eine Trommel: Seildicke zeigt die Seilkraft, rechts S(φ)/S₁. */
import { add, builder, mul, polar, type P2, type Scene } from './kit';
import { capstan } from './rope';

export const DRUM_H = 272;
const C: P2 = [112, 136], R = 48, GAP = 8;
/** Diagramm: x = Umschlingungen 0…3, y = S/S₁ von 0 bis zum aktuellen Endwert. */
const GX = 240, GY = 222, GW = 132, GH = 166;
export const graph = (turns: number, ratio: number, max: number): P2 => [GX + (GW * turns) / 3, GY - (GH * ratio) / max];

/** Zahl mit sinnvoll vielen Stellen, deutsch, mit Tausenderabstand (TeX). */
export function big(x: number): string {
  if (x < 9.995) return x.toFixed(2).replace('.', '{,}');
  if (x < 99.95) return x.toFixed(1).replace('.', '{,}');
  return String(Math.round(x)).replace(/\B(?=(\d{3})+(?!\d))/g, '\\,');
}

export function drumScene(turns: number, mu: number): Scene {
  const sb = builder(DRUM_H);
  const alpha = turns * 2 * Math.PI;
  const factor = capstan(mu, alpha);
  // Seilweg: φ läuft von 0 (bei S₁) bis α (bei S₂); Winkel auf der Trommel α−φ, im Uhrzeigersinn
  const r = (phi: number) => R + 2.5 + GAP * ((alpha - phi) / (2 * Math.PI));
  const at = (phi: number) => polar(C, alpha - phi, r(phi));
  sb.circle('drum', C, R, 'md-body');
  sb.circle('axis', C, 3.5, 'md-dot-fg');
  const n = Math.max(24, Math.round(turns * 48));
  const level = (phi: number) => `md-tens md-w${1 + Math.floor(3.999 * ((capstan(mu, phi) - 1) / Math.max(factor - 1, 1e-9)))}`;
  for (let i = 0; i < n; i++) {
    const a = (alpha * i) / n, b = (alpha * (i + 1)) / n;
    sb.poly(`t${i}`, [at(a), at((a + b) / 2), at(b)], level((a + b) / 2));
  }
  // freie Enden, tangential
  const P1 = at(0), th = alpha;
  const out1: P2 = [-Math.sin(th), -Math.cos(th)]; // entgegen der Laufrichtung (Bildkoordinaten)
  const Q1 = add(P1, mul(out1, 16));
  sb.line('end1', P1, Q1, 'md-tens md-w1');
  const P2_ = at(alpha), Q2: P2 = [P2_[0], P2_[1] + 24];
  sb.line('end2', P2_, Q2, 'md-tens md-w4');
  const L2 = 62, L1 = Math.max(11, L2 / factor);
  sb.arrow('S1', Q1, add(Q1, mul(out1, L1)), 'md-f', { head: 9 });
  sb.arrow('S2', Q2, [Q2[0], Q2[1] + L2], 'md-f', { head: 12 });
  const side: P2 = [-out1[1], out1[0]];
  sb.label('lS1', add(add(Q1, mul(out1, L1 / 2)), mul(side, 13)), 'S_1', 'force');
  sb.label('lS2', [Q2[0] + 15, Q2[1] + L2 - 16], 'S_2', 'force');
  // Diagramm
  sb.arrow('ax', [GX, GY], [GX + GW + 16, GY], 'md-axis', { head: 7 });
  sb.arrow('ay', [GX, GY], [GX, GY - GH - 18], 'md-axis', { head: 7 });
  sb.label('lay', [GX + 9, GY - GH - 30], String.raw`S/S_1`, 'muted', 'l');
  for (const k of [1, 2, 3]) {
    const x = graph(k, 0, 1)[0];
    sb.line(`tx${k}`, [x, GY - 3], [x, GY + 3], 'md-axis');
    sb.label(`tl${k}`, [x, GY + 13], String(k), 'muted');
  }
  sb.label('lax', [GX + GW / 2, GY + 30], String.raw`\text{Umschlingungen }\alpha/2\pi`, 'muted');
  const m = Math.max(factor, 1);
  const pts = Array.from({ length: 121 }, (_, i) => graph((turns * i) / 120, capstan(mu, (alpha * i) / 120), m));
  sb.poly('curve', pts, 'md-exp');
  const one = graph(0, 1, m)[1], top = graph(0, m, m)[1];
  sb.line('topg', [GX, top], graph(turns, m, m), 'md-guide');
  sb.line('drop', graph(turns, 0, m), graph(turns, m, m), 'md-guide');
  sb.label('ltop', [GX - 6, top], big(factor), 'force', 'r');
  sb.line('oneT', [GX - 3, one], [GX + 3, one], 'md-axis');
  sb.label('lone', [GX - 6, one], '1', 'muted', 'r', one - top > 16 ? 1 : 0);
  sb.circle('now', graph(turns, m, m), 4.5, 'md-dot');
  return sb.finish({ factor, turns });
}
