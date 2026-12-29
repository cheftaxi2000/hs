/** Woche 9: Krümmungskreis, Riemann-Summen, Hauptsatz. */
import { useState } from 'react';
import { M } from '../../components/Tex';
import { Curve, Line, PLabel, Path, Plot, Pt, Seg } from '../../viz/plot/Plot';
import { Area, rect } from './marks';
import {
  H_ZEROS, R_INT, ellCenter, ellCurvature, ellEvolute, ellPoint, hF, hf, lin, lowerSum, rf, strips, upperSum, type P2,
} from './math';
import { PlayButton, Slider, dims, num, t, usePlayer, useSize } from './ui';

const TAU = 2 * Math.PI;

/* ================================================================ Krümmungskreis und Evolute */
const KX: [number, number] = [-4.4, 4.4], KY: [number, number] = [-3.5, 3.5];
const ELLIPSE: P2[] = lin(0, TAU, 240).map((s) => ellPoint(s));
const EVOLUTE: P2[] = lin(0, TAU, 320).map((s) => ellEvolute(s));
const SPOTS = [{ label: 'rechter Scheitel', s: 0 }, { label: 'schräg', s: 0.95 }, { label: 'oberer Scheitel', s: Math.PI / 2 }];

export function CurvatureCircle() {
  const size = useSize();
  const [s, setS] = useState(0.95);
  const [full, setFull] = useState(false);
  const pl = usePlayer(s, setS, 0, TAU, 0.7);
  const P = ellPoint(s), C = ellCenter(s), k = ellCurvature(s), rho = 1 / k;
  const circle: P2[] = lin(0, TAU, 160).map((a) => [C[0] + rho * Math.cos(a), C[1] + rho * Math.sin(a)]);
  const tx = -2 * Math.sin(s), ty = 1.25 * Math.cos(s), tl = Math.hypot(tx, ty);
  const d = size(dims(KX, KY, 56));
  const out: P2 = [(P[0] - C[0]) / rho, (P[1] - C[1]) / rho]; // von M nach P
  return (
    <figure className="vdemo anab" ref={pl.ref}>
      <div className="vdemo-fig">
        <Plot x={KX} y={KY} {...d} grid={[1, 1]} tick={[3, 3]} label="Ellipse mit Krümmungskreis und Evolute">
          {full && <g className="anab-faint"><Path pts={EVOLUTE} role="asym" dashed /></g>}
          <Path pts={lin(0, s, Math.max(2, Math.ceil(s * 60))).map((u) => ellEvolute(u))} role="asym" />
          <Path pts={ELLIPSE} role="f" />
          <g className="anab-faint"><Seg a={[P[0] - (1.9 * tx) / tl, P[1] - (1.9 * ty) / tl]} b={[P[0] + (1.9 * tx) / tl, P[1] + (1.9 * ty) / tl]} role="fg" dashed /></g>
          <Path pts={circle} role="g" />
          <Seg a={C} b={P} role="g" dashed />
          <Pt x={C[0]} y={C[1]} role="asym" r={4.5} />
          <Pt x={P[0]} y={P[1]} role="pt" r={5} />
          <PLabel x={P[0]} y={P[1]} dx={out[0] * 15} dy={-out[1] * 15} tex="P" role="pt" />
          <PLabel x={C[0]} y={C[1]} dx={-out[0] * 14} dy={out[1] * 14} tex="M" role="asym" />
          <PLabel x={(C[0] + P[0]) / 2} y={(C[1] + P[1]) / 2} dx={-out[1] * 12} dy={-out[0] * 12} tex={t`\rho`} role="g" />
        </Plot>
      </div>
      <figcaption className="vdemo-readout">
        <Slider tex="t" value={s} min={0} max={TAU} step={0.005} onChange={(x) => { pl.stop(); setS(x); }} show={num(s)} aria="Parameter t" />
        <div className="v-presets">{SPOTS.map((q) => <button key={q.label} type="button" aria-pressed={Math.abs(s - q.s) < 0.003} onClick={() => { pl.stop(); setS(q.s); }}>{q.label}</button>)}</div>
        <PlayButton on={pl.on} toggle={pl.toggle}>Evolute zeichnen</PlayButton>
        <label className="toggle"><input type="checkbox" checked={full} onChange={(e) => setFull(e.target.checked)} /> ganze Evolute zeigen</label>
        <div className="v-result"><M>{t`k=${num(k, 3)}\qquad \rho=\dfrac{1}{k}=${num(rho)}`}</M></div>
        <p className="vdemo-note">Ellipse <M p=".">{t`\v r(t)=(2\cos t,\;1{,}25\sin t)`}</M> Der Kreis in <M>P</M> hat dieselbe Tangente und dieselbe Krümmung. Sein Mittelpunkt <M>M</M> läuft auf der violetten <b>Evolute</b>.</p>
      </figcaption>
    </figure>
  );
}

/* ================================================================ Unter- und Obersummen */
const RX: [number, number] = [-0.35, 4.4], RY: [number, number] = [-0.4, 4];

export function RiemannSums() {
  const size = useSize();
  const [raw, setRaw] = useState(6);
  const pl = usePlayer(raw, setRaw, 1, 80, 9);
  const n = Math.max(1, Math.round(raw));
  const U = lowerSum(n), O = upperSum(n);
  return (
    <figure className="vdemo anab" ref={pl.ref}>
      <div className="vdemo-fig">
        <Plot x={RX} y={RY} {...size({ w: 500, h: 340 })} grid={[1, 1]} tick={[1, 1]} label="Untersumme und Obersumme">
          <g className={n > 24 ? 'anab-thin' : undefined}>
            {strips(n).map((q, i) => <g key={i}>
              <Area pts={rect(q.x0, q.x1, 0, q.min)} role="f" cls="anab-mid" />
              <Area pts={rect(q.x0, q.x1, q.min, q.max)} role="g" cls="anab-mid" />
            </g>)}
          </g>
          <Curve f={rf} dom={[0, 4]} role="fg" />
          <PLabel x={3.55} y={rf(3.55)} dx={-10} anchor="r" tex="f(x)" />
        </Plot>
      </div>
      <figcaption className="vdemo-readout">
        <div className="anab-key"><span><i className="box" style={{ background: 'var(--a-f)', opacity: 0.55 }} />Untersumme <M>U_n</M></span><span><i className="box" style={{ background: 'var(--a-g)', opacity: 0.55 }} />Unterschied zur Obersumme <M>O_n</M></span></div>
        <Slider tex="n" value={n} min={1} max={80} step={1} onChange={(x) => { pl.stop(); setRaw(x); }} show={String(n)} aria="Anzahl Streifen" />
        <PlayButton on={pl.on} toggle={pl.toggle}>Verfeinern</PlayButton>
        <div className="v-result"><M>{t`U_{${n}}=${num(U, 3)}\;\le\;\int_0^4 f\,\dd x=\tfrac{22}{3}\approx ${num(R_INT, 3)}\;\le\;O_{${n}}=${num(O, 3)}`}</M></div>
        <div className="v-result"><M>{t`O_{${n}}-U_{${n}}=${num(O - U, 3)}`}</M></div>
        <p className="vdemo-note">In jedem Streifen nimmt <M>U_n</M> den kleinsten und <M>O_n</M> den grössten Funktionswert als Höhe. Die rosa Kästchen werden mit <M>n</M> immer flacher: Beide Summen klemmen dieselbe Zahl ein.</p>
      </figcaption>
    </figure>
  );
}

/* ================================================================ Hauptsatz */
const HX: [number, number] = [-0.45, 6.75], HY1: [number, number] = [-1.35, 2.45], HY2: [number, number] = [-0.45, 3.4];
const graph = (f: (x: number) => number, a: number, b: number): P2[] => lin(a, b, Math.max(2, Math.ceil((b - a) * 40))).map((x) => [x, f(x)]);
/** Fläche zwischen Graph und Achse, an den Nullstellen getrennt. */
function pieces(a: number, b: number) {
  const cuts = [a, ...H_ZEROS.filter((z) => z > a && z < b), b];
  return cuts.slice(0, -1).map((p, i) => ({ pos: hf((p + cuts[i + 1]) / 2) >= 0, pts: [[p, 0], ...graph(hf, p, cuts[i + 1]), [cuts[i + 1], 0]] as P2[] }));
}

export function Fundamental() {
  const size = useSize();
  const [x, setX] = useState(1.1);
  const [h, setH] = useState(0.8);
  const pl = usePlayer(x, setX, 0, 5.5, 0.8);
  const F = hF(x), F2 = hF(x + h), q = (F2 - F) / h, f = hf(x);
  return (
    <figure className="vdemo anab" ref={pl.ref}>
      <div className="anab-stack">
        <Plot x={HX} y={HY1} {...size({ w: 540, h: 214 }, 180)} grid={[1, 1]} tick={[1, 1]} axes={['t', '']} label="Integrand f mit der Fläche bis x und einem Streifen der Breite h">
          {pieces(0, x).map((p, i) => <Area key={i} pts={p.pts} role={p.pos ? 'f' : 'g'} cls="anab-mid anab-bare" />)}
          <Area pts={[[x, 0], ...graph(hf, x, x + h), [x + h, 0]]} role="sec" cls="anab-strong" />
          <Curve f={hf} dom={[0, 6.7]} role="f" />
          <Seg a={[x, 0]} b={[x, f]} role="pt" width={2.4} />
          <Pt x={x} y={f} role="pt" r={4.5} />
          <PLabel x={x} y={f} dx={8} dy={f >= 0 ? -13 : 13} anchor="l" tex="f(x)" role="pt" />
          <PLabel x={3.14} y={1.75} tex="f(t)" role="f" />
        </Plot>
        <Plot x={HX} y={HY2} {...size({ w: 540, h: 220 }, 190)} grid={[1, 1]} tick={[1, 1]} axes={['x', '']} label="Flächenfunktion F mit Sekante und Tangente">
          <Path pts={graph(hF, 0, 6.7)} role="aux" dashed />
          <Path pts={graph(hF, 0, Math.max(0.001, x))} role="f" />
          <Line p={[x, F]} m={q} role="sec" dom={[x - 0.5, x + h + 0.5]} />
          <Line p={[x, F]} m={f} role="tan" dom={[x - 0.9, x + 0.9]} />
          <Pt x={x + h} y={F2} role="sec" r={4} />
          <Pt x={x} y={F} role="pt" r={5} />
          <PLabel x={6.05} y={hF(6.05)} dx={-9} dy={-4} anchor="r" tex="F(x)" role="f" />
        </Plot>
      </div>
      <figcaption className="vdemo-readout">
        <Slider tex="x" value={x} min={0} max={5.5} step={0.01} onChange={(v) => { pl.stop(); setX(v); }} show={num(x)} aria="Stelle x" />
        <Slider tex="h" value={h} min={0.01} max={1.2} step={0.01} onChange={setH} show={num(h)} aria="Streifenbreite h" />
        <PlayButton on={pl.on} toggle={pl.toggle}><M>x</M> wandern lassen</PlayButton>
        <div className="v-result"><M>{t`F(x)=\int_0^{x} f(t)\,\dd t=${num(F)}`}</M></div>
        <div className="v-result" style={{ color: 'var(--c-rho-text)' }}><M>{t`\dfrac{F(x+h)-F(x)}{h}=${num(q, 3)}`}</M></div>
        <div className="v-result" style={{ color: 'var(--a-g)' }}><M>{t`F'(x)=f(x)=${num(f, 3)}`}</M></div>
        <p className="vdemo-note">Oben: Rückt die Grenze um <M>h</M> weiter, kommt der türkise Streifen dazu. Unten: die Sekante über diesem Stück. Für <M>{t`h\to 0`}</M> wird sie zur Tangente mit Steigung <M p=".">f(x)</M> Wo <M>f</M> negativ ist (rosa), nimmt <M>F</M> ab.</p>
      </figcaption>
    </figure>
  );
}
