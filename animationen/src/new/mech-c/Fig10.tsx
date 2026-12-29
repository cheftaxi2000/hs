/** Figuren zu Kapitel 10: Dreigelenkbogen zerlegen, Stehleiter mit dem PdvL. */
import { useRef, useState } from 'react';
import { M } from '../../components/Tex';
import { fmtNum } from '../../i18n';
import { StepPlayer, type AnimStep } from '../../viz/anim/StepPlayer';
import { SceneView } from '../../viz/force/K7Svg';
import { ladderForce, ladderPowers } from './calc';
import { AH, AW, EH, EW, archScene, ladderScene } from './scenes10';
import { PowerBars, Slider, tex as t, useWobble } from './ui';

const n = (x: number, d = 2) => fmtNum(x, d, 'de', true);
const sg = (x: number) => (x > 0.0005 ? '+' : x < -0.0005 ? '-' : '') + n(Math.abs(x));

const ARCH_CAPTIONS: AnimStep[] = [
  { ms: 800, holdMs: 2800, caption: <>Zwei Träger, in <M>A</M> und <M>B</M> gelenkig gelagert, in <M>C</M> gelenkig verbunden. Am Ganzen stehen vier unbekannten Lagerkräften nur drei Gleichungen gegenüber.</> },
  { ms: 2200, holdMs: 3000, caption: <>Am ganzen System liefern die Momentenbedingungen um <M>A</M> und <M>B</M> die vertikalen Komponenten. <M>A_x</M> und <M>B_x</M> haben um <M>A</M> und <M>B</M> keinen Hebelarm und bleiben unbestimmt.</> },
  { ms: 2400, holdMs: 3200, caption: <>Schnitt im Gelenk <M p=".">C</M> Die Gelenkkräfte werden äussere Kräfte, an den beiden Teilen entgegengesetzt gleich. Nun sind es zwei Körper mit je drei Gleichungen.</> },
  { ms: 2200, holdMs: 3200, caption: <>Momentenbedingung um <M>C</M> für den rechten, unbelasteten Teil: <M p=".">{t`2B_y+2B_x=0`}</M> Also ist <M>{t`B_x=-B_y=-1`}</M>: <M>B_x</M> zeigt nach links. Aus <M>{t`\sum X=0`}</M> am Ganzen folgt <M>{t`A_x=+1`}</M>, nach rechts.</> },
  { ms: 2400, holdMs: 3500, caption: <>Zusammengefasst: <M>{t`\v B`}</M> zeigt genau auf <M>C</M> (am rechten Teil greifen nur in zwei Gelenken Kräfte an). Die Wirkungslinien von <M p=",">{t`\v A`}</M> <M>{t`\v B`}</M> und <M>{t`\v F`}</M> schneiden sich in einem Punkt.</> },
];

export function ArchFig() {
  return (
    <div className="mc-anim-wrap">
      <StepPlayer steps={ARCH_CAPTIONS} label="Dreigelenkbogen: Lagerkräfte durch Zerlegen im Scheitelgelenk">
        {(step, tt) => <SceneView scene={archScene(step, tt)} W={AW} H={AH} label="Dreigelenkbogen" className="mc-anim" />}
      </StepPlayer>
    </div>
  );
}

export function LadderFig() {
  const [beta, setBeta] = useState(30);
  const [S, setS] = useState<number | null>(null); // null: genau S = G tan β
  const ref = useRef<HTMLElement>(null);
  const d = useWobble(ref);
  const b = (beta * Math.PI) / 180;
  const s0 = ladderForce(b, 1);
  const s = S ?? s0;
  const p = ladderPowers(b, 1, 1, s);
  const scene = ladderScene(beta, s, d);
  const zero = Math.abs(p.sum) < 0.005;
  return (
    <figure className="vdemo mc-fig" ref={ref}>
      <SceneView scene={scene} W={EW} H={EH} label="Stehleiter mit Last oben und Seilkräften; gestrichelt die gedachte gespreizte Lage" />
      <figcaption className="vdemo-readout mc-read">
        <Slider label={<M>\beta</M>} min={15} max={55} step={1} value={beta} onChange={(v) => { setBeta(v); }} show={<M>{t`${beta}^\circ`}</M>} />
        <Slider label={<M>S</M>} min={0} max={1.5} step={0.01} value={s} onChange={setS} show={<M>{t`${n(s)}\,G`}</M>} />
        <div className="v-presets"><button type="button" aria-pressed={S === null} onClick={() => setS(null)}>Seil: Gleichgewicht</button><button type="button" aria-pressed={S === 0} onClick={() => setS(0)}>ohne Seil</button></div>
        <PowerBars max={1.2} rows={[
          { key: 'G', tex: t`\tilde{\mathcal P}_G`, v: p.PG, show: sg(p.PG) },
          { key: 'S', tex: t`\tilde{\mathcal P}_S`, v: p.PS, show: sg(p.PS) },
          { key: 'N', tex: t`\tilde{\mathcal P}_N`, v: p.PN, show: n(0) },
          { key: 's', tex: t`\tilde{\mathcal P}`, v: zero ? 0 : p.sum, show: zero ? n(0) : sg(p.sum), total: true },
        ]} />
        <div className="vdemo-note">Balken in Einheiten von <M p=".">{t`G\,L\,\dot{\tilde\beta}`}</M></div>
        <div className="v-result mc-eq"><M>{t`(G\sin\beta-S\cos\beta)\,L\,\dot{\tilde\beta}=0`}</M></div>
        <div className="v-result mc-eq"><M>{t`\Rightarrow\ S=G\tan\beta=${n(s0)}\,G`}</M></div>
        <div className="vdemo-note">{zero ? <>Die Gesamtleistung verschwindet: Die Leiter ist in einer Ruhelage.</> : p.sum > 0 ? <>Das Seil zieht zu schwach, <M p=":">{t`\tilde{\mathcal P}>0`}</M> Die Leiter spreizt sich.</> : <>Das Seil zieht zu stark, <M p=":">{t`\tilde{\mathcal P}<0`}</M> Die Leiter klappt zusammen.</>}</div>
      </figcaption>
    </figure>
  );
}
