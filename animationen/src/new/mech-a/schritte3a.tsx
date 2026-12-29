/* Schritt-Animationen, Bildunterschriften für die Galerie überarbeitet (Figuren aus src/viz). */
import { M } from '../../components/Tex';
import { StepPlayer } from '../../viz/anim/StepPlayer';
import { sdpgScene } from '../../viz/anim/sdpgScene';
import { AnimFigure } from '../../viz/anim/AnimFigure';
import { transScene } from '../../viz/anim/transScene';
import { restScene } from '../../viz/anim/restScene';
import { circProofScene } from '../../viz/anim/circProofScene';
import { omegaScene } from '../../viz/anim/omegaScene';
import { CubeAnim } from '../../viz/anim/CubeAnim';
import { rollScene } from '../../viz/anim/rollScene';
import { kreiselProofScene } from '../../viz/anim/kreiselProofScene';

const t = String.raw;

export function SdpgBeweis() {
  return (
    <StepPlayer
      label="Animation: Beweis des SdpG"
      steps={[
        { ms: 4000, holdMs: 2500, caption: <>Zwei Punkte eines starren Körpers, dazwischen <M p=".">{t`\v a`}</M> Der Pfeil kann sich drehen, seine Länge bleibt: <M p=".">{t`\v a\cdot\v a = \text{konstant}`}</M></> },
        { ms: 3000, holdMs: 2500, caption: <>Die Geschwindigkeiten <M>{t`\v v_M`}</M> und <M>{t`\v v_N`}</M> (rot). Sie sind verschieden – in Grösse und Richtung.</> },
        { ms: 3500, holdMs: 3000, caption: <>Ihre Projektionen auf die Gerade <M>{t`MN`}</M> (türkis) sind trotzdem gleich lang. Das behauptet der Satz der projizierten Geschwindigkeiten (SdpG). Warum?</> },
        { ms: 4000, holdMs: 3000, caption: <><M>{t`\v a`}</M> ändert sich mit <M p=".">{t`\dot{\v a} = \v v_N - \v v_M`}</M> Weil die Länge bleibt, steht diese Änderung senkrecht auf <M p=".">{t`\v a`}</M></> },
        { ms: 3000, caption: <>Senkrecht heisst Skalarprodukt null: <M p=".">{t`\v a\cdot(\v v_N - \v v_M) = 0`}</M> Also <M p=":">{t`\v a\cdot\v v_N = \v a\cdot\v v_M`}</M> gleiche Projektionen auf <M p=".">{t`\v a`}</M></> },
      ]}
    >
      {(step, u) => <AnimFigure build={sdpgScene} step={step} t={u} />}
    </StepPlayer>
  );
}

export function TranslationAnim() {
  return (
    <StepPlayer
      label="Animation: Translation, kongruente Bahnkurven"
      steps={[
        { ms: 2500, holdMs: 2000, caption: <>Ein starrer Körper zur Zeit <M p=".">{t`t_1`}</M> Zwei Punkte <M>M</M> und <M>N</M> und der Pfeil <M>{t`\v a`}</M> von <M>M</M> nach <M p=".">N</M></> },
        { ms: 4500, holdMs: 3000, caption: <>Der Körper bewegt sich, ohne sich zu drehen: <M>{t`\v a`}</M> bleibt derselbe Vektor. Darum verschieben sich <M>M</M> und <M>N</M> gleich.</> },
        { ms: 4500, holdMs: 3000, caption: <>Weiter bis <M p=".">{t`t_2`}</M> Die Bahn von <M>N</M> ist die Bahn von <M p=",">M</M> um <M>{t`\v a`}</M> verschoben. Solche Bahnen heissen <b>kongruent</b>.</> },
        { ms: 3000, caption: <>Zur Zeit <M p=":">t</M> Weil <M>{t`\v a`}</M> konstant ist, gilt <M p=".">{t`\dot{\v a} = \v v_N - \v v_M = \v 0`}</M> Beide Punkte haben dieselbe Geschwindigkeit.</> },
      ]}
    >
      {(step, u) => <AnimFigure build={transScene} step={step} t={u} />}
    </StepPlayer>
  );
}

export function AchseRuht() {
  return (
    <StepPlayer
      label="Animation: Punkte auf der Achse ruhen"
      steps={[
        { ms: 3000, holdMs: 2500, caption: <><M>A</M> und <M>B</M> ruhen. Hätte <M>C</M> auf der Geraden <M>\mu</M> eine Geschwindigkeit, gäbe es einen Teil längs <M>\mu</M> und einen quer dazu.</> },
        { ms: 3500, holdMs: 3000, caption: <>Längs <M p=":">\mu</M> Der SdpG mit <M>A</M> gibt dieselbe Projektion wie für <M p=".">{t`\v v_A = \v 0`}</M> Dieser Teil ist null.</> },
        { ms: 4000, caption: <>Quer zu <M p=":">\mu</M> <M>C</M> würde die Gerade verlassen, der Winkel <M>\gamma</M> bei <M>C</M> wäre nicht mehr <M p=".">{t`180^\circ`}</M> Im starren Körper ist das unmöglich, also <M p=".">{t`\v v_C = \v 0`}</M></> },
      ]}
    >
      {(step, u) => <AnimFigure build={restScene} step={step} t={u} />}
    </StepPlayer>
  );
}

export function KreisbewegungBeweis() {
  return (
    <StepPlayer
      label="Animation: Beweis der Kreisbewegung"
      steps={[
        { ms: 2500, holdMs: 2500, caption: <>Die Achse <M>\mu</M> mit <M p=",">O</M> <M>D</M> und <M>A</M> ruht. <M>P</M> liegt neben der Achse, <M>{t`\v{DP}`}</M> steht senkrecht auf <M p=".">\mu</M></> },
        { ms: 3000, holdMs: 3000, caption: <>Behauptung: <M>P</M> bleibt auf einem Kreis um <M p=".">\mu</M> Dann darf <M>{t`\v v_P`}</M> weder nach aussen noch nach oben zeigen.</> },
        { ms: 3500, holdMs: 3000, caption: <>SdpG für <M>P</M> und <M p=":">D</M> <M p=",">{t`\v v_P\cdot\v{DP} = 0`}</M> weil <M>D</M> ruht. Also steht <M>{t`\v v_P`}</M> senkrecht auf <M p=".">{t`\v{DP}`}</M></> },
        { ms: 3500, holdMs: 3000, caption: <><M>{t`\v{DP}\cdot\v{DA} = 0`}</M> gilt immer (rechter Winkel im starren Körper). Ableiten gibt <M p=":">{t`\v v_P\cdot\v{DA} = 0`}</M> <M>{t`\v v_P`}</M> steht auch senkrecht auf <M p=".">\mu</M></> },
        { ms: 5000, caption: <>Also <M>{t`\dot\rho = 0`}</M> und <M p=":">{t`\dot z = 0`}</M> Der Abstand <M>R</M> und die Höhe <M>{t`z_0`}</M> bleiben fest – <M>P</M> fährt einen Kreis um <M p=".">\mu</M></> },
      ]}
    >
      {(step, u) => <AnimFigure build={circProofScene} step={step} t={u} />}
    </StepPlayer>
  );
}

export function GleicheOmega() {
  return (
    <StepPlayer
      label="Animation: gleiche Winkelschnelligkeit"
      steps={[
        { ms: 2500, holdMs: 2500, caption: <>Blick längs der Achse. Angenommen, <M>Q</M> dreht schneller um <M>O</M> als <M p=".">P</M></> },
        { ms: 4000, holdMs: 3000, caption: <>Dann käme <M>Q</M> gegenüber <M>P</M> voran, und der Abstand <M>{t`PQ`}</M> würde sich ändern. Im starren Körper ist das verboten.</> },
        { ms: 4000, holdMs: 3000, caption: <>Der SdpG verlangt gleiche Projektionen auf <M>{t`PQ`}</M> (türkis). Hier sind sie verschieden.</> },
        { ms: 3500, holdMs: 3500, caption: <>Ausgerechnet: Beide Seiten sind <M>{t`\dot\varphi`}</M> mal dieselbe Zahl <M p=",">X</M> die Fläche des violetten Parallelogramms aus <M>{t`\v r_P`}</M> und <M p=".">{t`\v r_Q`}</M></> },
        { ms: 3500, caption: <><M>{t`X \ne 0`}</M> (weil <M p=",">O</M> <M>P</M> und <M>Q</M> nicht auf einer Geraden liegen). Also <M p=".">{t`\dot\varphi_Q = \dot\varphi_P`}</M></> },
      ]}
    >
      {(step, u) => <AnimFigure build={omegaScene} step={step} t={u} />}
    </StepPlayer>
  );
}

export function WuerfelRotation() {
  return (
    <StepPlayer
      label="Animation: Würfel, Rotation um die Achse durch E und C"
      steps={[
        { ms: 2000, holdMs: 3000, caption: <>Gegeben: <M>E</M> ruht und <M p=".">{t`\v v_A = (v, 0, -v)`}</M> Von <M>{t`\v v_B`}</M> fehlt die <span className="nowrap"><M>x</M>-Komponente</span>.</> },
        { ms: 4000, holdMs: 3000, caption: <>SdpG für <M>A</M> und <M p=":">B</M> Die <M>x</M>-Anteile (türkis) müssen gleich sein, also <M p=".">{t`v_{Bx} = v`}</M></> },
        { ms: 2500, holdMs: 3000, caption: <>Aus <M>{t`\v v_A = \v\omega\times\v{EA}`}</M> folgt <M p=".">{t`\omega_x = \omega_z = v/a`}</M></> },
        { ms: 2500, holdMs: 3000, caption: <>Aus <M>{t`\v v_B = \v\omega\times\v{EB}`}</M> folgt <M p=".">{t`\omega_y = 0`}</M></> },
        { ms: 3500, holdMs: 3000, caption: <><M p=".">{t`\v\omega = \tfrac{v}{a}(1, 0, 1)`}</M> Die Achse <M>\mu</M> geht durch <M>E</M> in Richtung <M>{t`\v\omega`}</M> und trifft die Ecke <M p=".">C</M></> },
        { ms: 4500, caption: <>Probe: Der Würfel dreht sich um <M p=".">\mu</M> <M>E</M> und <M>C</M> bleiben stehen; gestrichelt die Ausgangslage.</> },
      ]}
    >
      {(step, u) => <CubeAnim step={step} t={u} />}
    </StepPlayer>
  );
}

export function RollenAchse() {
  return (
    <StepPlayer
      label="Animation: rollender Zylinder, momentane Drehachse"
      steps={[
        { ms: 2000, holdMs: 2500, caption: <>Ein Zylinder berührt die Ebene entlang der Linie <M p=".">{t`AB`}</M> <M>{t`CD`}</M> ist seine Achse, die rote Linie eine Markierung.</> },
        { ms: 4000, holdMs: 3000, caption: <>Er rollt ohne zu rutschen. Die Punkte, die gerade den Boden berühren, ruhen in diesem Augenblick.</> },
        { ms: 3500, holdMs: 3500, caption: <><M>A</M> und <M>B</M> ruhen, also ist das jetzt eine Rotation um <M p=".">{t`\mu = AB`}</M> Die Geschwindigkeit wächst mit dem Abstand von <M p=":">{t`AB`}</M> <M>C</M> hat <M p=",">{t`\v v_C`}</M> der oberste Punkt <M p=".">{t`2\,\v v_C`}</M></> },
        { ms: 4000, caption: <>Gleich darauf berührt eine andere Linie den Boden: <M>\mu</M> wandert mit. Darum heisst es <b>momentane</b> Rotation.</> },
      ]}
    >
      {(step, u) => <AnimFigure build={rollScene} step={step} t={u} />}
    </StepPlayer>
  );
}

export function KreiselungBeweis() {
  return (
    <StepPlayer
      label="Animation: Beweis, dass bei der Kreiselung eine Achse ruht"
      steps={[
        { ms: 2000, holdMs: 2500, caption: <>Ein Körper, von dem nur der Punkt <M>O</M> ruht – wie die Spitze eines Kreisels. <M>M</M> und <M>N</M> sind zwei weitere Punkte mit ihren Geschwindigkeiten.</> },
        { ms: 4500, holdMs: 3500, caption: <><M>M</M> bleibt gleich weit von <M>O</M> entfernt, also <M p=".">{t`\v v_M \perp \v r_M`}</M> Die Ebene <M>{t`E_M`}</M> senkrecht zu <M>{t`\v v_M`}</M> durch <M>M</M> enthält darum <M p=".">O</M></> },
        { ms: 4500, holdMs: 3500, caption: <>Ebenso für <M p=":">N</M> Die Ebene <M>{t`E_N`}</M> enthält <M p=".">O</M> Die beiden Ebenen schneiden sich in einer Geraden <M>\mu</M> durch <M p=".">O</M></> },
        { ms: 3500, holdMs: 4000, caption: <>Für einen Punkt <M>A</M> auf <M>\mu</M> gibt der SdpG <M p=",">{t`\v v_A\cdot\v{AM} = 0`}</M> ebenso <M p=".">{t`\v v_A\cdot\v{AN} = 0`}</M></> },
        { ms: 3500, holdMs: 4000, caption: <><M>O</M> ruht, also auch <M p=".">{t`\v v_A\cdot\v{AO} = 0`}</M> Senkrecht auf drei Richtungen, die nicht in einer Ebene liegen: <M p=".">{t`\v v_A = \v 0`}</M></> },
        { ms: 3500, caption: <>Die ganze Gerade <M>\mu</M> ruht. In diesem Augenblick dreht sich der Körper um sie: <M p=".">{t`\v v = \v\omega\times\v r`}</M></> },
      ]}
    >
      {(step, u) => <AnimFigure build={kreiselProofScene} step={step} t={u} />}
    </StepPlayer>
  );
}
