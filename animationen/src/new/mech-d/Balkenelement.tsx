import { M } from '../../components/Tex';
import { StepPlayer, type AnimStep } from '../../viz/anim/StepPlayer';
import { EL_H, elementScene } from './elementScene';
import { MdFig } from './MdFig';

const t = String.raw;

const STEPS: AnimStep[] = [
  { ms: 1800, caption: <>Ein Balken trägt die Streckenlast <M p=".">q_y(x)</M> Wir greifen ein kurzes Stück der Länge <M>{t`\mathrm dx`}</M> heraus.</> },
  { ms: 2600, holdMs: 2800, caption: <>An den Schnittufern wirken <M>Q_y</M> und <M p=".">M_z</M> Rechts haben sie sich um <M>{t`\mathrm dQ_y`}</M> und <M>{t`\mathrm dM_z`}</M> geändert. Links ist das negative Ufer, dort zeigen sie entgegengesetzt.</> },
  { ms: 1800, holdMs: 3000, caption: <>Kräfte in <M>y</M>-Richtung: Die Querkraft ändert sich genau um die Last auf dem Element. Also <M p=".">{t`Q_y'=-q_y`}</M></> },
  { ms: 2400, holdMs: 3600, caption: <>Momente um <M>C</M> am rechten Ufer: <M>Q_y</M> links hat den Hebelarm <M p=".">{t`\mathrm dx`}</M> Die Last trägt nur mit <M>{t`\mathrm dx^2`}</M> bei und fällt weg. Also <M p=".">{t`M_z'=-Q_y`}</M></> },
  { ms: 4200, holdMs: 3000, caption: <>Zusammen: Aus der Last folgt durch Integrieren <M p=",">Q_y</M> daraus <M p=".">M_z</M> Wo <M>Q_y</M> null ist, hat <M>M_z</M> ein Extremum.</> },
];

export function Balkenelement() {
  return (
    <div className="md-step">
      <StepPlayer steps={STEPS} label="Gleichgewicht am Balkenelement">
        {(step, tt) => <MdFig scene={elementScene(step, tt)} h={EL_H} />}
      </StepPlayer>
    </div>
  );
}
