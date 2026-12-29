/** Figuren zu Kapitel 7: Kräftemittelpunkt, Streckenlast, Loch als negative Fläche. */
import { useEffect, useRef, useState } from 'react';
import { M } from '../../components/Tex';
import { fmtNum } from '../../i18n';
import { useReducedMotion } from '../../viz/figUtils';
import { SceneView } from '../../viz/force/K7Svg';
import { useTicker } from '../../viz/force/lpDraw';
import { discWithHole, forceCenter, trapezLoad, type XY } from './calc';
import {
  CH, CW, DR, HH, HW, LH, LOAD_L, LW, PTS0, centerScene, clampHole, clampPt, fromPx7, holeFromPx, holePx, holeScene, loadScene, toPx7,
} from './scenes7';
import { Chips, Slider, nearest, tex as t, useDrag } from './ui';

const n = (x: number, d = 2) => fmtNum(x, d, 'de', true);

export function CenterFig() {
  const [pts, setPts] = useState<XY[]>(PTS0);
  const [F, setF] = useState([1.5, 2.5, 2]);
  const [deg, setDeg] = useState(270);
  const [trail, setTrail] = useState<number[]>([225, 320]);
  const [spin, setSpin] = useState(false);
  const reduced = useReducedMotion();
  const ref = useRef<HTMLElement>(null);
  const tick = useTicker(ref, spin);
  const last = useRef(0);
  useEffect(() => {
    const dt = tick - last.current;
    last.current = tick;
    if (spin && dt > 0 && dt < 0.5) setDeg((d) => (d + 40 * dt) % 360);
  }, [tick, spin]);
  const keep = (d: number) => setTrail((tr) => (tr.some((x) => Math.abs(((x - d + 540) % 360) - 180) < 14) ? tr : [...tr.slice(-7), Math.round(d)]));
  useEffect(() => { if (spin) keep(deg); }, [spin, Math.round(deg / 30)]); // eslint-disable-line react-hooks/exhaustive-deps
  const { svgRef, handlers } = useDrag(CW, CH, (p) => nearest(p, pts.map(toPx7)), (i, p) => { setPts((q) => q.map((v, k) => (k === i ? clampPt(fromPx7(p)) : v))); setTrail([]); });
  const c = forceCenter(pts, F);
  const scene = centerScene(pts, F, deg, trail);
  return (
    <figure className="vdemo mc-fig" ref={ref}>
      <SceneView scene={scene} W={CW} H={CH} svgRef={svgRef} handlers={handlers} className="mc-drag"
        label="Drei parallele Kräfte an einem Körper; die Wirkungslinie der Resultierenden geht in jeder Richtung durch denselben Punkt S"
        extra={pts.map((p, i) => { const q = toPx7(p); return <circle key={i} className="kf-handle pt" cx={q[0]} cy={q[1]} r={12} />; })} />
      <figcaption className="vdemo-readout mc-read">
        <Slider label={<M>{t`\theta`}</M>} min={0} max={355} step={5} value={Math.round(deg / 5) * 5 % 360} onChange={(v) => { setSpin(false); setDeg(v); }} show={<M>{t`${Math.round(deg)}^\circ`}</M>} />
        {F.map((f, i) => (
          <Slider key={i} label={<M>{t`F_${i + 1}`}</M>} min={1} max={2.5} step={0.5} value={f} onChange={(v) => { setF(F.map((x, k) => (k === i ? v : x))); setTrail([]); }} show={<M>{n(f, 1)}</M>} />
        ))}
        <div className="v-presets">
          {!reduced && <button type="button" aria-pressed={spin} onClick={() => setSpin((s) => !s)}>{spin ? 'Anhalten' : 'Alle Kräfte drehen'}</button>}
          <button type="button" onClick={() => keep(deg)}>Linie merken</button>
          <button type="button" onClick={() => setTrail([])}>Linien löschen</button>
        </div>
        <div className="v-result mc-eq"><M>{t`\v r_S=\dfrac{\sum F_i\,\v r_i}{\sum F_i}=(${n(c.x)};\ ${n(c.y)})`}</M></div>
      </figcaption>
    </figure>
  );
}

export function LoadFig() {
  const [q1, setQ1] = useState(1.5);
  const [q2, setQ2] = useState(3.5);
  const [mode, setMode] = useState<'one' | 'two'>('one');
  const tl = trapezLoad(q1, q2, LOAD_L);
  const set = (a: number, b: number) => { setQ1(a); setQ2(b); };
  const scene = loadScene(q1, q2, mode === 'two');
  return (
    <figure className="vdemo mc-fig">
      <SceneView scene={scene} W={LW} H={LH} label="Trapezlast auf einem Balken der Länge 6 m und die gleichwertige Einzelkraft" />
      <figcaption className="vdemo-readout mc-read">
        <Slider label={<M>q_1</M>} min={0} max={4} step={0.5} value={q1} onChange={(v) => set(v, v + q2 > 0 ? q2 : 0.5)} show={<M>{t`${n(q1, 1)}\,\tfrac{\text{kN}}{\text{m}}`}</M>} />
        <Slider label={<M>q_2</M>} min={0} max={4} step={0.5} value={q2} onChange={(v) => set(q1 + v > 0 ? q1 : 0.5, v)} show={<M>{t`${n(q2, 1)}\,\tfrac{\text{kN}}{\text{m}}`}</M>} />
        <div className="v-presets">
          <button type="button" aria-pressed={q1 === 3 && q2 === 3} onClick={() => set(3, 3)}>Gleichlast</button>
          <button type="button" aria-pressed={q1 === 0 && q2 === 3.5} onClick={() => set(0, 3.5)}>Dreieck</button>
          <button type="button" aria-pressed={q1 === 1.5 && q2 === 3.5} onClick={() => set(1.5, 3.5)}>Trapez</button>
        </div>
        <Chips label="Ersatz" value={mode} onPick={setMode} items={[{ id: 'one', label: 'eine Kraft' }, { id: 'two', label: 'Rechteck + Dreieck' }]} />
        {mode === 'one' ? (
          <>
            <div className="v-result mc-eq"><M>{t`R=\tfrac{q_1+q_2}{2}\,L=${n(tl.R, 1)}\ \text{kN}`}</M></div>
            <div className="v-result mc-eq"><M>{t`x_S=\dfrac{L\,(q_1+2q_2)}{3\,(q_1+q_2)}=${n(tl.xS)}\ \text{m}`}</M></div>
          </>
        ) : (
          <>
            {tl.rect.R > 0 && <div className="v-result mc-eq"><M>{t`R_1=${n(tl.rect.R, 1)}\ \text{kN bei}\ x=${n(tl.rect.x, 1)}\ \text{m}`}</M></div>}
            {tl.tri.R > 0 && <div className="v-result mc-eq"><M>{t`R_2=${n(tl.tri.R, 1)}\ \text{kN bei}\ x=${n(tl.tri.x, 1)}\ \text{m}`}</M></div>}
          </>
        )}
      </figcaption>
    </figure>
  );
}

export function HoleFig() {
  const [r, setR] = useState(0.5);
  const [c, setC] = useState<XY>({ x: 0.45, y: 0 });
  const d = discWithHole(c, r);
  const { svgRef, handlers } = useDrag(HW, HH, (p) => nearest(p, [holePx(c)], r * DR + 12), (_, p) => setC(clampHole(holeFromPx(p), r)));
  const scene = holeScene(c, r);
  const C = holePx(c);
  const set = (nr: number, nc: XY) => { setR(nr); setC(clampHole(nc, nr)); };
  return (
    <figure className="vdemo mc-fig">
      <SceneView scene={scene} W={HW} H={HH} svgRef={svgRef} handlers={handlers} className="mc-drag" label="Kreisscheibe mit verschiebbarem Loch; der Schwerpunkt wandert vom Loch weg"
        extra={<circle className="kf-handle pt" cx={C[0]} cy={C[1]} r={r * DR} style={{ fill: 'transparent', stroke: 'none' }} />} />
      <figcaption className="vdemo-readout mc-read">
        <Slider label={<M>r</M>} min={0.15} max={0.65} step={0.05} value={r} onChange={(v) => set(v, c)} show={<M>{t`${n(r)}\,R`}</M>} />
        <Slider label={<M>c_x</M>} min={-0.8} max={0.8} step={0.05} value={c.x} onChange={(v) => set(r, { x: v, y: c.y })} show={<M>{t`${n(c.x)}\,R`}</M>} />
        <Slider label={<M>c_y</M>} min={-0.8} max={0.8} step={0.05} value={c.y} onChange={(v) => set(r, { x: c.x, y: v })} show={<M>{t`${n(c.y)}\,R`}</M>} />
        <div className="v-presets"><button type="button" onClick={() => set(0.5, { x: 0.5, y: 0 })}>Loch mit <M>{'r=R/2'}</M> am Rand</button></div>
        <table className="mc-table">
          <thead><tr><th>Teil</th><th><M>{t`A_i/R^2`}</M></th><th><M>x_i/R</M></th><th><M>y_i/R</M></th></tr></thead>
          <tbody>
            <tr><td>Scheibe</td><td><M>{n(Math.PI)}</M></td><td><M>0</M></td><td><M>0</M></td></tr>
            <tr><td>Loch</td><td><M>{n(d.A2)}</M></td><td><M>{n(c.x)}</M></td><td><M>{n(c.y)}</M></td></tr>
            <tr className="sum"><td>mit Loch</td><td><M>{n(d.A)}</M></td><td><M>{n(d.S.x)}</M></td><td><M>{n(d.S.y)}</M></td></tr>
          </tbody>
        </table>
      </figcaption>
    </figure>
  );
}
