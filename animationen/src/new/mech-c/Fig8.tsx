/** Figuren zu Kapitel 8: virtuelle Bewegungen am Klotz (PdvL), Hauptsatz an zwei gelenkigen Stäben. */
import { useRef, useState } from 'react';
import { M } from '../../components/Tex';
import { fmtNum } from '../../i18n';
import { StepPlayer, type AnimStep } from '../../viz/anim/StepPlayer';
import { SceneView } from '../../viz/force/K7Svg';
import { incline, inclinePowers, type Motion } from './calc';
import { BLOCK, IH, IW, RH, RW, inclineScene, rodScene } from './scenes8';
import { Chips, PowerBars, Slider, tex as t, useWobble } from './ui';

const n = (x: number, d = 2) => fmtNum(x, d, 'de', true);
const sg = (x: number) => (x > 0.0005 ? '+' : x < -0.0005 ? '-' : '') + n(Math.abs(x));

export function InclineFig() {
  const [alpha, setAlpha] = useState(30);
  const [motion, setMotion] = useState<Motion>('parallel');
  const ref = useRef<HTMLElement>(null);
  const d = useWobble(ref);
  const al = (alpha * Math.PI) / 180;
  const s = incline(al, BLOCK.a, BLOCK.b);
  // Leistungen in Einheiten G·ṽ; bei der Drehung in Einheiten G·(a/2)·ω̃
  const p = inclinePowers(motion, al, 2, (2 * BLOCK.b) / BLOCK.a);
  const scene = inclineScene(alpha, motion, d);
  const unit = motion === 'rotation' ? t`\,G\,\tfrac a2\,\tilde{\omega}` : t`\,G\,\tilde v`;
  const eq: Record<Motion, [string, string]> = {
    parallel: [t`(F\cos\alpha-G\sin\alpha)\,\tilde v=0`, t`F=G\tan\alpha=${n(s.F)}\,G`],
    normal: [t`(N-G\cos\alpha-F\sin\alpha)\,\tilde v=0`, t`N=\dfrac{G}{\cos\alpha}=${n(s.N)}\,G`],
    rotation: [t`\left(\tfrac a2 F\sin\alpha+x\,N\right)\tilde{\omega}=0`, t`x=-\tfrac a2\sin^2\alpha=${n(-(Math.sin(al) ** 2))}\,\tfrac a2`],
  };
  return (
    <figure className="vdemo mc-fig" ref={ref}>
      <SceneView scene={scene} W={IW} H={IH} label="Klotz auf reibungsfreier schiefer Ebene mit Haltekraft; eine gedachte Verschiebung oder Drehung ist angedeutet" />
      <figcaption className="vdemo-readout mc-read">
        <Chips label="Virtuelle Bewegung" value={motion} onPick={setMotion} items={[{ id: 'parallel', label: 'längs der Ebene' }, { id: 'normal', label: 'senkrecht zur Ebene' }, { id: 'rotation', label: <>Drehung um <M>S</M></> }]} />
        <Slider label={<M>\alpha</M>} min={15} max={50} step={1} value={alpha} onChange={setAlpha} show={<M>{t`${alpha}^\circ`}</M>} />
        <PowerBars max={1.3} rows={[
          { key: 'G', tex: t`\tilde{\mathcal P}_G`, v: p.G, show: sg(p.G) },
          { key: 'F', tex: t`\tilde{\mathcal P}_F`, v: p.F, show: sg(p.F) },
          { key: 'N', tex: t`\tilde{\mathcal P}_N`, v: p.N, show: sg(p.N) },
          { key: 's', tex: t`\tilde{\mathcal P}`, v: p.sum, show: n(p.sum), total: true },
        ]} />
        <div className="vdemo-note">Balken in Einheiten von <M p=".">{unit.replace(/^\\,/, '')}</M></div>
        <div className="v-result mc-eq"><M>{eq[motion][0]}</M></div>
        <div className="v-result mc-eq"><M>{eq[motion][1]}</M></div>
        <div className="vdemo-note">{motion === 'parallel' ? <>Zulässig: Die Auflage bleibt bestehen, <M>{t`\v N`}</M> steht senkrecht auf <M p=".">{t`\tilde{\v v}`}</M></>
          : motion === 'normal' ? <>Nicht zulässig (der Klotz hebt ab), als gedachte Bewegung aber erlaubt: So kommt <M>{t`\v N`}</M> in die Gleichung.</>
            : <>Die Drehung liefert, wo <M>{t`\v N`}</M> angreift: Die drei Wirkungslinien schneiden sich in einem Punkt.</>}</div>
      </figcaption>
    </figure>
  );
}

const ROD_CAPTIONS: AnimStep[] = [
  { ms: 800, holdMs: 3000, caption: <>Zwei Stäbe, in <M>B</M> gelenkig verbunden, liegen reibungsfrei auf dem Tisch. An den Enden ziehen <M>{t`\v F`}</M> und <M>{t`-\v F`}</M> auf derselben Wirkungslinie. Für das Ganze sind die Gleichgewichtsbedingungen erfüllt.</> },
  { ms: 3200, holdMs: 3500, caption: <>Jetzt jeder Stab einzeln. Aus <M>{t`\sum\v F=\v 0`}</M> folgt die Gelenkkraft. Sie bildet mit der äusseren Kraft aber ein Kräftepaar mit dem Hebelarm <M p=".">h</M> Die Momentenbedingung ist verletzt.</> },
  { ms: 2600, holdMs: 2500, caption: <>Die Anordnung bleibt deshalb nicht in Ruhe: Die Stäbe drehen sich gegensinnig, der Winkel bei <M>B</M> öffnet sich (gestrichelt die Anfangslage). Der gemeinsame Schwerpunkt bleibt liegen, weil sich die äusseren Kräfte aufheben.</> },
  { ms: 2200, holdMs: 3000, caption: <>Erst gestreckt ist <M>{t`h=0`}</M> und jeder Stab für sich im Gleichgewicht. Das ist eine Ruhelage: Lässt man das System dort in Ruhe los, bleibt es liegen.</> },
];

export function RodsFig() {
  return (
    <div className="mc-anim-wrap">
      <StepPlayer steps={ROD_CAPTIONS} label="Zwei gelenkig verbundene Stäbe mit entgegengesetzten Kräften auf einer Wirkungslinie">
        {(step, tt) => <SceneView scene={rodScene(step, tt)} W={RW} H={RH} label="Stäbe in der Draufsicht" className="mc-anim" />}
      </StepPlayer>
    </div>
  );
}
