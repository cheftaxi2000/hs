/** Szenen zu Kapitel 8 (PdvL am Klotz; Hauptsatz an zwei gelenkigen Stäben). */
import { ease, seg, type P2 } from '../../viz/anim/geometry';
import type { Scene } from '../../viz/anim/scene';
import { FORCE, OMEGA, VEL } from '../../viz/force/k7Draw';
import { incline, twoRods, virtualVelocity, type Motion, type Vec } from './calc';
import { add, clipLine, kit, mul, rot, sub, unit } from './kit';

const t = String.raw;

/* ============================================================ virtuelle Bewegungen am Klotz */

export const IW = 420, IH = 306;
/** Klotz in Figureneinheiten: Länge a längs der Ebene, Höhe b. */
export const BLOCK = { a: 112, b: 100 };
const GPX = 54;
const Q: P2 = [230, 204]; // Mitte der Standfläche

export function inclineScene(alphaDeg: number, motion: Motion, d: number): Scene {
  const { sb, S, arrow, arc, dot, place, along, hatch } = kit(IW, IH);
  const al = (alphaDeg * Math.PI) / 180;
  const { a, b } = BLOCK;
  const s = incline(al, a, b);
  const T: P2 = [Math.cos(al), -Math.sin(al)], N: P2 = [-Math.sin(al), -Math.cos(al)];
  const Sp = add(Q, mul(N, b / 2));
  const at = (p: Vec) => add(Sp, add(mul(T, p.t), mul(N, p.n)));
  const vecPx = (v: Vec) => add(mul(T, v.t), mul(N, v.n));
  // Ebene
  const pl = clipLine(Q, T, 22, 12, 402, 292)!;
  S('wedge', 'polygon', 'mc-ground-fill', [pl[0], pl[1], [pl[1][0], Math.max(pl[0][1], pl[1][1])]]);
  S('plane', 'line', 'mc-ground', pl);
  hatch('hp', pl[0], pl[1], mul(N, -1));
  // Neigungswinkel am unteren Ende
  S('href', 'line', 'mc-guide', [pl[0], add(pl[0], [66, 0])]);
  S('al', 'polyline', 'mc-arc', Array.from({ length: 17 }, (_, i) => add(pl[0], [44 * Math.cos((al * i) / 16), -44 * Math.sin((al * i) / 16)])));
  const mid = al / 2;
  sb.label('lal', add(pl[0], [58 * Math.cos(mid), -58 * Math.sin(mid) + (alphaDeg < 20 ? -4 : 0)]), t`\alpha`, OMEGA);
  const corners = (off: P2, ang: number): P2[] => ([[-a / 2, -b / 2], [a / 2, -b / 2], [a / 2, b / 2], [-a / 2, b / 2]] as const)
    .map(([u, v]) => add(rot(at({ t: u, n: v }), Sp, ang), off));
  S('block', 'polygon', 'mc-body', corners([0, 0], 0));
  // gedachte, übertrieben gezeichnete Verschiebung
  const k = d;
  const off: P2 = motion === 'parallel' ? mul(T, 24 * k) : motion === 'normal' ? mul(N, 22 * k) : [0, 0];
  const ang = motion === 'rotation' ? 0.17 * k : 0;
  if (k > 0.02) S('ghost', 'polygon', 'mc-ghost', [...corners(off, ang)]);
  const names = ['G', 'F', 'N'] as const;
  const app: Record<string, P2> = {};
  const tips: Record<string, [P2, P2]> = {};
  names.forEach((n) => {
    const f = s.forces[n], p = at(f.at), v = vecPx(f.f);
    app[n] = p;
    tips[n] = n === 'G' ? [p, add(p, mul(v, GPX))] : [sub(p, mul(v, GPX)), p]; // G ab Angriffspunkt, F und N zum Angriffspunkt hin
  });
  if (motion === 'rotation') {
    // die drei Wirkungslinien treffen sich in einem Punkt
    const X: P2 = [Sp[0], app.F[1]];
    S('loaF', 'line', 'mc-loa', [app.F, add(X, [26, 0])]);
    S('loaN', 'line', 'mc-loa', [app.N, add(X, mul(N, 14))]);
    S('loaG', 'line', 'mc-loa', [Sp, add(X, [0, 14])]);
    dot('X', X, 'mc-pin-dot', 3);
  }
  names.forEach((n) => arrow(n, 'k7-force', tips[n][0], tips[n][1], 1, 11));
  dot('S', Sp, 'mc-S', 5);
  dot('pF', app.F, 'mc-pt', 3.4);
  dot('pN', app.N, 'mc-pt', 3.4);
  // virtuelle Geschwindigkeiten
  const lever = Math.max(...names.map((n) => Math.hypot(s.forces[n].at.t, s.forces[n].at.n)));
  const vl = 34;
  const vels: [string, P2, P2][] = [];
  names.forEach((n) => {
    const v = virtualVelocity(motion, s.forces[n].at);
    const px = motion === 'rotation' ? mul(vecPx(v), vl / lever) : mul(vecPx(v), vl);
    if (Math.hypot(px[0], px[1]) > 4) vels.push([n, app[n], add(app[n], px)]);
  });
  vels.forEach(([n, p, q]) => arrow(`v${n}`, 'k7-vel', p, q, 1, 9));
  if (motion === 'rotation') arc('om', 'k7-om', Sp, 24, 0.15 * Math.PI, 0.75 * Math.PI, 1, 1);
  const avoid = [Sp, app.F, app.N, ...names.flatMap((n) => along(...tips[n])), ...vels.flatMap(([, p, q]) => along(p, q))];
  place('lG', [add(tips.G[1], [13, -6]), add(tips.G[1], [-13, -6]), add(tips.G[1], [0, 12])], t`\v G`, FORCE, 1, avoid);
  place('lF', [add(tips.F[0], [-12, 0]), add(tips.F[0], [0, -14]), add(tips.F[0], [0, 15])], t`\v F`, FORCE, 1, avoid);
  place('lN', [add(tips.N[0], mul(T, -13)), add(tips.N[0], mul(T, 13)), add(tips.N[0], mul(N, -12))], t`\v N`, FORCE, 1, avoid);
  place('lS', [add(Sp, [13, -11]), add(Sp, [-13, -11]), add(Sp, [14, 10]), add(Sp, [-14, 10])], 'S', 'point', 1, avoid);
  if (motion === 'rotation') place('lom', [add(Sp, [6, -37]), add(Sp, [-26, -28]), add(Sp, [32, -22])], t`\tilde{\omega}`, OMEGA, 1, avoid);
  const main = vels.find(([n]) => n === (motion === 'rotation' ? 'N' : 'G'))!;
  if (main) {
    const u = unit(sub(main[2], main[1])), side: P2 = [-u[1], u[0]];
    place('lv', [add(main[2], mul(u, 13)), add(main[2], mul(side, 15)), add(main[2], mul(side, -15))], t`\tilde{\v v}`, VEL, 1, avoid);
  }
  return sb.finish({ F: s.F, N: s.N, xN: s.xN });
}

/* ============================================================ zwei gelenkige Stäbe (Draufsicht) */

export const RW = 420, RH = 270;
export const ROD = 122, TH0 = (54 * Math.PI) / 180;
export const ROD_STEPS = 4;
const C0: P2 = [210, 148];
const FL = 40, SHIFT = 44;

/** Winkel der Stäbe zur Linie AC im Schritt `step` bei der Zeit tt. */
export function rodAngle(step: number, tt: number): number {
  if (step < 2) return TH0;
  if (step === 2) return TH0 + (0.34 - TH0) * ease(seg(tt, 0.1, 0.95));
  return 0.34 * (1 - ease(seg(tt, 0.05, 0.8)));
}

export function rodScene(step: number, tt: number): Scene {
  const { sb, S, arrow, arc, dot } = kit(RW, RH);
  const th = rodAngle(step, tt);
  const g = twoRods(th, ROD);
  const px = (p: { x: number; y: number }): P2 => [C0[0] + p.x, C0[1] - p.y];
  const A = px(g.A), B = px(g.B), C = px(g.C);
  // Auseinandergezogen (Freischnitt am Gelenk)
  // freigeschnitten wird nur in Ruhelagen: während der Bewegung sind die Gelenkkräfte nicht gleich F
  const cut = step === 0 ? 0 : step === 1 ? ease(seg(tt, 0, 0.35)) : step === 2 ? 1 - ease(seg(tt, 0, 0.1)) : ease(seg(tt, 0.82, 0.97));
  const gap = SHIFT * cut;
  const A1: P2 = [A[0] - gap, A[1]], B1: P2 = [B[0] - gap, B[1]], B2: P2 = [B[0] + gap, B[1]], C1: P2 = [C[0] + gap, C[1]];
  S('loa', 'line', 'mc-loa', [[10, A[1]], [RW - 10, A[1]]]);
  if (step === 2) {
    const g0 = twoRods(TH0, ROD), a0 = px(g0.A), b0 = px(g0.B), c0 = px(g0.C);
    const og = ease(seg(tt, 0.1, 0.2));
    S('g1', 'line', 'mc-ghost-line', [a0, b0], og);
    S('g2', 'line', 'mc-ghost-line', [b0, c0], og);
  }
  S('r1', 'line', 'mc-rod', [A1, B1]);
  S('r2', 'line', 'mc-rod', [B2, C1]);
  for (const [k, p] of [['jA', A1], ['jB1', B1], ['jB2', B2], ['jC', C1]] as const) dot(k, p, 'mc-joint', 5);
  arrow('FA', 'k7-force', A1, [A1[0] - FL, A1[1]], 1, 11);
  arrow('FC', 'k7-force', C1, [C1[0] + FL, C1[1]], 1, 11);
  sb.label('lFA', [A1[0] - FL * 0.65, A1[1] - 16], t`\v F`, FORCE);
  sb.label('lFC', [C1[0] + FL * 0.6, C1[1] - 16], t`-\v F`, FORCE);
  sb.label('lA', [A1[0], A1[1] + 18], 'A', 'fg');
  sb.label('lC', [C1[0], C1[1] + 18], 'C', 'fg');
  // Gelenkkräfte: an AB −F (nach rechts), an BC +F (nach links)
  const o = step === 1 ? ease(seg(tt, 0.3, 0.55)) : step === 2 ? 1 - ease(seg(tt, 0, 0.08)) : step === 3 ? ease(seg(tt, 0.85, 1)) : 0;
  if (o <= 0.01) sb.label('lB', [B[0], step === 2 && tt > 0.15 ? B[1] + 21 : B[1] - 19], 'B', 'fg');
  if (o > 0.01) {
    arrow('HB1', 'mc-react', [B1[0] + 3, B1[1]], [B1[0] + 3 + FL, B1[1]], o, 11);
    arrow('HB2', 'mc-react', [B2[0] - 3, B2[1]], [B2[0] - 3 - FL, B2[1]], o, 11);
    sb.label('lB1', [B1[0] + FL * 0.55, B1[1] - 16], t`-\v F`, 'x', o);
    sb.label('lB2', [B2[0] - FL * 0.55, B2[1] - 16], t`\v F`, 'x', o);
    sb.label('lB', [B[0], B[1] - 30], 'B', 'fg', o);
  }
  // Hebelarm h und Kräftepaar
  const om = step === 1 ? ease(seg(tt, 0.55, 0.85)) : step === 2 ? 1 - ease(seg(tt, 0, 0.08)) : 0;
  if (om > 0.01 && g.h > 16) {
    S('h', 'line', 'mc-lever', [[C0[0], A[1]], [C0[0], B[1] + 4]], om);
    sb.label('lh', [C0[0] + 12, (A[1] + B[1]) / 2 + 6], 'h', 'z', om);
    const m1: P2 = [(A1[0] + B1[0]) / 2, (A1[1] + B1[1]) / 2], m2: P2 = [(B2[0] + C1[0]) / 2, (B2[1] + C1[1]) / 2];
    const oa = om * Math.min(1, (g.h - 16) / 20);
    // AB dreht im Uhrzeigersinn, BC im Gegenuhrzeigersinn
    arc('m1', 'mc-mom', m1, 19, 0.95 * Math.PI, -0.3 * Math.PI, oa, 2);
    arc('m2', 'mc-mom', m2, 19, 0.05 * Math.PI, 1.3 * Math.PI, oa, 2);
    sb.label('lm1', [m1[0] - 14, m1[1] - 33], t`M=F\,h`, OMEGA, oa, 'r');
    sb.label('lm2', [m2[0] + 14, m2[1] - 33], t`M=F\,h`, OMEGA, oa, 'l');
  }
  // Drehsinn der Stäbe während der Bewegung
  const ow = step === 2 ? ease(seg(tt, 0.15, 0.3)) : 0;
  if (ow > 0.01) {
    const m1: P2 = [(A1[0] + B1[0]) / 2, (A1[1] + B1[1]) / 2], m2: P2 = [(B2[0] + C1[0]) / 2, (B2[1] + C1[1]) / 2];
    arc('w1', 'k7-om', m1, 22, 0.8 * Math.PI, 0.25 * Math.PI, ow, 1);
    arc('w2', 'k7-om', m2, 22, 0.2 * Math.PI, 0.75 * Math.PI, ow, 1);
  }
  const head = step === 0 ? t`\v R^{(a)}=\v 0,\quad \v M_O^{(a)}=\v 0`
    : step === 1 ? t`\text{an jedem Stab: } \textstyle\sum\v F=\v 0,\ \ M_B\neq 0`
      : step === 2 ? t`\text{die Stäbe drehen sich, der Winkel öffnet sich}`
        : th > 0.02 ? t`h\to 0` : t`h=0:\quad M_B=0`;
  sb.label('head', [RW / 2, 22], head, step === 3 && th <= 0.02 ? 'z' : 'fg', 1, 'c', { box: true });
  sb.label('top', [RW - 8, RH - 14], t`\text{Draufsicht}`, 'muted', 1, 'r');
  return sb.finish({ theta: th, h: g.h });
}
