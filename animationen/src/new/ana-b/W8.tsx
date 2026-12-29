/** Woche 8/9: Parameterkurven am Beispiel Rad und Ellipse. */
import { useState } from 'react';
import { M } from '../../components/Tex';
import { StepPlayer, type AnimStep } from '../../viz/anim/StepPlayer';
import { PArrow, PLabel, Path, Plot, Pt, Seg } from '../../viz/plot/Plot';
import { Marks, Wheel } from './marks';
import { cycCenter, cycPoint, cycSpin, cycVel, lin, seg, smooth, type P2 } from './math';
import { Choice, PlayButton, R, Slider, dims, num, t, usePlayer, useSize } from './ui';

const TAU = 2 * Math.PI;
const curve = (b: number, from: number, to: number): P2[] => lin(from, to, Math.max(2, Math.ceil(Math.abs(to - from) * 40))).map((s) => cycPoint(s, b));
const add = (a: P2, b: P2): P2 => [a[0] + b[0], a[1] + b[1]];

/* ================================================================ Zykloide: woher die Formel kommt */
const X1: [number, number] = [-2, 8.4], Y1: [number, number] = [-0.75, 3];
const T1 = 1.15;
const B_LIST = [{ b: 0.5, role: 'sec' as const }, { b: 1, role: 'pt' as const }, { b: 1.5, role: 'asym' as const }];

const CYC_STEPS: AnimStep[] = [
  { ms: 2600, holdMs: 2600, caption: <>Das Rad mit Radius <M>a</M> rollt, ohne zu rutschen. Der abgerollte Bogen <M>a\,t</M> liegt jetzt auf dem Boden, beide sind gleich lang. Also steht der Mittelpunkt bei <M p=".">{t`M=(a t,\;a)`}</M></> },
  { ms: 2400, holdMs: 3000, caption: <>Der Radius nach <M>P</M> hat sich um den Winkel <M>t</M> aus der tiefsten Lage gedreht. Von <M>M</M> aus liegt <M>P</M> um <M>{t`a\sin t`}</M> weiter links und um <M>{t`a\cos t`}</M> tiefer.</> },
  { ms: 3600, holdMs: 2600, caption: <>Mittelpunkt plus Versatz ergibt <M p=".">P</M> Beim Weiterrollen zeichnet <M>P</M> die <b>Zykloide</b>. Berührt <M>P</M> den Boden, entsteht eine Spitze.</> },
  { ms: 4600, holdMs: 2000, caption: <>Sitzt der Punkt im Abstand <M>b</M> vom Mittelpunkt, steht <M>b</M> vor Sinus und Kosinus: <M>{t`b<a`}</M> gibt eine Wellenlinie, <M>{t`b>a`}</M> Schleifen.</> },
];

const CYC_EQ = [
  t`M(t)=\begin{pmatrix}a\,t\\ a\end{pmatrix}`,
  t`\overrightarrow{MP}=\begin{pmatrix}-a\sin t\\ -a\cos t\end{pmatrix}`,
  t`\v r(t)=\begin{pmatrix}a\,t-a\sin t\\ a-a\cos t\end{pmatrix}`,
  t`\v r(t)=\begin{pmatrix}a\,t-b\sin t\\ a-b\cos t\end{pmatrix}`,
];

export function CycloidSteps() {
  return (
    <StepPlayer steps={CYC_STEPS} label="Ein Rad rollt, ein Punkt am Rand zeichnet eine Zykloide">
      {(step, tt) => <CycloidFrame step={step} tt={tt} />}
    </StepPlayer>
  );
}

function CycloidFrame({ step, tt }: { step: number; tt: number }) {
  const size = useSize();
  const s = step === 0 ? T1 * smooth(seg(tt, 0, 0.8)) : step === 1 ? T1 : step === 2 ? T1 + (TAU - T1) * smooth(tt) : -0.9 + (TAU + 1.8) * smooth(tt);
  const c = cycCenter(s), P = cycPoint(s);
  const d = size(dims(X1, Y1, 60));
  return (
    <div className="anab-step">
      <Plot x={X1} y={Y1} {...d} grid={[0, 0]} tick={[0, 0]} label="Zykloide">
        <Marks x={step === 0 || step === 1 ? [] : [[Math.PI, t`\pi a`], [TAU, t`2\pi a`]]} y={[[1, 'a'], [2, '2a']]} />
        {step < 3 && <>
          {step === 0 && <Wheel c={[0, 1]} r={1} turn={0} o={0.35} />}
          <Wheel c={c} r={1} turn={s} />
          {/* abgerollte Strecke und gleich langer Bogen */}
          {step === 0 && s > 0.02 && <>
            <Path pts={[[0, 0], [s, 0]]} role={R('rolled')} />
            <Path pts={lin(0, s, 30).map((u): P2 => [c[0] - Math.sin(u), c[1] - Math.cos(u)])} role={R('rolled')} />
            <PLabel x={s / 2} y={0} dy={17} tex={t`a\,t`} role="sec" />
            <PLabel x={c[0] - 0.66 * Math.sin(s * 0.55)} y={c[1] - 0.66 * Math.cos(s * 0.55)} tex={t`a\,t`} role="sec" />
          </>}
          {step === 1 && <>
            <Seg a={c} b={[c[0], c[1] - Math.cos(T1) * seg(tt, 0.05, 0.4)]} role="fg" dashed />
            {tt > 0.4 && <Seg a={[c[0], P[1]]} b={[c[0] - Math.sin(T1) * seg(tt, 0.4, 0.75), P[1]]} role="fg" dashed />}
            <Path pts={lin(0, T1, 20).map((u): P2 => [c[0] - 0.22 * Math.sin(u), c[1] - 0.22 * Math.cos(u)])} role="asym" />
            <PLabel x={c[0] - 0.34 * Math.sin(T1 / 2)} y={c[1] - 0.34 * Math.cos(T1 / 2)} tex="t" role="asym" small />
            {tt > 0.3 && <PLabel x={c[0]} y={(c[1] + P[1]) / 2} dx={6} anchor="l" tex={t`a\cos t`} small />}
            {tt > 0.7 && <PLabel x={(c[0] + P[0]) / 2} y={P[1]} dy={13} tex={t`a\sin t`} small />}
          </>}
          {step === 2 && <Path pts={curve(1, 0, s)} role="pt" />}
          <Seg a={c} b={P} role="fg" />
          <Pt x={c[0]} y={c[1]} role="fg" r={3.5} />
          <Pt x={P[0]} y={P[1]} role="pt" r={5.5} />
          <PLabel x={c[0]} y={c[1]} dy={-13} tex="M" />
          <PLabel x={P[0]} y={P[1]} dx={-9} dy={step === 2 ? -12 : 0} anchor="r" tex="P" role="pt" />
          {step === 2 && tt > 0.98 && <PLabel x={TAU} y={0} dx={12} dy={-22} anchor="l" tex={t`\text{Spitze}`} role="pt" small />}
        </>}
        {step === 3 && <>
          <Wheel c={c} r={1} turn={s} />
          {B_LIST.map(({ b, role }) => <Path key={b} pts={curve(b, -0.9, s)} role={role} />)}
          <Seg a={c} b={cycPoint(s, 1.5)} role="fg" />
          {B_LIST.map(({ b, role }) => <Pt key={b} x={cycPoint(s, b)[0]} y={cycPoint(s, b)[1]} role={role} r={4.5} />)}
          {s > 4.2 && <>
            <PLabel x={Math.PI} y={1.5} dy={11} tex={t`b=0{,}5\,a`} role="sec" small />
            <PLabel x={Math.PI} y={2} dy={11} tex={t`b=a`} role="pt" small />
            <PLabel x={Math.PI} y={2.5} dy={-12} tex={t`b=1{,}5\,a`} role="asym" small />
          </>}
        </>}
      </Plot>
      <div className="anab-eq"><M>{CYC_EQ[step]}</M></div>
    </div>
  );
}

/* ================================================================ Geschwindigkeitsvektor = Mittelpunkt + Drehung */
const X2: [number, number] = [-1.6, 8.2], Y2: [number, number] = [-0.75, 3.3];

export function CycloidVelocity() {
  const size = useSize();
  const [s, setS] = useState(2.1);
  const [b, setB] = useState(1);
  const pl = usePlayer(s, setS, 0, TAU, 1.1);
  const c = cycCenter(s), P = cycPoint(s, b), spin = cycSpin(s, b), v = cycVel(s, b), speed = Math.hypot(...v);
  const Qm = add(P, [1, 0]), Qv = add(P, v);
  const d = size(dims(X2, Y2, 60));
  // Normale zum Geschwindigkeitspfeil, um Beschriftungen daneben zu setzen
  const off = (w: P2, side: number) => { const l = Math.hypot(...w) || 1; return { dx: (-side * w[1] * 15) / l, dy: (-side * w[0] * 15) / l }; };
  const slope = Math.abs(v[0]) < 0.005 ? null : v[1] / v[0];
  const cusp = speed < 0.03;
  return (
    <figure className="vdemo anab" ref={pl.ref}>
      <div className="vdemo-fig wide">
        <Plot x={X2} y={Y2} {...d} className="wide" grid={[0, 0]} tick={[0, 0]} label="Geschwindigkeitsvektor an der Zykloide">
          <Marks x={[[Math.PI, t`\pi`], [TAU, t`2\pi`]]} y={[[1, '1'], [2, '2']]} />
          <Wheel c={c} r={1} turn={s} />
          <g className="anab-faint"><Path pts={curve(b, 0, TAU)} role="aux" dashed /></g>
          <Path pts={curve(b, 0, s)} role="pt" />
          {!cusp && <g className="anab-faint"><Seg a={[P[0] - (1.7 * v[0]) / speed, P[1] - (1.7 * v[1]) / speed]} b={[P[0] + (1.7 * v[0]) / speed, P[1] + (1.7 * v[1]) / speed]} role="fg" dashed /></g>}
          <Seg a={c} b={P} role="aux" />
          {/* Summe breit darunter, die beiden Anteile Spitze an Fuss darüber */}
          <g className="anab-faint"><PArrow a={P} b={Qv} role={R('pt anab-vec-sum')} head={14} /></g>
          <PArrow a={P} b={Qm} role={R('anab-blue anab-vec')} head={9} />
          <PArrow a={Qm} b={Qv} role={R('anab-violet anab-vec')} head={9} />
          <Pt x={c[0]} y={c[1]} role="fg" r={3} />
          <Pt x={P[0]} y={P[1]} role="pt" r={5} />
          <PLabel x={(P[0] + Qm[0]) / 2} y={P[1]} dy={14} tex={t`\v v_M`} role={R('anab-blue')} />
          {Math.hypot(...spin) > 0.2 && <PLabel x={Math.abs(v[1]) < 0.12 && spin[0] < 0 ? Qm[0] : (Qm[0] + Qv[0]) / 2} y={(Qm[1] + Qv[1]) / 2} {...(Math.abs(v[1]) < 0.12 ? { dx: 0, dy: -16 } : off(spin, v[1] > 0 ? -1 : 1))} tex={t`\v v_D`} role={R('anab-violet')} />}
          {!cusp && <PLabel x={Qv[0]} y={Qv[1]} dx={v[0] >= 0 ? 8 : -8} dy={v[1] > 0.05 ? -12 : v[1] < -0.05 ? 13 : -14} anchor={v[0] >= 0 ? 'l' : 'r'} tex={t`\v{\dot r}`} role="pt" />}
          <PLabel x={P[0]} y={P[1]} dx={-9} dy={v[1] >= 0 ? 12 : -12} anchor="r" tex="P" role="pt" />
        </Plot>
      </div>
      <figcaption className="vdemo-readout">
        <Slider tex="t" value={s} min={0} max={TAU} step={0.005} onChange={(x) => { pl.stop(); setS(x); }} show={num(s)} aria="Parameter t" />
        <Choice aria="Abstand b des Punktes" value={b} onChange={setB} options={[0.5, 1, 1.5].map((x) => ({ v: x, label: <M>{`b=${num(x, x === 1 ? 0 : 1)}`}</M> }))} />
        <PlayButton on={pl.on} toggle={pl.toggle}>Rollen</PlayButton>
        <div className="v-result"><M>{t`\v{\dot r}=\v v_M+\v v_D=\begin{pmatrix}1\\0\end{pmatrix}+\begin{pmatrix}${num(spin[0])}\\${num(spin[1])}\end{pmatrix}=\begin{pmatrix}${num(v[0])}\\${num(v[1])}\end{pmatrix}`}</M></div>
        <div className="v-result"><M>{t`|\v{\dot r}|=${num(speed)}`}</M></div>
        <div className={`v-result${cusp ? ' neg' : ''}`}>{cusp
          ? <>Spitze: <M p=",">{t`\v{\dot r}=\v 0`}</M> der Punkt steht einen Augenblick still.</>
          : slope === null ? <>Tangente senkrecht (<M p=").">{t`\dot x=0`}</M></>
            : <M>{t`\text{Steigung }\ \dfrac{\dot y}{\dot x}=${num(slope)}`}</M>}</div>
        <p className="vdemo-note">Radradius <M>a=1</M>, <M>b</M> ist der Abstand von <M>P</M> zum Mittelpunkt, der Parameter <M>t</M> ist der Drehwinkel. Blau: Der Mittelpunkt wandert nach rechts. Violett: <M>P</M> dreht sich um den Mittelpunkt. Die Summe (rot) liegt immer tangential an der Bahn.</p>
      </figcaption>
    </figure>
  );
}
