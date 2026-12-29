/**
 * Herleitung der Seilreibungsformel am Element.
 * 0 Trommel, S1 und S2 · 1 Element herausgeschnitten · 2 radial · 3 tangential · 4 Haftgrenze · 5 integriert
 */
import { ease, seg } from '../../viz/anim/geometry';
import { DEG, add, builder, polar, type P2, type Scene } from './kit';
import { capstan } from './rope';

export const CAP_H = 338;
export const MU = 0.3;
const DC: P2 = [200, 150], DR = 70;
/** Vergrössertes Element: Mittelpunkt, Radius, halber Öffnungswinkel (stark überzeichnet). */
export const EC: P2 = [200, 298], ER = 150, HALF = 26 * DEG;

const ring = (c: P2, r: number, a0: number, a1: number, n = 48): P2[] => Array.from({ length: n + 1 }, (_, i) => polar(c, a0 + ((a1 - a0) * i) / n, r));

export function capstanScene(step: number, t: number): Scene {
  const sb = builder(CAP_H);
  const zoom = step >= 1 && step <= 4;

  if (!zoom) {
    sb.circle('drum', DC, DR, 'md-body');
    sb.circle('axis', DC, 3.5, 'md-dot-fg');
    // Seil: links herauf, oben herum, rechts hinunter (alpha = 180°)
    if (step === 0) {
      sb.line('ropeL', [DC[0] - DR, DC[1]], [DC[0] - DR, DC[1] + 66], 'md-rope');
      sb.poly('ropeT', ring(DC, DR + 1.5, Math.PI, 0), 'md-rope');
      sb.line('ropeR', [DC[0] + DR, DC[1]], [DC[0] + DR, DC[1] + 66], 'md-rope');
    } else {
      // Seilkraft wächst: Dicke entspricht S(phi)
      sb.line('ropeL', [DC[0] - DR, DC[1]], [DC[0] - DR, DC[1] + 66], 'md-tens md-w1');
      const n = 30, grow = ease(seg(t, 0.1, 0.8));
      for (let i = 0; i < n; i++) {
        const f = (i + 0.5) / n;
        const lvl = f <= grow ? Math.min(4, 1 + Math.floor(((capstan(MU, f * Math.PI) - 1) / (capstan(MU, Math.PI) - 1)) * 3.999)) : 0;
        sb.poly(`t${i}`, ring(DC, DR + 1.5, Math.PI * (1 - i / n), Math.PI * (1 - (i + 1) / n), 4), lvl ? `md-tens md-w${lvl}` : 'md-rope');
      }
      sb.line('ropeR', [DC[0] + DR, DC[1]], [DC[0] + DR, DC[1] + 66], grow > 0.95 ? 'md-tens md-w4' : 'md-rope');
    }
    const L1 = 34, L2 = L1 * capstan(MU, Math.PI);
    sb.arrow('S1', [DC[0] - DR, DC[1] + 66], [DC[0] - DR, DC[1] + 66 + L1], 'md-f', { head: 11 });
    sb.arrow('S2', [DC[0] + DR, DC[1] + 66], [DC[0] + DR, DC[1] + 66 + L2], 'md-f', { head: 11 });
    sb.label('lS1', [DC[0] - DR - 15, DC[1] + 90], 'S_1', 'force');
    sb.label('lS2', [DC[0] + DR + 15, DC[1] + 110], 'S_2', 'force');
    sb.arc('alpha', DC, 27, 0, Math.PI, 'md-ang');
    sb.label('lalpha', [DC[0], DC[1] - 39], String.raw`\alpha`, 'angle');
    sb.label('lmu', [DC[0], DC[1] + 24], String.raw`\mu_0`, 'fg');
    // Richtung, in die das Seil rutschen will
    sb.arc('slip', DC, DR + 15, 70 * DEG, 25 * DEG, 'md-unk', { headCls: 'md-unk-head' });
    sb.label('lslip', polar(DC, 48 * DEG, DR + 22), String.raw`\text{will rutschen}`, 'muted', 'l', step === 0 ? 1 : 0);
    if (step === 0) sb.box('q', [200, 20], [{ tex: String.raw`S_2>S_1:\ \text{wie gross darf }S_2\text{ werden?}` }], 'c', ease(seg(t, 0.3, 0.8)));
    else sb.box('res', [200, 28], [{ tex: String.raw`S_2\le S_1\,e^{\mu_0\alpha}`, ink: 'force' }, { tex: String.raw`\mu_0=0{,}3,\ \alpha=\pi:\quad e^{\mu_0\alpha}\approx 2{,}57` }], 'c', ease(seg(t, 0.55, 0.9)));
    return sb.finish({ step, ratio: capstan(MU, Math.PI) });
  }

  // vergrössertes Element
  const o = step === 1 ? ease(seg(t, 0, 0.5)) : 1;
  const a1 = Math.PI / 2 + HALF, a2 = Math.PI / 2 - HALF;
  sb.poly('surf', ring(EC, ER - 2.5, Math.PI / 2 + HALF + 16 * DEG, Math.PI / 2 - HALF - 16 * DEG), 'md-thin', o);
  sb.poly('elem', ring(EC, ER, a1, a2), 'md-rope seg-el', o);
  const L: P2 = polar(EC, a1, ER), R: P2 = polar(EC, a2, ER), T: P2 = polar(EC, Math.PI / 2, ER);
  sb.line('rL', EC, L, 'md-guide', o);
  sb.line('rR', EC, R, 'md-guide', o);
  sb.arc('dphi', EC, 46, a2, a1, 'md-ang', { o });
  sb.label('ldphi', [EC[0], EC[1] - 60], String.raw`\mathrm d\varphi`, 'angle', 'c', o);
  const S = 74, dS = 26;
  const tL = a1 + Math.PI / 2, tR = a2 - Math.PI / 2; // Tangenten, vom Element weg
  const EL = polar(L, tL, S), ER_ = polar(R, tR, S + dS);
  const g = step === 1 ? ease(seg(t, 0.3, 0.9)) : 1;
  sb.arrow('S', L, EL, 'md-f', { grow: g, head: 11 });
  sb.arrow('SdS', R, ER_, 'md-f', { grow: g, head: 11 });
  sb.label('lS', add(EL, [-2, -15]), 'S', 'force', 'c', g > 0.9 ? 1 : 0);
  sb.label('lSdS', add(ER_, [12, -18]), String.raw`S+\mathrm dS`, 'force', 'c', g > 0.9 ? 1 : 0);
  sb.arrow('dN', T, add(T, [0, -46]), 'md-v', { grow: g, head: 10 });
  sb.label('ldN', add(T, [8, -44]), String.raw`\mathrm dN`, 'point', 'l', g > 0.9 ? 1 : 0);
  sb.arrow('dFR', add(T, [-3, -9]), add(T, [-48, -9]), 'md-n', { grow: g, head: 9 });
  sb.label('ldFR', add(T, [-52, -22]), String.raw`\mathrm dF_R`, 'x', 'r', g > 0.9 ? 1 : 0);
  sb.circle('T', T, 3.5, 'md-dot-fg', o);

  const eq = (rows: { tex: string; ink?: 'point' | 'x' | 'force' | 'fg' }[]) => sb.box('eq', [200, 27], rows, 'c', ease(seg(t, 0.55, 0.9)));
  if (step === 1) eq([{ tex: String.raw`\text{ein winziges Seilstück}` }, { tex: String.raw`\text{Winkel }\mathrm d\varphi\text{, stark vergrössert}` }]);
  if (step === 2) {
    // beide Seilkräfte haben eine Komponente nach innen
    for (const [k, P, E] of [['L', L, EL], ['R', R, ER_]] as const) {
      const c = ease(seg(t, 0.1, 0.5));
      sb.arrow(`c${k}`, P, [P[0], P[1] + (E[1] - P[1]) * c], 'md-unk', { head: 8 });
      sb.line(`p${k}`, [P[0], E[1]], E, 'md-guide', c);
      sb.label(`lc${k}`, [P[0] + (k === 'L' ? -6 : 6), E[1] + 12], k === 'L' ? String.raw`S\tfrac{\mathrm d\varphi}{2}` : String.raw`\approx S\tfrac{\mathrm d\varphi}{2}`, 'fg', k === 'L' ? 'r' : 'l', c > 0.9 ? 1 : 0);
    }
    eq([{ tex: String.raw`\text{radial: }\ \mathrm dN=(2S+\mathrm dS)\,\tfrac{\mathrm d\varphi}{2}`, ink: 'point' }, { tex: String.raw`\Rightarrow\ \mathrm dN=S\,\mathrm d\varphi`, ink: 'point' }]);
  }
  if (step === 3) eq([{ tex: String.raw`\text{tangential: }\ (S+\mathrm dS)-S-\mathrm dF_R=0`, ink: 'x' }, { tex: String.raw`\Rightarrow\ \mathrm dS=\mathrm dF_R`, ink: 'x' }]);
  if (step === 4) eq([{ tex: String.raw`\text{Haftgrenze: }\ \mathrm dF_R=\mu_0\,\mathrm dN` }, { tex: String.raw`\Rightarrow\ \mathrm dS=\mu_0 S\,\mathrm d\varphi`, ink: 'force' }]);
  return sb.finish({ step });
}
