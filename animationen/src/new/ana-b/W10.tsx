/** Woche 10: partielle Integration als Fläche, Substitution als Streckung der Breiten. */
import { M } from '../../components/Tex';
import { StepPlayer, type AnimStep } from '../../viz/anim/StepPlayer';
import { PLabel, Path, Plot, Pt, Seg } from '../../viz/plot/Plot';
import { Area, Marks, rect } from './marks';
import { PI_A, PI_B, SUB_VALUE, lin, partial, seg, smooth, subHeight, subIntegrand, subPos, subStrips, type P2 } from './math';
import { dims, num, t, useSize } from './ui';

/* ================================================================ partielle Integration: u = e^x, v = x */
const UA = Math.exp(PI_A), UB = Math.exp(PI_B);
const PX: [number, number] = [-0.22, 1.85], PY: [number, number] = [-0.45, 4.6];

const PART_STEPS: AnimStep[] = [
  { ms: 2400, holdMs: 2600, caption: <>Zwei Funktionen, hier <M>{t`v=x`}</M> und <M p=".">{t`u=e^x`}</M> Läuft <M>x</M> von <M>a</M> nach <M p=",">b</M> wandert der Punkt <M>{t`(v(x),\,u(x))`}</M> auf einer Kurve.</> },
  { ms: 2200, holdMs: 2800, caption: <>Das grosse Rechteck <M>u(b)\,v(b)</M> ohne das kleine <M>u(a)\,v(a)</M>: Diese Winkelfläche ist <M p=".">{t`[u\,v]_a^b`}</M></> },
  { ms: 2400, holdMs: 2800, caption: <>Unter der Kurve liegen senkrechte Streifen: Höhe <M p=",">u</M> Breite <M p=".">{t`\dd v=v'\,\dd x`}</M> Zusammen <M p=".">{t`\int_a^b u\,v'\,\dd x`}</M></> },
  { ms: 2400, holdMs: 2800, caption: <>Links der Kurve liegen waagrechte Streifen: Länge <M p=",">v</M> Dicke <M p=".">{t`\dd u=u'\,\dd x`}</M> Zusammen <M p=".">{t`\int_a^b u'\,v\,\dd x`}</M></> },
  { ms: 1800, holdMs: 2000, caption: <>Die beiden Teile füllen die Winkelfläche genau aus. Wer den einen kennt, hat den andern: Das ist die partielle Integration.</> },
];

const PART_EQ = [
  t`u(x)=e^{x},\quad v(x)=x,\quad x\in[0{,}4;\;1{,}4]`,
  t`[u\,v]_a^b=u(b)\,v(b)-u(a)\,v(a)`,
  t`\int_a^b u\,v'\,\dd x`,
  t`\int_a^b u'\,v\,\dd x`,
  t`\int_a^b u'\,v\,\dd x=[u\,v]_a^b-\int_a^b u\,v'\,\dd x`,
];

export function PartialSteps() {
  return (
    <StepPlayer steps={PART_STEPS} label="Partielle Integration als Zerlegung einer Fläche">
      {(step, tt) => <PartialFrame step={step} tt={tt} />}
    </StepPlayer>
  );
}

function PartialFrame({ step, tt }: { step: number; tt: number }) {
  const size = useSize();
  const N = 12;
  const xEnd = step === 0 ? PI_A + (PI_B - PI_A) * smooth(seg(tt, 0.05, 0.95)) : PI_B;
  const curve: P2[] = lin(PI_A, PI_B, 80).map((x) => [x, Math.exp(x)]);
  const corner = step === 1 ? smooth(seg(tt, 0, 0.7)) : 1;
  const vStrips = step < 2 ? 0 : step === 2 ? smooth(seg(tt, 0, 0.9)) * N : N;
  const hStrips = step < 3 ? 0 : step === 3 ? smooth(seg(tt, 0, 0.9)) * N : N;
  const { uv, udv, vdu } = partial();
  return (
    <div className="anab-step">
      <Plot x={PX} y={PY} {...size({ w: 460, h: 400 })} grid={[0, 0]} tick={[0, 0]} axes={['v', 'u']} label="Kurve in der v-u-Ebene">
        <Marks x={[[PI_A, 'v(a)'], [PI_B, 'v(b)']]} y={[[UA, 'u(a)'], [UB, 'u(b)']]} />
        {step >= 1 && <>
          {/* grosses Rechteck, kleines Rechteck */}
          {step === 1 && <Area pts={rect(0, PI_B * corner, 0, UB * corner)} role="aux" cls="anab-soft" />}
          {step === 1 && tt > 0.7 && <Area pts={rect(0, PI_A, 0, UA)} role="aux" cls="anab-strong" />}
          {step <= 1 && <g style={{ opacity: seg(tt, 0.72, 1) }}>
            <Path closed role="fg" pts={[[0, UA], [PI_A, UA], [PI_A, 0], [PI_B, 0], [PI_B, UB], [0, UB]]} />
          </g>}
          {step > 1 && <>
            <Seg a={[0, UB]} b={[PI_B, UB]} role="fg" /><Seg a={[PI_B, 0]} b={[PI_B, UB]} role="fg" />
            <Seg a={[PI_A, 0]} b={[PI_B, 0]} role="fg" /><Seg a={[0, UA]} b={[0, UB]} role="fg" />
          </>}
          <Path pts={rect(0, PI_A, 0, UA)} closed role="aux" dashed />
          <Path pts={rect(0, PI_B, 0, UB)} closed role="aux" dashed />
        </>}
        {/* senkrechte Streifen unter der Kurve */}
        {Array.from({ length: Math.ceil(vStrips) }, (_, i) => {
          const a = PI_A + ((PI_B - PI_A) * i) / N, b = PI_A + ((PI_B - PI_A) * (i + 1)) / N;
          const solid = step >= 4 || (step === 3) || tt > 0.93;
          return <Area key={`v${i}`} pts={[[a, 0], [b, 0], [b, Math.exp(b)], [(a + b) / 2, Math.exp((a + b) / 2)], [a, Math.exp(a)]]} role="f" cls={solid ? 'anab-mid anab-bare' : 'anab-mid'} o={i < Math.floor(vStrips) ? 1 : vStrips - i} />;
        })}
        {/* waagrechte Streifen links der Kurve */}
        {Array.from({ length: Math.ceil(hStrips) }, (_, i) => {
          const a = UA + ((UB - UA) * i) / N, b = UA + ((UB - UA) * (i + 1)) / N;
          const solid = step >= 4 || tt > 0.93;
          return <Area key={`h${i}`} pts={[[0, a], [Math.log(a), a], [Math.log((a + b) / 2), (a + b) / 2], [Math.log(b), b], [0, b]]} role="g" cls={solid ? 'anab-mid anab-bare' : 'anab-mid'} o={i < Math.floor(hStrips) ? 1 : hStrips - i} />;
        })}
        <Path pts={curve.filter(([x]) => x <= xEnd + 1e-9)} role="fg" />
        <Pt x={xEnd} y={Math.exp(xEnd)} role="pt" r={5} />
        <Pt x={PI_A} y={UA} role="fg" r={3.5} />
        {step === 0 && <>
          <Seg a={[xEnd, 0]} b={[xEnd, Math.exp(xEnd)]} role="aux" dashed /><Seg a={[0, Math.exp(xEnd)]} b={[xEnd, Math.exp(xEnd)]} role="aux" dashed />
          <PLabel x={xEnd} y={Math.exp(xEnd)} dx={9} anchor="l" tex={t`(v(x),\,u(x))`} role="pt" small />
        </>}
        {step === 1 && tt > 0.75 && <PLabel x={0.62} y={3.1} tex={t`[u\,v]_a^b`} />}
        {step === 2 && tt > 0.6 && <PLabel x={1.02} y={1.15} tex={t`\int u\,v'\,\dd x`} role="f" />}
        {step >= 3 && <PLabel x={1.02} y={1.15} tex={step === 4 ? num(udv) : t`\int u\,v'\,\dd x`} role="f" />}
        {step >= 3 && (step === 4 || tt > 0.6) && <PLabel x={0.44} y={2.85} tex={step === 4 ? num(vdu) : t`\int u'v\,\dd x`} role="g" />}
      </Plot>
      <div className="anab-eq"><M>{PART_EQ[step]}</M></div>
      <div className="anab-eq">{step === 4 ? <M>{t`\underbrace{${num(vdu)}}_{\text{rosa}}=\underbrace{${num(uv)}}_{[u\,v]_a^b}-\underbrace{${num(udv)}}_{\text{blau}}`}</M> : null}</div>
    </div>
  );
}

/* ================================================================ Substitution u = x² */
const SX: [number, number] = [-0.3, 4.45], SY: [number, number] = [-0.35, 2.85];
const N = 10, HI = 6;

const SUB_STEPS: AnimStep[] = [
  { ms: 2000, holdMs: 2800, caption: <>Gesucht ist <M p=".">{t`\int_0^2 4x\,e^{-x^2/2}\,\dd x`}</M> Die Fläche ist in zehn Streifen gleicher Breite <M>{t`\Delta x=0{,}2`}</M> zerlegt.</> },
  { ms: 2200, holdMs: 3600, caption: <>Neue Variable <M p=".">{t`u=x^2`}</M> Ein Streifen um <M>{t`x_m=1{,}3`}</M> hat auf der <M>u</M>-Achse die Breite <M p=",">{t`\Delta u=2x_m\,\Delta x=2{,}6\cdot\Delta x`}</M> also ist er breiter. Rechts daneben steht er in dieser Breite: gleiche Fläche, darum niedriger.</> },
  { ms: 4200, holdMs: 2400, caption: <>Jetzt wird jede Breite mit <M>{t`g'(x)=2x`}</M> gestreckt und jede Höhe durch denselben Faktor geteilt. Jeder Streifen behält seine Fläche. Links wird gestaucht, rechts gezogen.</> },
  { ms: 1600, holdMs: 2000, caption: <>Übrig bleibt die einfache Funktion <M>{t`f(u)=2e^{-u/2}`}</M> auf den neuen Grenzen <M>{t`g(0)=0`}</M> bis <M p=".">{t`g(2)=4`}</M></> },
];

const SUB_EQ = [
  t`\int_0^2 \underbrace{2e^{-x^2/2}}_{f(g(x))}\cdot\underbrace{2x}_{g'(x)}\,\dd x`,
  t`u=g(x)=x^2,\qquad \dd u=2x\,\dd x`,
  t`\text{Fläche}=\underbrace{f(u)\,g'(x)}_{\text{Höhe}}\cdot\,\Delta x=\underbrace{f(u)}_{\text{Höhe}}\cdot\,\underbrace{g'(x)\,\Delta x}_{\Delta u}`,
  t`\int_0^2 f(g(x))\,g'(x)\,\dd x=\int_0^4 2e^{-u/2}\,\dd u\approx ${num(SUB_VALUE)}`,
];

export function SubstitutionSteps() {
  return (
    <StepPlayer steps={SUB_STEPS} label="Substitution: Streifen werden in der Breite gestreckt, ihre Fläche bleibt gleich">
      {(step, tt) => <SubFrame step={step} tt={tt} />}
    </StepPlayer>
  );
}

function SubFrame({ step, tt }: { step: number; tt: number }) {
  const size = useSize();
  const s = step < 2 ? 0 : step === 2 ? smooth(seg(tt, 0.08, 0.92)) : 1;
  const grow = step === 0 ? smooth(seg(tt, 0, 0.9)) : 1;
  const list = subStrips(N, s);
  const curve: P2[] = lin(0, 2, 300).map((x) => [subPos(x, s), subHeight(x, s)]);
  const q = list[HI];
  const d = size(dims(SX, SY, 100));
  const copy = step === 1 ? smooth(seg(tt, 0.1, 0.8)) : 0;
  const cx = 1.2 + 1.5 * copy, cw = 0.2 + (subPos(1.4, 1) - subPos(1.2, 1) - 0.2) * copy;
  return (
    <div className="anab-step">
      <Plot x={SX} y={SY} {...d} grid={[0, 0]} tick={[1, 1]} axes={[s < 0.5 ? 'x' : 'u', '']} label="Streifen der Substitution">
        {list.map((r, i) => {
          const o = Math.max(0, Math.min(1, grow * N - i));
          return o > 0 && <g key={i} className={step === 1 && i !== HI ? 'anab-faint' : undefined}><Area pts={rect(r.X0, r.X1, 0, r.h)} role={i === HI && step > 0 ? 'pt' : i % 2 ? 'sec' : 'f'} cls={i === HI && step > 0 ? 'anab-strong' : 'anab-mid'} o={o} /></g>;
        })}
        {step >= 2 && <Path pts={lin(0, 2, 100).map((x): P2 => [x, subIntegrand(x)])} role="aux" dashed />}
        <Path pts={curve} role="fg" />
        {step === 1 && <g style={{ opacity: seg(tt, 0.05, 0.15) }}>
          {/* Kopie des markierten Streifens im freien Feld: breiter, niedriger, gleiche Fläche */}
          <Area pts={rect(cx, cx + cw, 0, q.area / cw)} role="pt" cls="anab-strong" />
          <Path closed role="pt" pts={rect(cx, cx + cw, 0, q.area / cw)} />
          <PLabel x={1.4} y={q.h} dx={7} dy={-4} anchor="l" tex={t`\Delta x=0{,}2`} role="pt" small />
          {tt > 0.8 && <>
            <PLabel x={cx + cw / 2} y={q.area / cw} dy={-30} tex={t`\Delta u=0{,}52`} role="pt" small />
            <PLabel x={cx + cw / 2} y={q.area / cw} dy={-12} tex={t`\text{gleiche Fläche}`} role="pt" small />
          </>}
        </g>}
        {step === 0 && <PLabel x={1} y={subIntegrand(1)} dy={-15} tex={t`4x\,e^{-x^2/2}`} />}
        {step >= 2 && s > 0.98 && <>
          <PLabel x={2.6} y={1.05} anchor="l" tex={t`f(u)=2e^{-u/2}`} />
          <PLabel x={1.25} y={subIntegrand(1.25)} dx={6} dy={-8} anchor="l" tex={t`\text{vorher}`} role="muted" small />
        </>}
        <Pt x={subPos(2, s)} y={0} role="fg" r={3.5} />
      </Plot>
      <div className="anab-eq"><M>{SUB_EQ[step]}</M></div>
    </div>
  );
}
