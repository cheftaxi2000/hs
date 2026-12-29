/** Woche 14: uneigentliche Integrale von x^(-p). */
import { useState } from 'react';
import { M } from '../../components/Tex';
import { Curve, HLine, PLabel, Path, Plot, Pt, Seg } from '../../viz/plot/Plot';
import { Area, Marks } from './marks';
import { cutArea, improperLimit, lin, type P2, type Side } from './math';
import { Choice, PlayButton, R, Slider, num, t, usePlayer, useSize } from './ui';

const D = 4; // vier Zehnerpotenzen

export function Improper() {
  const size = useSize();
  const [side, setSide] = useState<Side>('inf');
  const [p, setP] = useState(2);
  const [d, setD] = useState(0.7);
  const pl = usePlayer(d, setD, 0, D, 0.6);
  const inf = side === 'inf';
  const f = (x: number) => (x > 0 ? x ** -p : NaN);
  const cut = 10 ** (inf ? d : -d);
  const A = cutArea(side, p, d), L = improperLimit(side, p), conv = Number.isFinite(L);
  const X: [number, number] = inf ? [-0.6, 12.4] : [-0.08, 1.5];
  const Y: [number, number] = inf ? [-0.3, 2.2] : [-0.9, 8];
  const lo = inf ? 1 : Math.max(cut, 1e-4), hi = inf ? Math.min(cut, 12.4) : 1;
  // Stützstellen geometrisch verteilt, damit die Spitze bei 0 sauber wird
  const under: P2[] = hi > lo ? [[lo, 0], ...lin(0, 1, 120).map((s): P2 => { const x = lo * (hi / lo) ** s; return [x, Math.min(f(x), Y[1] * 1.4)]; }), [hi, 0]] : [];
  const cutTex = inf ? 'R' : t`\varepsilon`;
  const cutVal = inf ? num(cut, cut < 100 ? 1 : 0) : d < 2 ? num(cut, 3) : t`10^{-${num(d, 1)}}`;
  const area = (v: number) => num(v, v < 100 ? 3 : 0);
  const Ymax = 8.6;
  return (
    <figure className="vdemo anab" ref={pl.ref}>
      <div className="anab-stack">
        <Plot x={X} y={Y} {...size({ w: 540, h: 250 }, 200)} grid={inf ? [1, 1] : [0.5, 2]} tick={inf ? [1, 1] : [0.5, 2]} axes={['x', '']} label="Graph von x hoch minus p mit der abgeschnittenen Fläche">
          {under.length > 0 && <Area pts={under} role="f" cls="anab-mid" />}
          {Math.abs(p - 1) > 0.02 && <Curve f={(x) => (x > 0 ? 1 / x : NaN)} role="aux" dashed n={1200} />}
          <Curve f={f} role="f" n={1600} />
          <Seg a={[1, 0]} b={[1, 1]} role="fg" />
          {(!inf || cut <= 12) && <Seg a={[inf ? cut : lo, 0]} b={[inf ? cut : lo, Math.min(f(inf ? cut : lo), Y[1])]} role="pt" width={2.5} />}
          <PLabel x={inf ? 8.6 : 1.05} y={inf ? 1.75 : 6.4} anchor="l" tex={t`\text{——}\ \ x^{-${num(p)}}`} role="f" />
          {Math.abs(p - 1) > 0.02 && <PLabel x={inf ? 8.6 : 1.05} y={inf ? 1.35 : 4.9} anchor="l" tex={t`\text{- - -}\ \ x^{-1}`} role="muted" />}
          {inf && cut <= 12 && <PLabel x={cut} y={0} dy={25} tex="R" role="pt" small />}
          {inf && cut > 12 && <PLabel x={12.2} y={0.95} anchor="r" tex={t`\text{weiter bis }R=${cutVal}\ \to`} role="pt" small />}
          {!inf && cut >= 0.05 && <PLabel x={lo} y={0} dy={14} tex={t`\varepsilon`} role="pt" small />}
        </Plot>
        <Plot x={[-0.3, D + 0.35]} y={[-1.1, Ymax]} {...size({ w: 540, h: 250 }, 200)} grid={[1, 2]} tick={[0, 0]} axes={[cutTex, 'A']} label="Fläche in Abhängigkeit von der Schnittstelle, logarithmische Achse">
          <Marks x={[0, 1, 2, 3, 4].map((k): [number, string] => [k, k === 0 ? '1' : inf ? `10^{${k}}` : `10^{-${k}}`])} y={[[2, '2'], [4, '4'], [6, '6'], [8, '8']]} />
          {conv && L <= Ymax && <HLine y={L} role="asym" />}
          {conv && L <= Ymax && <PLabel x={0.15} y={L} dy={-12} anchor="l" tex={t`\text{Grenzwert }${num(L)}`} role="asym" small />}
          <Path pts={lin(0, D, 200).map((u): P2 => [u, Math.min(cutArea(side, p, u), Ymax * 1.5)])} role={R('aux')} dashed />
          {d > 0 && <Path pts={lin(0, d, 120).map((u): P2 => [u, Math.min(cutArea(side, p, u), Ymax * 1.5)])} role="f" />}
          {A <= Ymax && <Pt x={d} y={A} role="pt" r={5} />}
          {A > Ymax && <PLabel x={D + 0.2} y={1.1} anchor="r" tex={t`\text{Punkt oberhalb des Ausschnitts}`} role="pt" small />}
        </Plot>
      </div>
      <figcaption className="vdemo-readout">
        <Choice aria="Integrationsbereich" value={side} onChange={(v) => { pl.stop(); setSide(v); setP(v === 'inf' ? 2 : 0.5); setD(0.7); }}
          options={[{ v: 'inf' as Side, label: <M>{t`\int_1^{\infty}`}</M> }, { v: 'null' as Side, label: <M>{t`\int_0^{1}`}</M> }]} />
        <Slider tex="p" value={p} min={0.25} max={2.5} step={0.05} onChange={setP} show={num(p)} aria="Exponent p" />
        <Slider tex={cutTex} value={d} min={0} max={D} step={0.01} onChange={(v) => { pl.stop(); setD(v); }} show={inf ? cutVal : d < 0.005 ? '1' : t`10^{-${num(d, 1)}}`} aria={inf ? 'obere Grenze R' : 'untere Grenze Epsilon'} />
        <PlayButton on={pl.on} toggle={pl.toggle}>{inf ? <><M>R</M> wachsen lassen</> : <><M>{t`\varepsilon`}</M> gegen 0</>}</PlayButton>
        <div className="v-result"><M>{inf ? t`A(R)=\int_1^{R}x^{-p}\,\dd x=${area(A)}` : t`A(\varepsilon)=\int_{\varepsilon}^{1}x^{-p}\,\dd x=${area(A)}`}</M></div>
        <div className={`v-result ${conv ? 'pos' : 'neg'}`}>{conv
          ? <M>{inf ? t`\text{konvergiert:}\quad \tfrac{1}{p-1}=${num(L)}` : t`\text{konvergiert:}\quad \tfrac{1}{1-p}=${num(L)}`}</M>
          : <>divergiert: Die Fläche wächst über jede Schranke.</>}</div>
        <p className="vdemo-note">{inf
          ? <>Alle Kurven <M>{t`x^{-p}`}</M> gehen gegen <M p=".">0</M> Die Fläche bleibt aber nur endlich, wenn <M p=",">p&gt;1</M> die Kurve also genug schneller fällt als <M p=".">1/x</M></>
          : <>Alle Kurven <M>{t`x^{-p}`}</M> werden bei <M>0</M> unendlich hoch. Die Fläche bleibt aber nur endlich, wenn <M p=",">p&lt;1</M> die Kurve also genug langsamer wächst als <M p=".">1/x</M></>}</p>
      </figcaption>
    </figure>
  );
}
