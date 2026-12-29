import { M } from '../../components/Tex';
import { StepPlayer, type AnimStep } from '../../viz/anim/StepPlayer';
import { CAP_H, capstanScene } from './capstanScene';
import { MdFig } from './MdFig';

const t = String.raw;

const STEPS: AnimStep[] = [
  { ms: 1800, caption: <>Ein Seil umschlingt eine ruhende, raue Trommel über den Winkel <M p=".">{t`\alpha`}</M> Am einen Ende zieht <M p=",">{t`S_1`}</M> am anderen die grössere Kraft <M p=".">{t`S_2`}</M></> },
  { ms: 2400, holdMs: 2600, caption: <>Ein winziges Stück herausschneiden. An den Enden ziehen <M>S</M> und <M p=".">{t`S+\mathrm dS`}</M> Die Trommel drückt mit <M>{t`\mathrm dN`}</M> und reibt mit <M p=",">{t`\mathrm dF_R`}</M> gegen die Rutschrichtung.</> },
  { ms: 2600, holdMs: 3400, caption: <>Radial: Weil die Seilenden leicht nach unten zeigen, drücken beide das Stück auf die Trommel. Für kleine Winkel ist <M p=".">{t`\mathrm dN=S\,\mathrm d\varphi`}</M></> },
  { ms: 2000, holdMs: 3000, caption: <>Tangential: Die Reibung trägt genau den Zuwachs der Seilkraft, <M p=".">{t`\mathrm dS=\mathrm dF_R`}</M></> },
  { ms: 2000, holdMs: 3400, caption: <>An der Haftgrenze ist <M p=".">{t`\mathrm dF_R=\mu_0\,\mathrm dN`}</M> Der Zuwachs ist proportional zur schon vorhandenen Seilkraft: exponentielles Wachstum.</> },
  { ms: 3000, caption: <>Über den ganzen Winkel aufsummiert: <M p=".">{t`\int_{S_1}^{S_2}\tfrac{\mathrm dS}{S}=\mu_0\alpha`}</M> Also <M p=".">{t`S_2=S_1e^{\mu_0\alpha}`}</M> Der Radius der Trommel kommt nicht vor.</> },
];

export function SeilreibungElement() {
  return (
    <div className="md-step">
      <StepPlayer steps={STEPS} label="Herleitung der Seilreibung am Seilelement">
        {(step, tt) => <MdFig scene={capstanScene(step, tt)} h={CAP_H} />}
      </StepPlayer>
    </div>
  );
}
