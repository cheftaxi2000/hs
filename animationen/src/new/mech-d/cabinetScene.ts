/** Schrank schieben: Kippen oder Gleiten. Links der Schrank mit Kräften, rechts das Grenzdiagramm. */
import { add, builder, type P2, type Scene } from './kit';
import { cabinet, mu1Of } from './friction';

export const CAB_H = 278;
const FLOOR = 222, X0 = 62, B = 84, Y_MAX = 1.9, H = Y_MAX * B;
/** Länge eines Kraftpfeils der Grösse G: alle vier Kräfte im selben Massstab. */
export const Gl = 50;
/** Diagramm: x-Achse y/b (0…1,9), y-Achse F/G (0…1,2). */
const DX = 228, DY = 196, DW = 148, DH = 156, FMAX = 1.2;
export const dia = (y: number, F: number): P2 => [DX + (DW * y) / Y_MAX, DY - (DH * F) / FMAX];

export function cabinetScene(F: number, y: number, mu0: number): Scene {
  const sb = builder(CAB_H);
  const c = cabinet(F, y, mu0);
  const xR = X0 + B, cx = X0 + B / 2;
  sb.ground('floor', [16, FLOOR], [196, FLOOR], [0, 1]);
  const rect = (dx: number): P2[] => [[X0 + dx, FLOOR], [xR + dx, FLOOR], [xR + dx, FLOOR - H], [X0 + dx, FLOOR - H]];
  sb.polygon('cab', rect(0), 'md-body');
  // Folge der Überschreitung als gestrichelter Umriss
  if (c.state === 'gleiten') sb.polygon('ghost', rect(22), 'md-ghost');
  if (c.state === 'kippen') {
    const P: P2 = [xR, FLOOR], a = -11 * (Math.PI / 180);
    const rot = ([px, py]: P2): P2 => {
      const dx = px - P[0], dy = P[1] - py;
      return [P[0] + dx * Math.cos(a) - dy * Math.sin(a), P[1] - (dx * Math.sin(a) + dy * Math.cos(a))];
    };
    sb.polygon('ghost', rect(0).map(rot), 'md-ghost');
    sb.arc('tip', P, 44, 112 * (Math.PI / 180), 90 * (Math.PI / 180) - 0.2, 'md-ang', { headCls: 'md-ang-head' });
  }
  // Masse
  sb.line('mb1', [X0, FLOOR + 17], [xR, FLOOR + 17], 'md-dim');
  sb.line('mb2', [X0, FLOOR + 12], [X0, FLOOR + 22], 'md-dim');
  sb.line('mb3', [xR, FLOOR + 12], [xR, FLOOR + 22], 'md-dim');
  sb.label('lb', [X0 + 20, FLOOR + 30], 'b', 'angle');
  const Fy = FLOOR - y * B;
  sb.line('hy', [X0 - 36, Fy], [X0, Fy], 'md-guide');
  sb.line('hyv', [X0 - 30, Fy], [X0 - 30, FLOOR], 'md-dim');
  sb.label('ly', [X0 - 37, (Fy + FLOOR) / 2], 'y', 'angle', 'r');
  // Kräfte
  const fl = Gl * F;
  if (F > 0.001) sb.arrow('F', [X0 - fl, Fy], [X0, Fy], 'md-f', { head: 10 });
  sb.label('lF', [X0 - Math.max(fl, 14) + 4, Fy - 12], String.raw`\v F`, 'force', 'c', F > 0.001 ? 1 : 0);
  const S: P2 = [cx, FLOOR - H / 2];
  sb.circle('S', S, 3.5, 'md-dot-fg');
  sb.arrow('G', S, [cx, S[1] + Gl], 'md-f', { head: 10 });
  sb.label('lG', [cx - 12, S[1] + Gl - 6], String.raw`\v G`, 'force');
  const e = Math.min(c.e, 0.5) * B;
  const Np: P2 = [cx + e, FLOOR];
  sb.arrow('N', [Np[0], FLOOR + Gl], Np, 'md-v', { head: 10 });
  sb.label('lN', [Np[0] + 12, FLOOR + 30], String.raw`\v N`, 'point');
  if (c.state !== 'ruhe' || F > 0.02) {
    // in Ruhe und beim Kippen F_R = F; beim Gleiten die Gleitreibung mu1 N mit angenommenem mu1
    const fr = Gl * (c.state === 'gleiten' ? mu1Of(mu0) : F);
    sb.arrow('FR', add(Np, [-1, -3]), add(Np, [-fr, -3]), 'md-f', { head: 9, o: F > 0.02 ? 1 : 0 });
    sb.label('lFR', [Np[0] - Math.max(fr, 14) - 2, FLOOR - 15], String.raw`\v F_R`, 'force', 'c', F > 0.02 ? 1 : 0);
  }
  if (e > 6 && c.state !== 'gleiten') {
    sb.line('e1', [cx, FLOOR - 24], [cx + e, FLOOR - 24], 'md-dim');
    sb.line('e2', [cx, FLOOR - 28], [cx, FLOOR], 'md-guide');
    sb.line('e3', [cx + e, FLOOR - 28], [cx + e, FLOOR], 'md-guide');
    sb.label('le', [cx + e / 2, FLOOR - 34], 'e', 'angle', 'c', e > 14 ? 1 : 0);
  }
  sb.circle('edge', [xR, FLOOR], 3.5, c.state === 'kippen' ? 'md-dot' : 'md-dot-fg');

  // Grenzdiagramm
  const lim = (v: number) => Math.min(mu0, 1 / (2 * v));
  const ys = Array.from({ length: 77 }, (_, i) => 0.0001 + (Y_MAX * i) / 76);
  sb.polygon('safe', [dia(0, 0), ...ys.map((v) => dia(v, Math.min(lim(v), FMAX))), dia(Y_MAX, 0)], 'md-safe');
  sb.arrow('ax', [DX, DY], [DX + DW + 12, DY], 'md-axis', { head: 7 });
  sb.arrow('ay', [DX, DY], [DX, DY - DH - 12], 'md-axis', { head: 7 });
  sb.label('lax', [DX + DW + 4, DY + 14], String.raw`y/b`, 'muted');
  sb.label('lay', [DX + 9, DY - DH - 10], String.raw`F/G`, 'muted', 'l');
  for (const v of [0.5, 1]) {
    sb.line(`ty${v}`, [DX - 3, dia(0, v)[1]], [DX + 3, dia(0, v)[1]], 'md-axis');
    sb.label(`tly${v}`, [DX - 6, dia(0, v)[1]], v === 1 ? '1' : '0{,}5', 'muted', 'r');
    sb.line(`tx${v}`, [dia(v, 0)[0], DY - 3], [dia(v, 0)[0], DY + 3], 'md-axis');
    sb.label(`tlx${v}`, [dia(v, 0)[0], DY + 13], v === 1 ? '1' : '0{,}5', 'muted');
  }
  // Gleitgrenze und Kippgrenze
  sb.line('slide', dia(0, mu0), dia(Y_MAX, mu0), 'md-limit-slide');
  sb.poly('tipc', ys.filter((v) => 1 / (2 * v) <= FMAX).map((v) => dia(v, 1 / (2 * v))), 'md-limit-tip');
  sb.label('lslide', [dia(0, mu0)[0] + 6, dia(0, mu0)[1] + 11], String.raw`F=\mu_0G`, 'x', 'l', mu0 > 0.18 ? 1 : 0);
  sb.label('ltip', [DX + DW + 2, DY - DH + 22], String.raw`\tfrac{F}{G}=\tfrac{b}{2y}`, 'y', 'r');
  if (c.crossover < Y_MAX) sb.line('cross', dia(c.crossover, 0), dia(c.crossover, mu0), 'md-guide');
  sb.circle('now', dia(y, F), 5, c.state === 'ruhe' ? 'md-dot-ok' : 'md-dot');
  return sb.finish({ state: c.state === 'ruhe' ? 0 : c.state === 'gleiten' ? 1 : 2, e: c.e, f: F, y });
}
