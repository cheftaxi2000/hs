import { useMemo, useState } from 'react';
import { M } from '../../components/Tex';
import { StepPlayer } from '../../viz/anim/StepPlayer';
import { SceneView } from '../../viz/force/K7Svg';
import { Rich } from '../../Rich';
import { H, W, reduceScene, shiftScene, threeForces, threeScene } from './neu';
import '../../viz/force/force.css';
import '../../viz/force/K7.css';
import '../../viz/statik/statik.css';

const t = String.raw;
const steps = (list: [number, string][]) => list.map(([ms, s]) => ({ ms, holdMs: 3200, caption: <Rich text={s} /> }));
const nr = (x: number, d = 1) => x.toFixed(d).replace('.', '{,}');

export function Parallelverschiebung() {
  return (
    <StepPlayer label="Eine Kraft parallel verschieben" steps={steps([
      [600, 'Die Kraft $\\v F$ greift in $A$ an. Sie soll nach $B$, ohne dass sich ihre Wirkung auf den starren Körper ändert.'],
      [1200, 'In $B$ fügt man die Nullgruppe $\\v F$, $-\\v F$ hinzu. Ihre Resultierende und ihr Moment sind null.'],
      [1200, '$\\v F$ in $A$ und $-\\v F$ in $B$ (blau) haben verschiedene Wirkungslinien im Abstand $d$: Sie bilden ein Kräftepaar.'],
      [1400, 'Übrig bleiben $\\v F$ in $B$ und das Moment des Paars, hier im Uhrzeigersinn. Verschieben kostet ein Versetzungsmoment.'],
    ])}>
      {(s, tt) => <SceneView scene={shiftScene(s, tt)} W={W} H={290} label="Kraft in A, Nullgruppe in B, Kräftepaar und Ergebnis" />}
    </StepPlayer>
  );
}

export function Reduktion() {
  return (
    <StepPlayer label="Eine ebene Kräftegruppe auf eine Einzelkraft reduzieren" steps={steps([
      [600, 'An einer quadratischen Platte greifen drei Kräfte an. Gesucht ist die einfachste gleichwertige Kräftegruppe.'],
      [1200, 'Schritt 1: Die Kräfte aneinanderhängen. Die Resultierende ist $\\v R=(-F,\\,-F)$.'],
      [1200, 'Schritt 2: Moment um $O$. $\\{P\\}$ und $\\{Q\\}$ drehen je mit $aF$ gegen den Uhrzeigersinn, die Wirkungslinie in $S$ geht durch $O$.'],
      [1200, 'Zusammen ist die Gruppe gleichwertig zur Dyname in $O$: die Kraft $\\v R$ und das Moment $M_O$.'],
      [1500, 'Schritt 3: $\\v R$ so weit zur Seite schieben, bis sie allein das Moment $2aF$ um $O$ liefert. Der Abstand ist $|M_O|/|\\v R|=\\sqrt2\\,a$.'],
    ])}>
      {(s, tt) => <SceneView scene={reduceScene(s, tt)} W={W} H={H} label="Platte mit drei Kräften und ihre Reduktion auf eine Einzelkraft" />}
    </StepPlayer>
  );
}

function Slider({ label, min, max, step, value, onChange, show }: { label: string; min: number; max: number; step: number; value: number; onChange: (v: number) => void; show: string }) {
  return <label className="slider"><span><M>{label}</M></span><input type="range" min={min} max={max} step={step} value={value} onChange={(e) => onChange(Number(e.target.value))} /><span className="val"><M>{show}</M></span></label>;
}

export function DreiKraefte() {
  const [c, setC] = useState(2.4);
  const [deg, setDeg] = useState(40);
  const beta = (deg * Math.PI) / 180;
  const scene = useMemo(() => threeScene(c, beta), [c, beta]);
  const n = threeForces(c, beta);
  return (
    <figure className="vdemo">
      <SceneView scene={scene} W={W} H={H} label="Balken mit Gewicht, Seil und Lager: drei Kräfte im Gleichgewicht" />
      <figcaption className="vdemo-readout">
        <Slider label="c" min={1.2} max={3.2} step={0.1} value={c} onChange={setC} show={t`${nr(c)}\,\mathrm m`} />
        <Slider label={t`\beta`} min={25} max={55} step={1} value={deg} onChange={setDeg} show={t`${deg}^\circ`} />
        <div className="v-result"><M>{t`G = 100\,\mathrm N,\quad S = ${nr(n.S)}\,\mathrm N,\quad F_A = ${nr(n.A)}\,\mathrm N`}</M></div>
        <p className="vdemo-note"><Rich text={'Balkenlänge $4\\,\\mathrm m$, Balkengewicht vernachlässigt. $c$ ist der Abstand der Last vom Lager $A$, $\\beta$ der Winkel des Seils. Die Wirkungslinien schneiden sich immer in $Q$, und die drei Pfeile schliessen immer ein Dreieck.'} /></p>
      </figcaption>
    </figure>
  );
}
