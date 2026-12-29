/** Woche 12: Taylorpolynome. */
import { useState } from 'react';
import { M } from '../../components/Tex';
import { Band, Curve, PLabel, Plot, Pt, Seg, VLine } from '../../viz/plot/Plot';
import { TAYLOR_F, goodInterval, polyAt, taylorBound, taylorCoeffs, type TaylorId } from './math';
import { Choice, PlayButton, Slider, num, t, usePlayer, useSize } from './ui';

interface Fun { tex: string; x: [number, number]; y: [number, number]; probe: [number, number]; at: number }
const FUNS: Record<TaylorId, Fun> = {
  sin: { tex: t`\sin x`, x: [-7, 7], y: [-2.6, 2.6], probe: [-6, 6], at: 2.5 },
  cos: { tex: t`\cos x`, x: [-7, 7], y: [-2.6, 2.6], probe: [-6, 6], at: 2.5 },
  exp: { tex: t`e^x`, x: [-4.2, 3.2], y: [-1.5, 8], probe: [-4, 3], at: 2 },
  ln: { tex: t`\ln(1+x)`, x: [-1.5, 3.2], y: [-3.2, 2.4], probe: [-0.9, 3], at: 0.8 },
};
const TOL = 0.1;

/** Ein Glied a_k x^k in der Schreibweise der Reihe. */
function term(id: TaylorId, k: number): { sign: string; body: string } | null {
  const a = taylorCoeffs(id, k)[k];
  if (a === 0) return null;
  const pow = k === 0 ? '1' : k === 1 ? 'x' : `x^{${k}}`;
  const den = id === 'ln' ? String(k) : `${k}!`;
  return { sign: a < 0 ? '-' : '+', body: k < 2 ? pow : t`\dfrac{${pow}}{${den}}` };
}
function polyTex(id: TaylorId, n: number): string {
  let terms = Array.from({ length: n + 1 }, (_, k) => term(id, k)).filter((q) => q !== null);
  if (!terms.length) return '0';
  if (terms.length > 4) terms = [terms[0], terms[1], terms[2], { sign: '+', body: t`\dots` }, terms[terms.length - 1]];
  return terms.map((q, i) => (i === 0 ? (q.sign === '-' ? '-' : '') : ` ${q.sign} `) + q.body).join('');
}
/** Kleine Zahlen in Zehnerpotenzschreibweise. */
function small(x: number): string {
  if (x === 0) return '0';
  if (x >= 0.001 && x < 1000) return num(x, x < 0.1 ? 4 : 3);
  const e = Math.floor(Math.log10(x));
  return t`${num(x / 10 ** e, 1)}\cdot 10^{${e}}`;
}

export function Taylor() {
  const size = useSize();
  const [id, setId] = useState<TaylorId>('sin');
  const [raw, setRaw] = useState(3);
  const [x, setX] = useState(FUNS.sin.at);
  const pl = usePlayer(raw, setRaw, 0, 15, 1.6);
  const n = Math.round(raw);
  const F = FUNS[id], f = TAYLOR_F[id], c = taylorCoeffs(id, n);
  const P = (u: number) => polyAt(c, u);
  const [a, b] = goodInterval(id, n, F.x[0] < -1 && id === 'ln' ? -0.999 : F.x[0], F.x[1], TOL);
  const fx = f(x), px = P(x), err = Math.abs(fx - px), bound = taylorBound(id, n, x);
  const inY = (v: number) => Math.max(F.y[0], Math.min(F.y[1], v));
  return (
    <figure className="vdemo anab" ref={pl.ref}>
      <div className="vdemo-fig wide">
        <Plot x={F.x} y={F.y} {...size({ w: 560, h: 380 })} className="wide" grid={[1, 1]} tick={[id === 'sin' || id === 'cos' ? 2 : 1, id === 'exp' ? 2 : 1]} label="Funktion und ihr Taylorpolynom um 0">
          {b - a > 0.02 && <Band from={a} to={b} vertical />}
          {id === 'ln' && <><VLine x={-1} role="aux" /><VLine x={1} role="asym" /></>}
          <Curve f={f} role="f" />
          <Curve f={P} role="g" n={900} />
          {Math.abs(inY(fx) - inY(px)) > 1e-3 && <Seg a={[x, inY(fx)]} b={[x, inY(px)]} role="pt" width={2.5} />}
          {Math.abs(fx) <= F.y[1] && <Pt x={x} y={fx} role="f" r={4.5} />}
          {px <= F.y[1] && px >= F.y[0] && <Pt x={x} y={px} role="g" r={4.5} />}
          <Pt x={0} y={f(0)} role="fg" r={4.5} />
          {id === 'ln' && <PLabel x={1} y={F.y[0]} dx={6} dy={-12} anchor="l" tex="x=1" role="asym" small />}
        </Plot>
      </div>
      <figcaption className="vdemo-readout">
        <Choice aria="Funktion" value={id} onChange={(v) => { pl.stop(); setId(v); setX(FUNS[v].at); }}
          options={(Object.keys(FUNS) as TaylorId[]).map((k) => ({ v: k, label: <M>{FUNS[k].tex}</M> }))} />
        <div className="anab-key"><span><i style={{ background: 'var(--a-f)' }} /><M>f</M></span><span><i style={{ background: 'var(--a-g)' }} /><M>P_n</M></span><span><i className="box" style={{ background: 'var(--a-sec)', opacity: 0.35 }} />Fehler höchstens <M>{num(TOL, 1)}</M></span></div>
        <Slider tex="n" value={n} min={0} max={15} step={1} onChange={(v) => { pl.stop(); setRaw(v); }} show={String(n)} aria="Grad n" />
        <Slider tex="x" value={x} min={F.probe[0]} max={F.probe[1]} step={0.05} onChange={setX} show={num(x)} aria="Stelle x" />
        <PlayButton on={pl.on} toggle={pl.toggle}>Grad erhöhen</PlayButton>
        <div className="v-result" style={{ color: 'var(--a-g)' }}><M>{`P_{${n}}(x)=${polyTex(id, n)}`}</M></div>
        <div className="v-result" style={{ color: 'var(--c-point)' }}><M>{t`|f(x)-P_{${n}}(x)|=${small(err)}`}</M></div>
        <div className="v-result"><M>{t`\text{Restglied: }\;|R_{${n}}(x)|\le ${small(bound)}`}</M></div>
        <p className="vdemo-note">{id === 'ln'
          ? <>Hier hilft ein höherer Grad nur für <M p=".">{t`-1<x\le 1`}</M> Rechts von <M>1</M> wird die Näherung mit wachsendem <M>n</M> schlechter: Der Konvergenzradius ist <M p=",">1</M> so weit wie die Singularität bei <M p=".">x=-1</M></>
          : <>Jedes weitere Glied bringt eine Ableitung mehr bei <M>0</M> in Übereinstimmung. Der Bereich, in dem <M>P_n</M> brauchbar ist, wird breiter.</>}</p>
      </figcaption>
    </figure>
  );
}
