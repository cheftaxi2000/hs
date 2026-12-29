/** Klotz auf der schiefen Ebene mit Reibungskegel. */
import { DEG, add, builder, mul, polar, type P2, type Scene } from './kit';
import { incline } from './friction';

export const INCL_H = 322;
const O: P2 = [42, 262];
const BW = 104, BH = 58, G = 86;
export const D0 = 200;

/** d = Abstand des Klotzmittelpunkts vom Drehpunkt längs der Ebene. */
export function inclineScene(alpha: number, mu0: number, d = D0): Scene {
  const sb = builder(INCL_H);
  const r = incline(alpha, mu0);
  const a = alpha * DEG;
  const along = (s: number, h = 0): P2 => add(polar(O, a, s), mul([-Math.sin(a), -Math.cos(a)], h));
  // Ebene
  sb.line('floor', O, [386, O[1]], 'md-thin');
  sb.ground('plane', O, along(332), [Math.sin(a), Math.cos(a)]);
  if (alpha > 2) {
    sb.arc('alpha', O, 46, 0, a, 'md-ang');
    sb.label('lalpha', polar(O, a / 2, 60), String.raw`\alpha`, 'angle', 'c', alpha > 9 ? 1 : 0);
  }
  // Klotz
  sb.polygon('block', [along(d - BW / 2), along(d + BW / 2), along(d + BW / 2, BH), along(d - BW / 2, BH)], 'md-body');
  const S = along(d, BH / 2);
  const P = along(d - (BH / 2) * Math.tan(a)); // Lot vom Schwerpunkt trifft die Ebene
  const nAng = a + Math.PI / 2; // äussere Normale
  // Reibungskegel
  const rho = r.rho0 * DEG;
  const CL = 106;
  sb.polygon('cone', [P, ...Array.from({ length: 9 }, (_, i) => polar(P, nAng - rho + (2 * rho * i) / 8, CL))], 'md-cone');
  sb.line('cone1', P, polar(P, nAng - rho, CL + 8), 'md-cone-edge');
  sb.line('cone2', P, polar(P, nAng + rho, CL + 8), 'md-cone-edge');
  sb.line('normal', P, polar(P, nAng, CL + 14), 'md-guide');
  sb.label('lrho', polar(P, nAng + rho, CL + 17), String.raw`\rho_0`, 'angle');

  // Kräfte
  const Nv = polar(P, nAng, G * r.N);
  const Fv = polar(P, a, G * r.FR);
  const Rv: P2 = [Nv[0] + Fv[0] - P[0], Nv[1] + Fv[1] - P[1]];
  if (r.FR > 0.03) {
    sb.line('par1', Nv, Rv, 'md-guide');
    sb.line('par2', Fv, Rv, 'md-guide');
  }
  sb.arrow('N', P, Nv, 'md-f thin');
  sb.arrow('FR', P, Fv, 'md-f thin');
  sb.arrow('R', P, Rv, 'md-v', { head: 11 });
  sb.circle('S', S, 3.5, 'md-dot-fg');
  sb.arrow('G', S, [S[0], S[1] + G], 'md-f', { head: 11 });
  sb.label('lG', [S[0] + 13, S[1] + G - 8], String.raw`\v G`, 'force');
  sb.label('lR', add(Rv, [13, -5]), String.raw`\v R`, 'point');
  sb.label('lN', add(Nv, [-13, 2]), String.raw`\v N`, 'force', 'c', alpha > 8 ? 1 : 0);
  sb.label('lFR', add(Fv, polar([0, 0], a - Math.PI / 2, 15)), String.raw`\v F_R`, 'force', 'c', r.FR > 0.12 ? 1 : 0);
  if (r.slides) {
    const h = BH / 2 + 4, x0 = d - BW / 2 - 12;
    sb.arrow('acc', along(x0, h), along(x0 - 46, h), 'md-unk');
    sb.label('lacc', along(x0 - 26, h + 17), String.raw`\v a`, 'fg');
  }
  return sb.finish({ slides: r.slides ? 1 : 0, alpha, ratio: r.ratio });
}
