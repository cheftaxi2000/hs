/** Woche 11: Fläche in Polarkoordinaten, Bogenlänge als Polygonzug, Konvergenzradius. */
import { useState } from 'react';
import { M } from '../../components/Tex';
import { Band, Curve, PLabel, Path, Plot, Pt, Seg, VLine, usePlot } from '../../viz/plot/Plot';
import { Area, Marks } from './marks';
import {
  ARC_LENGTH, POL, POL_AREA, chordPoints, chords, cycPoint, lin, lorentz, lorentzCoeffs, polR, polar, polyAt, polygonLength,
  radius, sectorSum, sectors, type P2,
} from './math';
import { PlayButton, Slider, dims, num, t, usePlayer, useSize } from './ui';

const TAU = 2 * Math.PI;
const arc = (r: (p: number) => number, a: number, b: number, n = 40): P2[] => lin(a, b, n).map((p) => polar(r(p), p));

/* ================================================================ Sektorfläche */
const SX: [number, number] = [-3.8, 2.4], SY: [number, number] = [-0.55, 3.35];

export function PolarArea() {
  const size = useSize();
  const [raw, setRaw] = useState(6);
  const [pick, setPick] = useState(4);
  const pl = usePlayer(raw, setRaw, 1, 40, 6);
  const n = Math.max(1, Math.round(raw));
  const k = Math.min(pick, n);
  const list = sectors(n), q = list[k - 1], mid = (q.a + q.b) / 2, dphi = q.b - q.a;
  const d = size(dims(SX, SY, 84));
  return (
    <figure className="vdemo anab" ref={pl.ref}>
      <div className="vdemo-fig">
        <Plot x={SX} y={SY} {...d} grid={[1, 1]} tick={[1, 1]} label="Fläche zwischen zwei Strahlen und der Spirale, in Sektoren zerlegt">
          {list.map((s, i) => <Area key={i} role={i === k - 1 ? 'pt' : 'sec'} cls={i === k - 1 ? 'anab-strong' : i % 2 ? 'anab-mid' : ''}
            pts={[[0, 0], ...arc(() => s.r, s.a, s.b, Math.max(12, Math.ceil(96 / n)))]} />)}
          <Path pts={arc(polR, 0, POL.from)} role="aux" dashed />
          <Path pts={arc(polR, POL.from, POL.to, 80)} role="f" />
          <Seg a={[0, 0]} b={polar(polR(POL.from), POL.from)} role="fg" />
          <Seg a={[0, 0]} b={polar(polR(POL.to), POL.to)} role="fg" />
          <Pt x={0} y={0} role="fg" r={3.5} />
          <PLabel x={polar(polR(POL.from), POL.from)[0]} y={polar(polR(POL.from), POL.from)[1]} dx={8} anchor="l" tex={t`\varphi=30^\circ`} small />
          <PLabel x={polar(polR(POL.to), POL.to)[0]} y={polar(polR(POL.to), POL.to)[1]} dx={-18} dy={24} tex={t`\varphi=150^\circ`} small />
          <PLabel x={polar(q.r, mid)[0]} y={polar(q.r, mid)[1]} dx={15 * Math.cos(mid)} dy={-17 * Math.sin(mid)} tex={t`\Delta A`} role="pt" />
          <PLabel x={-1.25} y={2.95} anchor="r" tex={t`r(\varphi)=1+\varphi`} role="f" />
        </Plot>
      </div>
      <figcaption className="vdemo-readout">
        <Slider tex="n" value={n} min={1} max={40} step={1} onChange={(v) => { pl.stop(); setRaw(v); }} show={String(n)} aria="Anzahl Sektoren" />
        <Slider tex="k" value={k} min={1} max={n} step={1} onChange={setPick} show={String(k)} aria="Markierter Sektor" />
        <PlayButton on={pl.on} toggle={pl.toggle}>Verfeinern</PlayButton>
        <div className="v-result" style={{ color: 'var(--c-point)' }}><M>{t`\Delta A=\tfrac12\,r^2\,\Delta\varphi=\tfrac12\cdot ${num(q.r)}^2\cdot ${num(dphi, 3)}=${num(q.area, 3)}`}</M></div>
        <div className="v-result"><M>{t`\sum_{k=1}^{${n}}\tfrac12\,r_k^2\,\Delta\varphi=${num(sectorSum(n), 4)}`}</M></div>
        <div className="v-result pos"><M>{t`A=\tfrac12\int_{\pi/6}^{5\pi/6}(1+\varphi)^2\,\dd\varphi\approx ${num(POL_AREA, 4)}`}</M></div>
        <p className="vdemo-note">Jedes Stück ist ein Kreissektor mit dem Radius in seiner Mitte. Seine Fläche ist der Anteil <M>{t`\Delta\varphi/(2\pi)`}</M> der Kreisfläche <M p=",">{t`\pi r^2`}</M> also <M p=".">{t`\tfrac12 r^2\Delta\varphi`}</M></p>
      </figcaption>
    </figure>
  );
}

/* ================================================================ Bogenlänge */
const BX: [number, number] = [-0.4, 6.75], BY: [number, number] = [-0.5, 2.55];
const CYCLOID: P2[] = lin(0, TAU, 240).map((s) => cycPoint(s));

export function ArcLength() {
  const size = useSize();
  const [raw, setRaw] = useState(4);
  const [pick, setPick] = useState(2);
  const pl = usePlayer(raw, setRaw, 1, 48, 6);
  const n = Math.max(1, Math.round(raw));
  const k = Math.min(pick, n);
  const pts = chordPoints(n), c = chords(n)[k - 1];
  const corner: P2 = [c.b[0], c.a[1]];
  const d = size(dims(BX, BY, 90));
  const big = Math.abs(c.dx) > 0.5 && Math.abs(c.dy) > 0.32;
  return (
    <figure className="vdemo anab" ref={pl.ref}>
      <div className="vdemo-fig wide">
        <Plot x={BX} y={BY} {...d} className="wide" grid={[0, 0]} tick={[0, 0]} label="Zykloidenbogen und einbeschriebener Streckenzug">
          <Marks x={[[Math.PI, t`\pi`], [TAU, t`2\pi`]]} y={[[1, '1'], [2, '2']]} />
          <Path pts={CYCLOID} role="f" />
          <Path pts={pts} role="g" />
          {n <= 24 && pts.map((p, i) => <Pt key={i} x={p[0]} y={p[1]} role="g" r={3} />)}
          <Seg a={c.a} b={corner} role="fg" dashed />
          <Seg a={corner} b={c.b} role="fg" dashed />
          <Seg a={c.a} b={c.b} role="pt" width={3.6} />
          <Pt x={c.a[0]} y={c.a[1]} role="pt" r={3.5} /><Pt x={c.b[0]} y={c.b[1]} role="pt" r={3.5} />
          {big && <>
            <PLabel x={(c.a[0] + corner[0]) / 2} y={c.a[1]} dy={c.dy >= 0 ? 13 : -13} tex={t`\Delta x`} small />
            <PLabel x={corner[0]} y={(c.a[1] + c.b[1]) / 2} dx={7} anchor="l" tex={t`\Delta y`} small />
            <PLabel x={(c.a[0] + c.b[0]) / 2} y={(c.a[1] + c.b[1]) / 2} dx={c.dy >= 0 ? -9 : 9} dy={-12} anchor={c.dy >= 0 ? 'r' : 'l'} tex={t`\Delta s`} role="pt" small />
          </>}
        </Plot>
      </div>
      <figcaption className="vdemo-readout">
        <Slider tex="n" value={n} min={1} max={48} step={1} onChange={(v) => { pl.stop(); setRaw(v); }} show={String(n)} aria="Anzahl Strecken" />
        <Slider tex="k" value={k} min={1} max={n} step={1} onChange={setPick} show={String(k)} aria="Markierte Strecke" />
        <PlayButton on={pl.on} toggle={pl.toggle}>Verfeinern</PlayButton>
        <div className="v-result" style={{ color: 'var(--c-point)' }}><M>{t`\begin{aligned}\Delta s&=\sqrt{\Delta x^2+\Delta y^2}\\ &=\sqrt{${num(c.dx, 3)}^2+${c.dy < -0.0004 ? `(${num(c.dy, 3)})` : num(c.dy, 3)}^2}=${num(c.ds, 3)}\end{aligned}`}</M></div>
        <div className="v-result" style={{ color: 'var(--a-g)' }}><M>{t`L_{${n}}=\sum\Delta s=${num(polygonLength(n), 4)}`}</M></div>
        <div className="v-result pos"><M>{t`L=\int_0^{2\pi}\sqrt{\dot x^2+\dot y^2}\,\dd t=${num(ARC_LENGTH, 0)}`}</M></div>
        <p className="vdemo-note">Ein Bogen der Zykloide <M p=".">{t`(t-\sin t,\;1-\cos t)`}</M> Jedes kurze Stück ist fast gerade, seine Länge folgt aus Pythagoras. Mit <M>n=1</M> misst man nur die Strecke <M p=",">{t`2\pi\approx 6{,}28`}</M> mit feinerer Teilung strebt die Summe gegen <M p=".">8</M></p>
      </figcaption>
    </figure>
  );
}

/* ================================================================ Konvergenzradius */
const CX: [number, number] = [-4.4, 4.4], CY1: [number, number] = [-2.55, 2.55], CY2: [number, number] = [-0.7, 1.9];

function Disk({ x0, r }: { x0: number; r: number }) {
  const f = usePlot();
  return <circle className="anab-disk" cx={f.sx(x0)} cy={f.sy(0)} r={f.sx(x0 + r) - f.sx(x0)} />;
}
function Cross({ x, y }: { x: number; y: number }) {
  const f = usePlot(), X = f.sx(x), Y = f.sy(y);
  return <path className="anab-cross" d={`M${X - 6},${Y - 6}L${X + 6},${Y + 6}M${X - 6},${Y + 6}L${X + 6},${Y - 6}`} />;
}

export function ConvergenceRadius() {
  const size = useSize();
  const [x0, setX0] = useState(0);
  const [raw, setRaw] = useState(8);
  const pl = usePlayer(raw, setRaw, 0, 40, 5);
  const N = Math.round(raw);
  const rho = radius(x0), c = lorentzCoeffs(x0, N);
  const S = (x: number) => polyAt(c, x - x0);
  const d = size(dims(CX, CY1, 58));
  return (
    <figure className="vdemo anab" ref={pl.ref}>
      <div className="anab-stack">
        <Plot x={CX} y={CY1} {...d} grid={[1, 1]} tick={[1, 0]} axes={[t`\mathrm{Re}`, t`\mathrm{Im}`]} label="Komplexe Ebene: Konvergenzkreis bis zu den Polen bei plus und minus i">
          <Disk x0={x0} r={rho} />
          <Seg a={[x0 - rho, 0]} b={[x0 + rho, 0]} role="sec" width={5} />
          <Seg a={[x0, 0]} b={[0, 1]} role="fg" dashed />
          <Cross x={0} y={1} /><Cross x={0} y={-1} />
          <Pt x={x0} y={0} role="fg" r={4.5} />
          <PLabel x={0} y={1} dx={x0 > 0 ? -10 : 10} dy={-11} anchor={x0 > 0 ? 'r' : 'l'} tex="i" role="pt" />
          <PLabel x={0} y={-1} dx={x0 > 0 ? -10 : 10} dy={12} anchor={x0 > 0 ? 'r' : 'l'} tex="-i" role="pt" />
          <PLabel x={x0 / 2} y={0.5} dx={x0 > 0 ? 7 : -7} dy={-5} anchor={x0 > 0 ? 'l' : 'r'} tex={t`\rho`} />
          <PLabel x={x0} y={0} dy={15} tex="x_0" />
        </Plot>
        <Plot x={CX} y={CY2} {...size({ w: dims(CX, CY1, 58).w, h: 230 }, 180)} grid={[1, 1]} tick={[1, 1]} axes={['x', '']} label="Funktion und Partialsumme der Potenzreihe auf der reellen Achse">
          <Band from={x0 - rho} to={x0 + rho} vertical />
          <VLine x={x0 - rho} role="sec" /><VLine x={x0 + rho} role="sec" />
          <Curve f={lorentz} role="f" />
          <Curve f={S} role="g" n={900} />
          <Pt x={x0} y={lorentz(x0)} role="fg" r={4.5} />
          <PLabel x={-3.4} y={lorentz(3.4)} dy={-15} tex="f(x)" role="f" />
          <PLabel x={x0 + rho + 0.18} y={1.62} anchor="l" tex={`S_{${N}}(x)`} role="g" />
        </Plot>
      </div>
      <figcaption className="vdemo-readout">
        <Slider tex="x_0" value={x0} min={-2} max={2} step={0.25} onChange={setX0} show={num(x0)} aria="Entwicklungspunkt" />
        <Slider tex="N" value={N} min={0} max={40} step={1} onChange={(v) => { pl.stop(); setRaw(v); }} show={String(N)} aria="Grad der Partialsumme" />
        <PlayButton on={pl.on} toggle={pl.toggle}>Glieder dazunehmen</PlayButton>
        <div className="v-result"><M>{t`\begin{aligned}f(x)&=\dfrac{1}{1+x^2}\\ S_N(x)&=\sum_{k=0}^{N}a_k\,(x-x_0)^k\end{aligned}`}</M></div>
        <div className="v-result pos"><M>{t`\rho=|x_0-i|=\sqrt{x_0^2+1}=${num(rho, 3)}`}</M></div>
        <p className="vdemo-note">Auf der reellen Achse ist <M>f</M> überall glatt. Trotzdem passt die Reihe nur im markierten Intervall. Der Grund liegt in der komplexen Ebene: Der Kreis um <M>x_0</M> reicht genau bis zu den Polen <M p=".">{t`\pm i`}</M></p>
      </figcaption>
    </figure>
  );
}
