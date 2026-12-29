/** Kettenlinie zwischen zwei gleich hohen Punkten mit Gleichgewicht eines Seilstücks vom Scheitel bis P. */
import { add, builder, polar, type P2, type Scene } from './kit';
import { dimension } from './trussDraw';
import { catenary } from './rope';

export const CHAIN_H = 332;
const CX = 200, YS = 92, SPAN = 220;
/** Kraftmassstab: eine Kraft p·(Länge) wird mit diesem Anteil der Länge gezeichnet. */
export const FK = 0.4;

export function chainScene(a: number, u: number): Scene {
  const sb = builder(CHAIN_H);
  const c = catenary(a);
  const sag = c.sag * SPAN, base = YS + sag + a * SPAN; // Leitlinie
  const P = (x: number): P2 => [CX + x * SPAN, base - c.y(x) * SPAN];
  const xs = Array.from({ length: 81 }, (_, i) => -0.5 + i / 80);
  const A = P(0), L = P(-0.5), R = P(0.5);
  // Leitlinie (x-Achse) und y-Achse
  sb.arrow('xaxis', [28, base], [384, base], 'md-axis');
  sb.arrow('yaxis', [CX, base], [CX, A[1] - 44], 'md-axis');
  sb.label('lx', [380, base - 11], 'x', 'muted');
  sb.label('ly', [CX - 11, A[1] - 44], 'y', 'muted');
  sb.label('lleit', [30, base + 11], String.raw`\text{Leitlinie}`, 'muted', 'l');
  const away = u >= 0 ? -1 : 1; // Masse auf der Seite gegenüber von P
  dimension(sb, 'da', [CX + away * 26, A[1]], [CX + away * 26, base], String.raw`a=\tfrac Hp`, [away * 24, 0.14 * a * SPAN]);
  sb.line('tA', [CX + away * 32, A[1]], A, 'md-guide');
  // Aufhängepunkte
  for (const [k, q, side] of [['L', L, -1], ['R', R, 1]] as const) sb.ground(`g${k}`, [q[0] + side * 3, q[1] - 14], [q[0] + side * 3, q[1] + 14], [side, 0]);
  // Parabel bei gleichem H
  const par = (x: number): P2 => [CX + x * SPAN, YS + c.sagParabola * SPAN * 4 * (0.25 - x * x)];
  sb.poly('parab', xs.map(par), 'md-parab');
  sb.poly('rope', xs.map(P), 'md-rope');
  // Durchhang
  sb.line('chord', L, R, 'md-guide');
  if (sag > 24) dimension(sb, 'df', [CX + away * 56, YS], [CX + away * 56, A[1]], 'f', [away * 9, -0.22 * sag]);
  sb.line('tf', [CX + away * 66, A[1]], A, 'md-guide', sag > 24 ? 1 : 0);

  const x = u / 2, Q = P(x), side = u >= 0 ? 1 : -1;
  const k = FK * SPAN;
  // Seilstück Scheitel–P
  if (Math.abs(u) > 0.03) {
    sb.poly('seg', Array.from({ length: 41 }, (_, i) => P((x * i) / 40)), 'md-rope seg');
    // Gewicht des Stücks im Schwerpunkt seines Bogens
    let sx = 0, sy = 0, len = 0;
    for (let i = 0; i < 40; i++) {
      const p = P((x * i) / 40), q = P((x * (i + 1)) / 40), d = Math.hypot(q[0] - p[0], q[1] - p[1]);
      sx += ((p[0] + q[0]) / 2) * d; sy += ((p[1] + q[1]) / 2) * d; len += d;
    }
    const W: P2 = [sx / len, sy / len];
    const wl = Math.abs(c.s(x)) * k;
    sb.arrow('W', W, [W[0], W[1] + wl], 'md-f', { head: 9 });
    sb.label('lW', [W[0] + side * 12, W[1] + Math.max(wl, 16)], 'ps', 'force', 'c', wl > 12 ? 1 : 0);
    // H am Scheitel: zieht das Stück zur anderen Seite
    sb.arrow('H0', A, [A[0] - side * a * k, A[1]], 'md-f', { head: 9 });
    sb.label('lH0', [A[0] - side * (a * k + 9), A[1] + 12], 'H', 'force');
  }
  // Kräfte im Punkt P
  const H: P2 = [Q[0] + side * a * k, Q[1]];
  const S: P2 = [H[0], Q[1] - Math.abs(c.s(x)) * k];
  if (Math.abs(u) > 0.12) {
    sb.arrow('Hc', Q, H, 'md-f thin', { head: 8 });
    sb.arrow('Vc', H, S, 'md-f thin', { head: 8 });
    sb.label('lHc', [(Q[0] + H[0]) / 2, Q[1] + 13], 'H', 'force', 'c', a * k > 14 ? 1 : 0);
    sb.label('lVc', [H[0] + side * 9, (H[1] + S[1]) / 2 + 2], 'V', 'force', side > 0 ? 'l' : 'r');
  }
  sb.arrow('S', Q, S, 'md-v', { head: 11 });
  sb.label('lS', add(S, [-side * 12, -3]), String.raw`\v S`, 'point');
  sb.line('yline', Q, [Q[0], base], 'md-dim');
  sb.label('lyv', [Q[0] + side * 9, (Math.max(Q[1], A[1]) + base) / 2 + 14], 'y', 'angle', 'c', Math.abs(u) > 0.14 ? 1 : 0);
  sb.circle('P', Q, 4.5, 'md-dot');
  sb.label('lP', add(Q, polar([0, 0], side > 0 ? Math.PI * 0.82 : Math.PI * 0.18, 13)), 'P', 'point', 'c', Math.abs(u) > 0.14 ? 1 : 0);
  sb.circle('A', A, 3.5, 'md-dot-fg');
  sb.label('lA', [A[0] + 9, A[1] + 13], 'A', 'fg', 'c', Math.abs(u) > 0.1 ? 1 : 0);
  return sb.finish({ a, sag: c.sag, sx: c.S(x), v: c.V(x), h: c.H });
}
