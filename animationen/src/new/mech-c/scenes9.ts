/** Szenen zu Kapitel 9 (Lagertypen, Lagerkräfte am Balken, Standfestigkeit). */
import type { P2 } from '../../viz/anim/geometry';
import type { Scene } from '../../viz/anim/scene';
import { FORCE, num } from '../../viz/force/k7Draw';
import { beamReactions, blocks, standing, type Support, type Try } from './calc';
import { add, kit, rot, type Kit } from './kit';

const t = String.raw;

/* ============================================================ Lagertypen */

export const SPW = 420, SPH = 270;
const A: P2 = [150, 118], END = 340;

/** Das Lagersymbol unter (bzw. neben) dem Punkt A; `dx` verschiebt den bewegten Teil. */
function supportSymbol(k: Kit, s: Support, dx: number, o: number, hot: boolean) {
  const { S, dot, ground, hatch, triangle } = k;
  const cls = hot ? 'mc-link hot' : 'mc-link';
  if (s === 'los') {
    const p: P2 = [A[0] + dx, A[1] + 3];
    triangle('tri', p, 22, 15, o);
    dot('r1', [p[0] - 8, p[1] + 27], 'mc-joint', 5, o);
    dot('r2', [p[0] + 8, p[1] + 27], 'mc-joint', 5, o);
    ground('gr', A[0] - 30, A[0] + 46, p[1] + 33, o);
  } else if (s === 'fest') {
    triangle('tri', [A[0], A[1] + 3], 26, 17, o);
    ground('gr', A[0] - 32, A[0] + 32, A[1] + 30, o);
  } else if (s === 'pendel') {
    const foot: P2 = [A[0], A[1] + 66], len = 63;
    const top: P2 = [A[0] + dx, foot[1] - Math.sqrt(len * len - dx * dx)];
    S('link', 'line', cls, [top, foot], o);
    triangle('tri', foot, 16, 11, o);
    ground('gr', A[0] - 28, A[0] + 28, foot[1] + 16, o);
    dot('jf', foot, 'mc-joint', 4.5, o);
    dot('jt', top, 'mc-joint', 4.5, o);
  } else {
    S('wall', 'line', 'mc-wall', [[A[0], A[1] - 46], [A[0], A[1] + 46]], o);
    hatch('wh', [A[0], A[1] - 46], [A[0], A[1] + 46], [-1, 0], o, 9, 9);
  }
}

/** `d` ∈ [0, 1]: Grösse der versuchten (und, falls erlaubt, ausgeführten) Bewegung. `frei`: Freischnitt. */
export function supportScene(s: Support, m: Try, frei: boolean, d: number): Scene {
  const k = kit(SPW, SPH);
  const { sb, S, arrow, arc, dot } = k;
  const blocked = blocks(s, m);
  const move = !frei && !blocked ? d : 0;
  const dx = m === 'quer' ? 26 * move : 0;
  // an der Pendelstütze bewegt sich der Anschlusspunkt auf einem Kreis um das Fussgelenk (Länge 63)
  const dy = m === 'auf' ? -24 * move : s === 'pendel' ? 63 - Math.sqrt(63 * 63 - dx * dx) : 0;
  const ang = m === 'dreh' ? -0.2 * move : 0; // im Uhrzeigersinn
  const P: P2 = [A[0] + dx, A[1] + dy];
  const E = rot([END + dx, A[1] + dy], P, ang);
  if (frei) {
    supportSymbol(k, s, 0, 0.18, false);
    S('beam', 'line', 'mc-beam', [A, [END, A[1]]]);
  } else {
    if (move > 0.02) S('ghost', 'line', 'mc-ghost-line', [A, [END, A[1]]]);
    supportSymbol(k, s, s === 'los' || s === 'pendel' ? dx : 0, blocked ? 0.4 : 1, false);
    S('beam', 'line', 'mc-beam', [P, E]);
    if (s === 'los' || s === 'fest') dot('pin', [P[0], P[1] + 3], 'mc-joint', 5);
    if (s === 'pendel' && m === 'auf') S('link2', 'line', 'mc-link', [P, [P[0], A[1] + 66]], 0);
  }
  sb.label('lA', [P[0] - 16, P[1] - 15], 'A', 'fg');
  if (!frei) {
    // der Versuch (orange)
    if (m === 'quer') { arrow('try', 'k7-force', [E[0] + 4, E[1]], [E[0] + 50, E[1]], 1, 11); sb.label('ltry', [E[0] + 28, E[1] - 16], t`\v F`, FORCE); }
    if (m === 'ab') { arrow('try', 'k7-force', [P[0], P[1] - 66], [P[0], P[1] - 5], 1, 11); sb.label('ltry', [P[0] + 14, P[1] - 56], t`\v F`, FORCE); }
    if (m === 'auf') { arrow('try', 'k7-force', [P[0], P[1] - 5], [P[0], P[1] - 66], 1, 11); sb.label('ltry', [P[0] + 14, P[1] - 56], t`\v F`, FORCE); }
    if (m === 'dreh') { arc('try', 'k7-mom', E, 27, 0.62 * Math.PI, -0.45 * Math.PI, 1, 2); sb.label('ltry', [E[0] + 2, E[1] - 42], t`\v M`, FORCE); }
  }
  // Lagerkräfte (blau): im Freischnitt alle, sonst nur die, die auf den Versuch antwortet
  const showX = frei ? blocks(s, 'quer') : blocked && m === 'quer';
  const showY = frei ? true : blocked && (m === 'ab' || m === 'auf');
  const showM = frei ? blocks(s, 'dreh') : blocked && m === 'dreh';
  if (showX) {
    arrow('Ax', 'mc-react', [A[0] - 5, A[1]], [A[0] - 62, A[1]], 1, 11);
    sb.label('lAx', [A[0] - 58, A[1] - 17], 'A_x', 'x');
  }
  if (showY) {
    const up = frei || m === 'ab';
    if (up) arrow('Ay', 'mc-react', [A[0], A[1] + 70], [A[0], A[1] + 5], 1, 11);
    else arrow('Ay', 'mc-react', [A[0], A[1] + 5], [A[0], A[1] + 68], 1, 11);
    sb.label('lAy', [A[0] + 17, A[1] + 60], 'A_y', 'x');
  }
  if (showM) {
    arc('MA', 'mc-react-mom', A, 33, 0.62 * Math.PI, 1.62 * Math.PI, 1, 2);
    sb.label('lMA', [A[0] - 36, A[1] + 36], 'M_A', 'x');
  }
  const names = { los: 'Loslager', pendel: 'Pendelstütze', fest: 'Festlager', ein: 'Einspannung' } as const;
  sb.label('name', [210, 22], t`\text{${names[s]}${frei ? ', freigeschnitten' : ''}}`, 'fg', 1, 'c');
  if (!frei) {
    sb.label('verdict', [210, 238], blocked ? t`\text{verhindert: das Lager hält dagegen}` : t`\text{möglich: keine Lagerkraft dagegen}`, blocked ? 'x' : 'z', 1, 'c', { box: true });
  }
  return sb.finish({ blocked: blocked ? 1 : 0 });
}

/* ============================================================ Balken auf zwei Auflagern */

export const BW = 420, BH = 392, BL = 4, BLB = 6, BG = 1;
export const bx = (x: number) => 56 + 52 * x;
export const bxInv = (X: number) => (X - 56) / 52;
/** FPX: Pfeillänge einer Kraft der Grösse G; G, F, A_y und B_y im selben Massstab. */
export const BY = 90, FPX = 22;
const PY = 334, PPX = 17;

export function beamScene(a: number, F: number): Scene {
  const { sb, S, arrow, dot, ground, triangle, place, along } = kit(BW, BH);
  const r = beamReactions(a, F, BG, BL, BLB);
  const B: P2 = [bx(BL), BY];
  const tilt = r.lifts ? -0.11 : 0; // um B: rechtes Ende sinkt, A hebt ab
  const on = (x: number): P2 => rot([bx(x), BY], B, tilt);
  // Lager
  for (const [key, x] of [['A', 0], ['B', BL]] as const) {
    triangle(`t${key}`, [bx(x), BY + 3], 20, 13);
    ground(`g${key}`, bx(x) - 22, bx(x) + 22, BY + 23);
    sb.label(`n${key}`, [bx(x) + (x === 0 ? -24 : -22), BY + 14], key, 'fg');
  }
  S('beam', 'line', 'mc-beam', [on(0), on(BLB)]);
  // Eigengewicht in der Mitte
  const g0 = on(BLB / 2), g1: P2 = [g0[0], g0[1] + FPX * BG];
  arrow('G', 'k7-force', g0, g1, 1, 10);
  dot('S', g0, 'mc-S', 4.5);
  sb.label('lG', [g1[0] + 12, g1[1] - 6], t`\v G`, FORCE);
  // Last
  const p = on(a), q: P2 = [p[0], p[1] - 4 - FPX * F];
  arrow('F', 'k7-force', q, [p[0], p[1] - 4], 1, 11);
  sb.label('lF', [p[0] + 13, q[1] + 4], t`\v F`, FORCE);
  S('hand', 'circle', 'mc-handle', [[q[0], q[1] - 9]], 1, 9);
  // Mass a vom Lager A bis zur Last
  if (!r.lifts && a > 0.55) {
    const yd = BY - 15;
    S('da', 'line', 'mc-dim', [[bx(0), yd], [bx(a), yd]]);
    S('da0', 'line', 'mc-dim', [[bx(0), yd - 5], [bx(0), yd + 5]]);
    sb.label('lda', [(bx(0) + bx(a)) / 2, yd - 11], 'a', 'fg');
  }
  // Lagerkräfte
  const reac = (key: string, x: number, v: number, tex: string, side: 'l' | 'r') => {
    if (v < 0.02) return;
    const top: P2 = [bx(x), BY + 36], bot: P2 = [bx(x), BY + 36 + FPX * v];
    arrow(key, 'mc-react', bot, top, 1, 10);
    sb.label(`l${key}`, [bx(x) + (side === 'l' ? -9 : 9), (top[1] + bot[1]) / 2], tex, 'x', 1, side === 'l' ? 'r' : 'l');
  };
  if (!r.lifts) {
    reac('Ay', 0, r.Ay, 'A_y', 'r');
    reac('By', BL, r.By, 'B_y', 'l');
    if (r.Ay < 0.02) sb.label('Ay0', [bx(0), BY + 46], 'A_y=0', 'x');
  } else sb.label('abh', [bx(0) + 30, BY + 52], t`A\ \text{hebt ab}`, FORCE, 1, 'c', { box: true });
  // Einflusslinien
  const Y = (v: number) => PY - PPX * v;
  const lo = bx(0), hi = bx(BLB);
  if (r.aCrit < BLB - 0.01) {
    S('lift', 'polygon', 'mc-zone', [[bx(r.aCrit), Y(5.5)], [hi, Y(5.5)], [hi, Y(-1.5)], [bx(r.aCrit), Y(-1.5)]]);
    sb.label('lzone', [(bx(r.aCrit) + hi) / 2, Y(2.6)], t`\text{kippt}`, 'muted');
  }
  S('x', 'line', 'mc-axis', [[lo, Y(0)], [hi + 14, Y(0)]]);
  S('y', 'line', 'mc-axis', [[lo, Y(-1.5)], [lo, Y(5.6)]]);
  const line = (key: string, f: (u: number) => number, cls: string) => {
    const end = Math.min(BLB, r.aCrit);
    S(key, 'line', cls, [[lo, Y(f(0))], [bx(end), Y(f(end))]]);
    if (end < BLB) S(key + 'd', 'line', cls + ' dim', [[bx(end), Y(f(end))], [hi, Y(f(BLB))]]);
  };
  line('pA', (u) => beamReactions(u, F, BG, BL, BLB).Ay, 'mc-plot');
  line('pB', (u) => beamReactions(u, F, BG, BL, BLB).By, 'mc-plot b');
  S('mark', 'line', 'mc-guide', [[bx(a), Y(5.5)], [bx(a), Y(-1.5)]]);
  if (!r.lifts) { dot('dA', [bx(a), Y(r.Ay)], 'mc-plotdot', 4.5); dot('dB', [bx(a), Y(r.By)], 'mc-plotdot', 4.5); }
  const fA = (u: number) => beamReactions(u, F, BG, BL, BLB).Ay, fB = (u: number) => beamReactions(u, F, BG, BL, BLB).By;
  const avoid = [...along([lo, Y(0)], [hi, Y(0)]), ...along([lo, Y(fA(0))], [hi, Y(fA(BLB))]), ...along([lo, Y(fB(0))], [hi, Y(fB(BLB))])];
  place('pAl', [0.7, 1.6, 2.6, 3.4].flatMap((u): P2[] => [[bx(u), Y(fA(u)) + 15], [bx(u), Y(fA(u)) - 15]]), 'A_y(a)', 'x', 1, avoid);
  place('pBl', [5.2, 3.3, 2.2, 1].flatMap((u): P2[] => [[bx(u), Y(fB(u)) - 16], [bx(u), Y(fB(u)) + 17]]), 'B_y(a)', 'x', 1, avoid);
  // Masse auf der a-Achse
  for (const [key, x, tex] of [['0', 0, '0'], ['L', BL, 'L'], ['E', BLB, t`1{,}5\,L`]] as const) {
    S(`tk${key}`, 'line', 'mc-axis', [[bx(x), Y(0) - 4], [bx(x), Y(0) + 4]]);
    if (key === '0') sb.label('tl0', [bx(x) - 10, Y(0) + 8], tex, 'muted');
    else place(`tl${key}`, [[bx(x), Y(0) + 15], [bx(x), Y(0) - 16], [bx(x), Y(0) + 33]], tex, 'muted', 1, avoid);
  }
  sb.label('la', [hi + 24, Y(0)], 'a', 'muted');
  return sb.finish({ Ay: r.Ay, By: r.By, aCrit: r.aCrit, lifts: r.lifts ? 1 : 0 });
}

/* ============================================================ Standfestigkeit */

export const TW = 420, TH = 330, UNIT = 70;
const CX = 196, GY = 232, HB = 2 * UNIT, GL = 70;

export function standScene(K: number, h: number, b: number, mu: number, lang: 'de' | 'en'): Scene {
  const { sb, S, arrow, dot, ground, place, along } = kit(TW, TH);
  const de = lang === 'de';
  const r = standing(K, h, b, mu);
  const w = b * UNIT;
  const slide = r.state === 'gleitet' ? 22 : 0;
  const x0 = CX + slide;
  const pivot: P2 = [x0 + w / 2, GY];
  const tip = r.state === 'kippt' ? -0.16 : 0;
  const m = (p: P2) => rot(p, pivot, tip);
  if (r.state !== 'steht') S('ghost', 'polygon', 'mc-ghost', [[CX - w / 2, GY], [CX + w / 2, GY], [CX + w / 2, GY - HB], [CX - w / 2, GY - HB]]);
  S('block', 'polygon', 'mc-body', ([[-w / 2, 0], [w / 2, 0], [w / 2, -HB], [-w / 2, -HB]] as const).map(([u, v]) => m([x0 + u, GY + v])));
  ground('gr', 20, 400, GY);
  // Standfläche
  S('base', 'line', 'mc-base', [[x0 - w / 2, GY], [x0 + w / 2, GY]]);
  const Sp = m([x0, GY - HB / 2]);
  const yK = GY - h * UNIT;
  const Kto = m([x0 - w / 2, yK]);
  const Kfrom: P2 = [Kto[0] - Math.max(14, K * GL), Kto[1]];
  if (K > 0.005) { arrow('K', 'k7-force', Kfrom, Kto, 1, 11); }
  arrow('G', 'k7-force', Sp, [Sp[0], Sp[1] + GL], 1, 11);
  dot('S', Sp, 'mc-S', 5);
  // Resultierende aus G und K und ihr Durchstosspunkt
  const Qp: P2 = [Sp[0], Kto[1]];
  const hit: P2 = [Qp[0] + (GY - Qp[1]) * K, GY];
  // R ist längs der Wirkungslinie verschiebbar: ab Q gezeichnet, nahe am Boden bis Q
  const low = Qp[1] + GL > GY - 6;
  const Ra: P2 = low ? [Qp[0] - K * GL, Qp[1] - GL] : Qp, Rb: P2 = [Ra[0] + K * GL, Ra[1] + GL];
  if (K > 0.005) {
    S('kx', 'line', 'mc-loa', [Kto, Qp]);
    S('gx', 'line', 'mc-loa', [Qp, Sp]);
    S('loa', 'line', 'mc-loa res', [Qp, hit]);
    arrow('R', 'kf-r', Ra, Rb, 1, 12);
    dot('Q', Qp, 'mc-pin-dot', 3);
  }
  const P: P2 = [r.state === 'steht' ? CX + r.x * UNIT : hit[0], GY];
  if (r.state === 'steht') {
    arrow('N', 'mc-react', [P[0], GY + GL], [P[0], GY + 1], 1, 11);
    if (K > 0.02) arrow('FR', 'mc-react', [P[0], GY + 14], [P[0] - K * GL, GY + 14], 1, 9);
    if (r.x > 0.12) {
      S('xdim', 'line', 'mc-dim', [[CX, GY + GL + 8], [P[0], GY + GL + 8]]);
      S('xt0', 'line', 'mc-dim', [[CX, GY + GL + 2], [CX, GY + GL + 14]]);
      S('xt1', 'line', 'mc-dim', [[P[0], GY + GL + 2], [P[0], GY + GL + 14]]);
      sb.label('lx', [(CX + P[0]) / 2, GY + GL + 20], 'x', 'fg');
    }
  }
  dot('P', P, r.state === 'steht' ? 'mc-pt' : 'mc-pt warn', 4.5);
  const avoid = [Sp, P, Qp, ...along(Kfrom, Kto), ...along(Sp, [Sp[0], Sp[1] + GL]), ...along(Ra, Rb), ...along(Qp, hit)];
  place('lS', [add(Sp, [-14, -10]), add(Sp, [-15, 6]), add(Sp, [13, -10])], 'S', 'point', 1, avoid);
  place('lG', [add(Sp, [-13, GL - 8]), add(Sp, [13, GL - 8]), add(Sp, [-13, GL / 2])], t`\v G`, FORCE, 1, avoid);
  if (K > 0.005) {
    place('lK', [add(Kfrom, [2, -15]), add(Kfrom, [-13, 0]), add(Kfrom, [2, 15])], t`\v K`, FORCE, 1, avoid);
    place('lR', low ? [[Ra[0] - 13, Ra[1] + 2], [Ra[0] + 14, Ra[1] - 2]] : [[Rb[0] + 14, Rb[1] - 4], [Ra[0] + K * GL * 0.6 + 15, Ra[1] + GL * 0.6], [Rb[0] - 14, Rb[1] + 4]], t`\v R`, FORCE, 1, avoid);
  }
  if (r.state === 'steht') {
    place('lN', [add(P, [13, GL - 16]), add(P, [-13, GL - 16])], t`\v N`, 'x', 1, avoid);
    if (K > 0.02) place('lFR', [[P[0] - K * GL - 15, GY + 17], [P[0] - K * GL - 2, GY + 30]], t`\v F_R`, 'x', 1, avoid);
    place('lP', [add(P, [12, -12]), add(P, [-12, -12]), add(P, [14, 14]), add(P, [-14, 14]), add(P, [22, -12]), add(P, [-22, -12]), add(P, [0, -26])], 'P', 'fg', 1, avoid);
  } else if (Math.abs(P[0] - x0) > w / 2 + 0.5) {
    place('lP', [add(P, [0, 20]), add(P, [0, -18])], de ? t`P\ \text{ausserhalb}` : t`P\ \text{outside}`, FORCE, 1, avoid);
  } else {
    place('lP', [add(P, [12, -12]), add(P, [-12, -12]), add(P, [0, 20])], 'P', 'fg', 1, avoid);
  }
  place('lStand', [[[x0 - w / 2 - 4, GY + 30], 'r'], [[x0 - w / 2 - 4, GY + 48], 'r']], de ? t`\text{Standfläche}` : t`\text{base}`, 'z', 1, avoid);
  const msg = r.state === 'steht' ? t`\text{steht: } x=\tfrac{K\,h}{G}=${num(r.x, 2, de)}<\tfrac b2=${num(b / 2, 2, de)}`
    : r.state === 'kippt' ? t`\text{kippt um die rechte Kante}` : t`\text{gleitet: } K>\mu_0 G`;
  sb.label('msg', [TW / 2, 22], msg, r.state === 'steht' ? 'z' : FORCE, 1, 'c', { box: true });
  return sb.finish({ x: r.x, state: r.state === 'steht' ? 0 : r.state === 'kippt' ? 1 : 2 });
}
