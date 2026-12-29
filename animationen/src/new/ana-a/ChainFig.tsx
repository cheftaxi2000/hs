import { useState } from 'react';
import { M } from '../../components/Tex';
import { CHAIN_DX, CHAIN_W, CHAIN_X0, chain, isRounded, short } from './chain';
import './ana-a.css';

const t = String.raw;
const H = 262;
const ROW = [40, 130, 220];

/** HTML-Beschriftung über dem SVG, Position in viewBox-Einheiten. */
function Lbl({ x, y, tex, cls = '', anchor = 'c' }: { x: number; y: number; tex: string; cls?: string; anchor?: 'c' | 'l' | 'r' }) {
  return (
    <span className={`ana-a-lbl a-${anchor} ${cls}`} style={{ left: `${(100 * x) / CHAIN_W}%`, top: `${(100 * y) / H}%` }}>
      <M>{tex}</M>
    </span>
  );
}

export function ChainFig() {
  const [i, setI] = useState(CHAIN_DX.length - 1);
  const c = chain(CHAIN_DX[i]);
  const rows = [
    { key: 'x', end: c.px, val: c.x1, name: 'x', delta: t`\Delta x = ${short(c.dx)}` },
    { key: 'u', end: c.pu, val: c.u1, name: 'u = x^2', delta: t`\Delta u ${isRounded(c.du, 4) ? '\\approx' : '='} ${short(c.du, 4)}` },
    { key: 'y', end: c.py, val: c.y1, name: 'y = u^2', delta: t`\Delta y ${isRounded(c.dy, 4) ? '\\approx' : '='} ${short(c.dy, 4)}` },
  ];
  const fac = (v: number) => t`${isRounded(v, 4) ? '\\approx' : '='} ${short(v, 4)}`;
  return (
    <figure className="vdemo ana-a-chain">
      <div className="vdemo-fig wide">
        <div className="ana-a-stage">
          <svg viewBox={`0 0 ${CHAIN_W} ${H}`} role="img" aria-label="Drei Zahlengeraden für x, u und y: ein kleines Stück wird zweimal nacheinander gestreckt">
            {[0, 1].map((k) => (
              <polygon key={k} className={`ana-a-fan s${k}`}
                points={`${CHAIN_X0},${ROW[k]} ${rows[k].end},${ROW[k]} ${rows[k + 1].end},${ROW[k + 1]} ${CHAIN_X0},${ROW[k + 1]}`} />
            ))}
            {rows.map((r, k) => (
              <g key={r.key} className={`ana-a-row r${k}`}>
                <line className="ana-a-axis" x1={8} y1={ROW[k]} x2={CHAIN_W - 6} y2={ROW[k]} />
                <path className="ana-a-head" d={`M${CHAIN_W},${ROW[k]} l-9,-4 v8 z`} />
                <line className="ana-a-seg" x1={CHAIN_X0} y1={ROW[k]} x2={r.end} y2={ROW[k]} />
                <line className="ana-a-tick" x1={CHAIN_X0} y1={ROW[k] - 7} x2={CHAIN_X0} y2={ROW[k] + 7} />
                <line className="ana-a-tick" x1={r.end} y1={ROW[k] - 7} x2={r.end} y2={ROW[k] + 7} />
              </g>
            ))}
          </svg>
          {rows.map((r, k) => (
            <span key={r.key}>
              <Lbl x={CHAIN_W - 4} y={ROW[k] - 19} anchor="r" tex={r.name} cls={`ink${k}`} />
              <Lbl x={CHAIN_X0 - 4} y={ROW[k] - 19} anchor="l" tex={r.delta} cls={`ink${k}`} />
              <Lbl x={CHAIN_X0} y={ROW[k] + 20} tex="1" cls="num" />
              <Lbl x={r.end - 5} y={ROW[k] + 20} anchor="l" tex={short(r.val)} cls="num" />
            </span>
          ))}
          <Lbl x={CHAIN_W - 4} y={(ROW[0] + ROW[1]) / 2 - 2} anchor="r" tex={t`\tfrac{\Delta u}{\Delta x} ${fac(c.qU)}`} cls="fac" />
          <Lbl x={CHAIN_W - 4} y={(ROW[1] + ROW[2]) / 2 - 2} anchor="r" tex={t`\tfrac{\Delta y}{\Delta u} ${fac(c.qY)}`} cls="fac" />
        </div>
      </div>
      <figcaption className="vdemo-readout">
        <label className="slider wide-slider"><span><M>{t`\Delta x`}</M></span>
          <input type="range" min={0} max={CHAIN_DX.length - 1} step={1} value={i} onChange={(e) => setI(Number(e.target.value))} aria-label="Delta x" />
          <span className="val"><M>{short(c.dx)}</M></span></label>
        <div className="v-result"><M>{t`\frac{\Delta y}{\Delta x} = \frac{\Delta y}{\Delta u}\cdot\frac{\Delta u}{\Delta x} ${isRounded(c.q, 4) ? '\\approx' : '='} ${short(c.q, 4)}`}</M></div>
        <div className="v-result pos"><M>{t`\Delta x \to 0:\quad \frac{\dd y}{\dd x} = 2u \cdot 2x = 2\cdot 2 = 4`}</M></div>
        <p className="vdemo-note">Jede Stufe streckt das kleine Stück um ihren eigenen Faktor, hintereinander werden die Faktoren multipliziert. Beim Verkleinern von <M>{t`\Delta x`}</M> wirkt eine Lupe: <M>{t`\Delta x`}</M> bleibt im Bild gleich lang.</p>
      </figcaption>
    </figure>
  );
}
