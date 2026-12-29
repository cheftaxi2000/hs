import { M } from '../../components/Tex';
import { AnimFigure } from '../../viz/anim/AnimFigure';
import { StepPlayer, type AnimStep } from '../../viz/anim/StepPlayer';
import { trussScene } from '../../viz/anim/trussScene';

const t = String.raw;

const STEPS: AnimStep[] = [
  { ms: 1600, caption: <>Gegeben ist nur <M>{t`\v v_B`}</M> und dass <M>B</M> auf einer waagrechten Rolle gleitet. <M>A</M> ist ein festes Gelenk.</> },
  { ms: 2400, caption: <>Die Stäbe 1 bis 5 sind zusammen ein starrer Körper mit <M p=",">{t`Z_{1\text{-}5}\equiv A`}</M> weil <M>A</M> festgehalten wird. Also stehen <M p=",">{t`\v v_C`}</M> <M>{t`\v v_D`}</M> und <M>{t`\v v_E`}</M> senkrecht auf <M p=",">AC</M> <M>AD</M> und <M p=".">AE</M> Das sind erst Richtungen.</> },
  { ms: 3000, caption: <>Stab 8: <M>{t`\v v_B`}</M> ist waagrecht, also liegt <M>{t`Z_8`}</M> senkrecht unter <M p=".">B</M> <M>{t`\v v_E`}</M> steht senkrecht auf <M p=",">AE</M> also liegt <M>{t`Z_8`}</M> auch auf der Geraden <M p=".">AE</M> Im Schnittpunkt ist <M>{t`|Z_8B|=L/2`}</M> und <M p=".">{t`\omega_8=2v/L`}</M></> },
  { ms: 3000, caption: <>Jetzt ist <M>{t`\v v_E`}</M> aus der Drehung um <M>{t`Z_8`}</M> bekannt. Derselbe Punkt gehört zum Körper 1 bis 5 um <M p=",">A</M> also <M p=".">{t`\omega_{1\text{-}5}=v/L`}</M> Damit sind auch <M>{t`\v v_D`}</M> und <M>{t`\v v_C`}</M> bekannt.</> },
  { ms: 3000, caption: <>Stab 6: Nach dem Satz der projizierten Geschwindigkeiten ist <M>{t`\v v_F`}</M> senkrecht zu <M p=",">DF</M> weil <M>{t`\v v_D`}</M> längs <M>DF</M> keinen Anteil hat. Längs Stab 7 folgt die waagrechte Komponente aus <M p=".">{t`\v v_B`}</M> Also <M p=".">{t`\v v_F=(-v,\,-v,\,0)`}</M> <M>{t`Z_6`}</M> ist die Mitte von <M p=".">DF</M></> },
  { ms: 2600, caption: <>Stab 7: <M>{t`Z_7`}</M> liegt im Abstand <M>L</M> unter <M p=",">B</M> und <M p=".">{t`\omega_7=v/L`}</M> Damit sind alle Winkelgeschwindigkeiten bekannt.</> },
];

export function FachwerkMomentan() {
  return (
    <div className="md-step">
      <StepPlayer steps={STEPS} label="Momentanzentren der Stäbe eines Fachwerks">
        {(step, tt) => <AnimFigure build={trussScene} step={step} t={tt} />}
      </StepPlayer>
    </div>
  );
}
