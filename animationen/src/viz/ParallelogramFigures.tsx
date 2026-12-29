import { useState } from 'react';
import { M } from '../components/Tex';
import { fmtNum, useLang, useTr } from '../i18n';
import { at } from './figUtils';
import { parallelogramRoutes } from '../physics/truss';
import type { P2 } from '../physics/plane';
import { Arrow } from './arrow2d';

const t = String.raw;
// AB = DC = a, BC = AD = b: A bottom left, B bottom right, C top right, D top left
const a: P2 = [2.4, 0], b: P2 = [0.8, 1.5];
const S = 74, OX = 90, OY = 252, KV = 29;
const VB: [number, number, number, number] = [0, 6, 440, 334];
const sv = (p: P2): [number, number] => [OX + S * p[0], OY - S * p[1]];
const A: P2 = [0, 0], B: P2 = [a[0], a[1]], C: P2 = [a[0] + b[0], a[1] + b[1]], D: P2 = [b[0], b[1]];
const mid = (p: P2, q: P2): [number, number] => { const m = sv([(p[0] + q[0]) / 2, (p[1] + q[1]) / 2]); return m; };

/**
 * Parallelogram rule as an experiment: A is at rest, the four bars turn with ω₁ … ω₄. The velocity of C is computed on
 * two routes (via B and via D). They agree – the loop closes – exactly when opposite bars turn alike.
 */
export function ParallelogramDemo() {
  const tr = useTr(), lang = useLang();
  const [w, setW] = useState<[number, number, number, number]>([1, 0.5, 1, 0.5]);
  const r = parallelogramRoutes(a, b, w);
  const set = (i: number, v: number) => setW((o) => o.map((x, k) => (k === i ? v : x)) as [number, number, number, number]);
  const tip = (p: P2, v: P2): [number, number] => [sv(p)[0] + KV * v[0], sv(p)[1] - KV * v[1]];
  const closed = Math.hypot(...r.gap) < 1e-9;
  const vB: P2 = [-w[0] * a[1], w[0] * a[0]], vD: P2 = [-w[3] * b[1], w[3] * b[0]];
  const names = ['AB', 'BC', 'DC', 'AD'];
  const bar = (p: P2, q: P2) => <line className="pgr-bar" x1={sv(p)[0]} y1={sv(p)[1]} x2={sv(q)[0]} y2={sv(q)[1]} />;
  const vArrow = (p: P2, v: P2, cls: string) => <Arrow a={sv(p)} b={tip(p, v)} cls={cls} />;
  // label just past the tip of an arrow, shifted sideways by `side` px
  const past = (p: P2, v: P2, side = 0): [number, number] => {
    const [x, y] = tip(p, v), l = Math.hypot(v[0], v[1]) || 1;
    return [x + (14 * v[0]) / l + side, y - (14 * v[1]) / l];
  };
  const lab = (q: [number, number]) => at(VB, q[0], q[1]);
  const big = (v: P2) => Math.hypot(...v) > 0.2;
  const om: [[number, number], number, number][] = [[mid(A, B), 0, 15], [mid(B, C), 18, 4], [mid(D, C), 0, -13], [mid(A, D), -18, -2]];
  return (
    <figure className="vdemo pgr-fig">
      <div className="vdemo-fig wide">
        <svg viewBox={VB.join(' ')} role="img" aria-label={tr('Parallelogramm mit der Geschwindigkeit von C auf zwei Wegen', 'Parallelogram with the velocity of C computed on two routes')}>
          {bar(A, B)}{bar(B, C)}{bar(D, C)}{bar(A, D)}
          {vArrow(B, vB, 'pgr-vn')}{vArrow(D, vD, 'pgr-vn')}
          {!closed && <line className="pgr-gap" x1={tip(C, r.vC1)[0]} y1={tip(C, r.vC1)[1]} x2={tip(C, r.vC2)[0]} y2={tip(C, r.vC2)[1]} />}
          {vArrow(C, r.vC1, 'pgr-v1')}
          {!closed && vArrow(C, r.vC2, 'pgr-v2')}
          {[A, B, C, D].map((p, i) => <circle key={i} className="an-point" cx={sv(p)[0]} cy={sv(p)[1]} r={5} />)}
        </svg>
        {([['A', A, [-13, 10]], ['B', B, [13, 10]], ['C', C, [15, 3]], ['D', D, [-15, 5]]] as [string, P2, [number, number]][]).map(([n, p, o]) => (
          <div key={n} className="vdemo-label small halo" style={at(VB, sv(p)[0] + o[0], sv(p)[1] + o[1])}><M>{n}</M></div>
        ))}
        {om.map(([m, dx, dy], i) => <div key={i} className="vdemo-label small muted halo" style={at(VB, m[0] + dx, m[1] + dy)}><M>{t`\omega_${i + 1}`}</M></div>)}
        {big(vB) && <div className="vdemo-label small point halo" style={lab(past(B, vB, 6))}><M>{t`\v v_B`}</M></div>}
        {big(vD) && <div className="vdemo-label small point halo" style={lab(past(D, vD, -6))}><M>{t`\v v_D`}</M></div>}
        {closed && big(r.vC1) && <div className="vdemo-label point halo" style={lab(past(C, r.vC1))}><M>{t`\v v_C`}</M></div>}
        {!closed && <div className="vdemo-label small point halo" style={lab(past(C, r.vC1, 24))}>{tr('über ', 'via ')}<M>B</M></div>}
        {!closed && <div className="vdemo-label small halo pgr-k2" style={lab(past(C, r.vC2, -24))}>{tr('über ', 'via ')}<M>D</M></div>}
      </div>
      <figcaption className="vdemo-readout">
        <div className="pgr-sl">
          {names.map((n, i) => (
            <label key={i} className="slider">
              <span><M>{t`\omega_${i + 1}`}</M></span>
              <input type="range" min={-1} max={1} step={0.25} value={w[i]} aria-label={tr(`Drehgeschwindigkeit Stab ${n}`, `Angular velocity of bar ${n}`)} onChange={(e) => set(i, Number(e.target.value))} />
              <span className="val">{fmtNum(w[i], 2, lang)}</span>
            </label>
          ))}
        </div>
        <div className="v-presets">
          <button type="button" className="motion-btn" onClick={() => setW([1, 0.5, 1, 0.5])}>{tr('Gegenüber gleich', 'Opposite bars equal')}</button>
          <button type="button" className="motion-btn" onClick={() => setW([1, 0.5, 0.5, 1])}>{tr('Gegenüber verschieden', 'Opposite bars differ')}</button>
        </div>
        <div className={`v-result rt-readout ${closed ? 'pos' : 'neg'}`} aria-live="polite">
          <b className="tr-chip">{closed ? tr('beide Wege gleich', 'both routes agree') : tr('Widerspruch', 'contradiction')}</b>
        </div>
        <p className="vdemo-note">{closed
          ? tr(<><M>A</M> ruht. Über <M>B</M> und über <M>D</M> ergibt sich dasselbe <M p=".">{t`\v v_C`}</M></>, <><M>A</M> is at rest. Via <M>B</M> and via <M>D</M> we get the same <M p=".">{t`\v v_C`}</M></>)
          : tr(<>Zwei verschiedene <M>{t`\v v_C`}</M> (violette Lücke): So können sich starre Stäbe nicht bewegen.</>, <>Two different <M>{t`\v v_C`}</M> (purple gap): rigid bars cannot move like this.</>)}</p>
      </figcaption>
    </figure>
  );
}
