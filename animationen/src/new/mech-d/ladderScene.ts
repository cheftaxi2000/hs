/** Leiter an glatter Wand auf rauem Boden: die Bodenkraft muss im Reibungskegel bleiben. */
import { DEG, builder, polar, type P2, type Scene } from './kit';
import { ladder } from './friction';

export const LAD_H = 300;
const WX = 100, FY = 236, L = 210;

export function ladderScene(alpha: number, s: number, P: number, mu0: number): Scene {
  const sb = builder(LAD_H);
  const r = ladder(alpha, s, P, mu0);
  const a = alpha * DEG;
  const A: P2 = [WX + L * Math.cos(a), FY];
  const B: P2 = [WX, FY - L * Math.sin(a)];
  const at = (u: number): P2 => [A[0] + (B[0] - A[0]) * u, A[1] + (B[1] - A[1]) * u];
  sb.ground('floor', [WX, FY], [372, FY], [0, 1]);
  sb.ground('wall', [WX, 10], [WX, FY], [-1, 0]);
  // Reibungskegel in A
  const rho = r.rho0 * DEG, up = Math.PI / 2, CL = 116;
  sb.polygon('cone', [A, ...Array.from({ length: 9 }, (_, i) => polar(A, up - rho + (2 * rho * i) / 8, CL))], 'md-cone');
  sb.line('cone1', A, polar(A, up - rho, CL), 'md-cone-edge');
  sb.line('cone2', A, polar(A, up + rho, CL), 'md-cone-edge');
  sb.line('plumb', A, [A[0], A[1] - CL - 6], 'md-guide');
  sb.label('lrho', polar(A, up - rho, CL + 11), String.raw`\rho_0`, 'angle');
  // Leiter
  const n: P2 = [Math.sin(a) * 6, -Math.cos(a) * 6]; // quer zur Leiter
  const q = (p: P2, k: number): P2 => [p[0] + n[0] * k, p[1] + n[1] * k];
  sb.line('rail1', q(A, 1), q(B, 1), 'md-ladder');
  sb.line('rail2', q(A, -1), q(B, -1), 'md-ladder');
  for (let i = 1; i < 10; i++) sb.line(`rung${i}`, q(at(i / 10), 1), q(at(i / 10), -1), 'md-thin');
  if (r.slips) {
    // gestrichelt: so rutscht die Leiter weg
    const a2 = Math.max(a - 14 * DEG, 0.25);
    sb.line('ghost', [WX + L * Math.cos(a2), FY], [WX, FY - L * Math.sin(a2)], 'md-ghost');
  }
  sb.arc('alpha', A, 30, Math.PI - a, Math.PI, 'md-ang');
  sb.label('lalpha', polar(A, Math.PI - a / 2, 43), String.raw`\alpha`, 'angle');
  // Person
  if (P > 0) {
    const C = at(s);
    sb.circle('head', [C[0] + 4, C[1] - 27], 5.5, 'md-person');
    sb.line('torso', [C[0] + 4, C[1] - 21], [C[0] + 2, C[1] - 7], 'md-person');
    sb.line('leg1', [C[0] + 2, C[1] - 7], C, 'md-person');
    sb.line('leg2', [C[0] + 2, C[1] - 7], [C[0] + 9, C[1] - 1], 'md-person');
  }
  // Kräfte: N_A hat immer dieselbe Länge, alle anderen im selben Massstab
  const k = 84 / r.NA;
  const xW = at(r.sW)[0];
  const K: P2 = [xW, B[1]];
  sb.line('lineW', [xW, B[1] - 12], [xW, FY - 6], 'md-guide');
  sb.line('lineB', B, [Math.max(xW, A[0]) + 12, B[1]], 'md-guide');
  sb.line('lineA', A, K, 'md-guide');
  sb.circle('K', K, 3.5, 'md-dot');
  sb.label('lK', [K[0] + 10, K[1] + 12], 'K', 'point');
  const G = at(0.5);
  sb.circle('Gp', G, 3, 'md-dot-fg');
  sb.arrow('G', G, [G[0], G[1] + k * 1], 'md-f', { head: 9 });
  // G und P werden auf verschiedenen Seiten beschriftet, damit sich die Namen nicht treffen
  const side = P > 0 && s >= 0.5 ? 1 : -1;
  sb.label('lG', [G[0] + 11 * side, G[1] + Math.min(Math.max(k, 24), 48) - 2], String.raw`\v G`, 'force', 'c', k > 16 ? 1 : 0);
  if (P > 0) {
    const C = at(s);
    sb.arrow('P', C, [C[0], C[1] + k * P], 'md-f', { head: 9 });
    sb.label('lP', [C[0] - 11 * side, C[1] + k * P - 4], String.raw`\v P`, 'force');
  }
  sb.arrow('NB', B, [B[0] + Math.max(k * r.NB, 4), B[1]], 'md-f', { head: 9 });
  sb.label('lNB', [B[0] + Math.max(k * r.NB, 4) / 2 + 4, B[1] - 13], String.raw`\v N_B`, 'force');
  const RA: P2 = [A[0] - k * r.NB, A[1] - k * r.NA];
  sb.arrow('NA', A, [A[0], RA[1]], 'md-f thin', { head: 8 });
  sb.arrow('FR', A, [RA[0], A[1]], 'md-f thin', { head: 8 });
  sb.arrow('RA', A, RA, 'md-v', { head: 11 });
  sb.label('lRA', [RA[0] - 4, RA[1] - 12], String.raw`\v R_A`, 'point');
  sb.label('lNA', [A[0] + 14, RA[1] + 14], String.raw`\v N_A`, 'force');
  // F_R weicht dem Gewichtspfeil aus, wenn die Person unten am Boden steht
  const mFR = (A[0] + RA[0]) / 2, Px = at(s)[0];
  const crowded = P > 0 && at(s)[1] + k * P > FY + 6 && Math.abs(Px - mFR) < 13;
  sb.label('lFR', [crowded ? Px - 14 : mFR, A[1] + 17], String.raw`\v F_R`, 'force');
  sb.label('lA', [A[0] + 12, A[1] + 16], 'A', 'fg');
  sb.label('lB', [B[0] - 13, B[1] - 6], 'B', 'fg');
  return sb.finish({ slips: r.slips ? 1 : 0, ratio: r.ratio, beta: r.beta });
}
