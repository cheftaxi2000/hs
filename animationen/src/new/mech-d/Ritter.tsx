import { M } from '../../components/Tex';
import { StepPlayer, type AnimStep } from '../../viz/anim/StepPlayer';
import { RITTER_H, ritterScene } from './ritterScene';
import { MdFig } from './MdFig';

const t = String.raw;

const STEPS: AnimStep[] = [
  { ms: 1400, caption: <>Gesucht ist nur <M p=".">{t`S_6`}</M> Knoten für Knoten wäre das ein langer Umweg. Die Lagerkräfte <M>{t`\tfrac F2`}</M> sind schon bekannt.</> },
  { ms: 1800, caption: <>Ein Schnitt durch die Stäbe 2, 3 und 6 trennt das Fachwerk in zwei Teile. Die drei Stäbe gehen nicht vom selben Knoten aus.</> },
  { ms: 2200, caption: <>Nur der linke Teil bleibt. Er ist als Ganzes in Ruhe, wie ein starrer Körper. An den Schnittstellen greifen die drei Stabkräfte an.</> },
  { ms: 3000, holdMs: 3600, caption: <><M>{t`S_2`}</M> und <M>{t`S_3`}</M> zielen beide durch <M p=".">C</M> Um <M>C</M> haben sie keinen Hebelarm, es bleibt eine Gleichung mit einer Unbekannten.</> },
  { ms: 3000, holdMs: 3600, caption: <>Dasselbe für <M p=".">{t`S_2`}</M> <M>{t`S_3`}</M> und <M>{t`S_6`}</M> gehen durch <M p=",">D</M> also Momente um <M p=".">D</M></> },
  { ms: 2600, caption: <>Für <M>{t`S_3`}</M> hilft <M p=":">{t`\sum Y`}</M> <M>{t`S_2`}</M> und <M>{t`S_6`}</M> sind waagrecht und kommen darin nicht vor.</> },
];

export function Ritter() {
  return (
    <div className="md-step">
      <StepPlayer steps={STEPS} label="Ritter-Schnitt durch die Stäbe 2, 3 und 6">
        {(step, tt) => <MdFig scene={ritterScene(step, tt)} h={RITTER_H} />}
      </StepPlayer>
    </div>
  );
}
