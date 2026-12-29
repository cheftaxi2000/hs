/**
 * Pure scene of the Reaktionsprinzip (p. 30): A₁ (above) pushes A₂ (below). SVG coordinates (y down).
 * The bodies touch in one point P. Each arrow STARTS at its point of application and points into the body it acts
 * on, so F̲ and −F̲ lie on one common line of action (the normal of the contact), as the Reaktionsprinzip demands.
 *
 *  step 0  Actio: A₁ acts on A₂ with {A₂ | F̲}
 *  step 1  Reactio: A₂ acts on A₁ with {A₁ | −F̲}: same point, same line, same length, opposite direction
 *  step 2  the bodies are pulled apart along the line of action: on A₂ acts only F̲ (from this pair), on A₁ only −F̲
 *  step 3  back together, named: Actio and Reactio
 */
import type { Lang } from '../../i18n';
import { ease, seg, type P2 } from '../anim/geometry';
import { arrowHead, sceneBuilder, type Ink, type Scene } from '../anim/scene';

const FORCE = 'force' as Ink;
const LEN = 62;   // arrow length
const GAP = 40;   // how far each body moves away in the exploded picture

/** Upper body A₁: flat top, curved bottom (lowest point at the contact P). */
const bottomY = (x: number) => 150 - 34 * ((x - 200) / 95) ** 2;
/** Lower body A₂: curved top (highest point at P), flat bottom. */
const topY = (x: number) => 150 + 34 * ((x - 200) / 95) ** 2;
/** The contact point. */
export const P: P2 = [200, 150];

const up = (): P2[] => { const o: P2[] = [[105, 58], [295, 58]]; for (let x = 295; x >= 105; x -= 5) o.push([x, bottomY(x)]); return o; };
const low = (): P2[] => { const o: P2[] = []; for (let x = 105; x <= 295; x += 5) o.push([x, topY(x)]); o.push([295, 242], [105, 242]); return o; };
/** Short hatch lines on the far side of a body (the fixed outer boundary). */
const hatchUp = (): P2[][] => Array.from({ length: 11 }, (_, i) => { const x = 112 + i * 17; return [[x, 58], [x + 9, 46]] as P2[]; });
const hatchLow = (): P2[][] => Array.from({ length: 11 }, (_, i) => { const x = 112 + i * 17; return [[x, 242], [x - 9, 254]] as P2[]; });

export function reactionScene(step: number, t: number, _lang: Lang): Scene {
  const sb = sceneBuilder();
  const S = (key: string, kind: 'line' | 'polyline' | 'polygon' | 'circle', cls: string, pts: P2[], o = 1, r?: number) => sb.shape({ key, kind, cls, pts, o, r });
  const arrow = (key: string, a: P2, b: P2) => {
    if (Math.hypot(b[0] - a[0], b[1] - a[1]) < 2) return;
    S(key, 'line', 'kf-f', [a, b]); S(key + '-h', 'polygon', 'kf-f-head', arrowHead(a, b, 10));
  };

  // how far the two bodies are apart (0 = touching, 1 = apart); step 2 separates, step 3 joins again
  const split = step === 2 ? ease(seg(t, 0, 0.7)) : step === 3 ? 1 - ease(seg(t, 0, 0.6)) : 0;
  const d = GAP * split;
  const m1 = (p: P2): P2 => [p[0], p[1] - d], m2 = (p: P2): P2 => [p[0], p[1] + d];
  const p1 = m1(P), p2 = m2(P);

  S('body1', 'polygon', 'kf-body', up().map(m1));
  S('body2', 'polygon', 'kf-body', low().map(m2));
  hatchUp().forEach((h, i) => S(`h1-${i}`, 'line', 'kf-hatch', h.map(m1)));
  hatchLow().forEach((h, i) => S(`h2-${i}`, 'line', 'kf-hatch', h.map(m2)));
  sb.label('lab-body1', m1([140, 88]), 'A_1', 'muted', 1, 'c');
  sb.label('lab-body2', m2([140, 212]), 'A_2', 'muted', 1, 'c');

  // the common line of action, visible while the bodies are apart
  if (split > 0.02) S('line', 'line', 'kf-guide', [p1, p2], split);

  // Actio: F̲ starts at the point of application on A₂ and points down into A₂
  const actioK = step === 0 ? ease(seg(t, 0.1, 0.7)) : 1;
  arrow('actio', p2, [p2[0], p2[1] + LEN * actioK]);
  // Reactio: −F̲ starts at the point of application on A₁ and points up into A₁
  const reactK = step === 1 ? ease(seg(t, 0.1, 0.7)) : step > 1 ? 1 : 0;
  if (reactK > 0.01) arrow('reactio', p1, [p1[0], p1[1] - LEN * reactK]);

  S('pt2', 'circle', 'kf-pt solid', [p2], 1, 5);
  if (reactK > 0.01) S('pt1', 'circle', 'kf-pt solid', [p1], 1, 5);

  const lblO2 = step === 0 ? seg(t, 0.7, 1) : 1;
  sb.label('lab-actio', m2([212, 182]), String.raw`\{A_2\,|\,\v F\}`, FORCE, lblO2, 'l');
  const lblO1 = step === 1 ? seg(t, 0.7, 1) : step > 1 ? 1 : 0;
  sb.label('lab-reactio', m1([212, 118]), String.raw`\{A_1\,|\,-\v F\}`, FORCE, lblO1, 'l');

  // step 3: names
  const names = step === 3 ? seg(t, 0.55, 1) : 0;
  sb.label('tag-actio', m2([212, 208]), String.raw`\text{Actio}`, FORCE, names, 'l');
  sb.label('tag-reactio', m1([212, 92]), String.raw`\text{Reactio}`, FORCE, names, 'l');

  return sb.finish({ step, split, actio: actioK, reactio: reactK });
}
