/* Schritt-Animationen, Bildunterschriften für die Galerie überarbeitet (Figuren aus src/viz). */
import { M } from '../../components/Tex';
import { StepPlayer } from '../../viz/anim/StepPlayer';
import { genScene } from '../../viz/anim/genScene';
import { AnimFigure } from '../../viz/anim/AnimFigure';
import { CubeGenAnim } from '../../viz/anim/CubeGenAnim';
import { ScrewAnim } from '../../viz/anim/ScrewAnim';
import { CubeScrewAnim } from '../../viz/anim/CubeScrewAnim';
import { planeScene } from '../../viz/anim/planeScene';
import { ladderScene } from '../../viz/anim/ladderScene';
import { planetScene } from '../../viz/anim/planetScene';

const t = String.raw;

export function PlatteAllgemein() {
  return (
    <StepPlayer
      label="Animation: allgemeine Bewegung einer Platte, Zerlegung in Translation und Drehung"
      steps={[
        { ms: 4000, holdMs: 2500, caption: <>Eine Platte verschiebt und dreht sich zugleich in ihrer Ebene. Gestrichelt die Anfangslage und die Bahnen von <M>B</M> und <M p=".">M</M></> },
        { ms: 3000, holdMs: 3000, caption: <>In einem Augenblick: <M>{t`\v r_B`}</M> zeigt von <M>O</M> nach <M p=",">B</M> <M>{t`\v\rho = \v{BM}`}</M> von <M>B</M> nach <M p=".">M</M> Also <M p=".">{t`\v r_M = \v r_B + \v\rho`}</M></> },
        { ms: 3500, holdMs: 3500, caption: <>Ableiten: <M p=".">{t`\v v_M = \v v_B + \dot{\v\rho}`}</M> Grau <M p=",">{t`\v v_B`}</M> violett <M p=".">{t`\dot{\v\rho}`}</M></> },
        { ms: 4500, holdMs: 3500, caption: <>Von <M>B</M> aus gesehen dreht sich die Platte nur um <M p=".">B</M> Das ist eine Kreiselung, also <M p=".">{t`\dot{\v\rho} = \v\omega\times\v\rho`}</M></> },
        { ms: 3500, caption: <>Zusammen: <M p=".">{t`\v v_M = \v v_B + \v\omega\times\v{BM}`}</M> Grau der Teil, der für alle Punkte gleich ist, violett der Drehteil.</> },
      ]}
    >
      {(step, u) => <AnimFigure build={genScene} step={step} t={u} />}
    </StepPlayer>
  );
}

export function WuerfelAllgemein() {
  return (
    <StepPlayer
      label="Animation: Würfel, allgemeine Bewegung"
      steps={[
        { ms: 1500, holdMs: 3000, caption: <>Gegeben sind die Geschwindigkeiten in <M p=",">{t`P_1`}</M> <M>{t`P_2`}</M> und <M p=".">{t`P_3`}</M> Gesucht sind <M>{t`\v\omega`}</M> und die Geschwindigkeit von <M p=".">B</M></> },
        { ms: 3000, holdMs: 3500, caption: <><M>{t`\v v_1 = \v v_3`}</M> heisst <M p=".">{t`\v\omega\times\v{P_1P_3} = \v 0`}</M> Also zeigt <M>{t`\v\omega`}</M> entlang der Raumdiagonale <M>{t`P_1P_3`}</M> (gestrichelt).</> },
        { ms: 4000, holdMs: 3500, caption: <><M p=".">{t`\v v_2 = \v v_3 + \v\omega\times\v{P_3P_2}`}</M> Daraus <M p=".">{t`\v\omega = \tfrac{v}{L}(1, 1, -1)`}</M></> },
        { ms: 3500, holdMs: 3500, caption: <><M p=".">{t`\v v_B = \v v_3 + \v\omega\times\v{P_3B} = (-2v, v, 0)`}</M></> },
        { ms: 3000, caption: <>Mit <M>{t`\v v_B`}</M> und <M>{t`\v\omega`}</M> gibt die Grundgleichung die Geschwindigkeit jeder Ecke. Zum Beispiel für die Ecke <M p=":">M</M> <M p=".">{t`\v v_M = \v v_B + \v\omega\times\v{BM} = (-v, v, v)`}</M></> },
      ]}
    >
      {(step, u) => <CubeGenAnim step={step} t={u} />}
    </StepPlayer>
  );
}

export function ZentralachseAnim() {
  return (
    <StepPlayer
      label="Animation: Zentralachse und Schraubung"
      steps={[
        { ms: 1800, holdMs: 3500, caption: <>In <M>B</M> kennen wir die Kinemate: <M>{t`\v v_B`}</M> (rot) und <M>{t`\v\omega`}</M> (violett).</> },
        { ms: 2600, holdMs: 3500, caption: <><M>{t`\v v_B`}</M> wird zerlegt: blau <M>{t`\v v_\omega`}</M> längs <M p=",">{t`\v\omega`}</M> orange <M>{t`\v v_B^\perp`}</M> senkrecht dazu.</> },
        { ms: 6000, holdMs: 4500, caption: <>Auf der Geraden <M>g</M> (senkrecht zu <M>{t`\v\omega`}</M> und <M p=")">{t`\v v_B^\perp`}</M> wächst der Drehteil <M>{t`\v\omega\times\v{BP}`}</M> mit dem Abstand <M>x</M> und zeigt gegen <M p=".">{t`\v v_B^\perp`}</M></> },
        { ms: 5000, holdMs: 4500, caption: <>Bei <M>{t`x = v_B^\perp/\omega`}</M> heben sich Orange und Violett auf: <M p=".">{t`\v v_Z = \v v_\omega`}</M> Ebenso auf der ganzen Geraden <M>\zeta</M> durch <M>Z</M> parallel zu <M p=".">{t`\v\omega`}</M></> },
        { ms: 5000, holdMs: 4000, caption: <>Hinter <M>Z</M> ist Violett länger als Orange: Der senkrechte Teil zeigt nun in die Gegenrichtung.</> },
        { ms: 4500, holdMs: 4500, caption: <>Rund um <M>\zeta</M> sieht man eine Drehung: <M p=".">{t`\v v_P = \v v_\omega + \v\omega\times\v{ZP}`}</M></> },
        { ms: 11000, caption: <>Drehen um <M>\zeta</M> und Gleiten längs <M>\zeta</M> zusammen ist eine <b>Schraubung</b>. <M>B</M> läuft auf einer Schraubenlinie.</> },
      ]}
    >
      {(step, u) => <ScrewAnim step={step} t={u} />}
    </StepPlayer>
  );
}

export function WuerfelSchraube() {
  return (
    <StepPlayer
      label="Animation: Würfel, Zentralachse"
      steps={[
        { ms: 1600, holdMs: 3500, caption: <>Gegeben in <M p=":">B</M> <M p=",">{t`\v v_B = (0, 2, 2)\,\text{m/s}`}</M> <M p=".">{t`\v\omega = (0, 2, 0)\,\text{s}^{-1}`}</M></> },
        { ms: 2600, holdMs: 3500, caption: <><M p=",">{t`\v e_\omega = (0, 1, 0)`}</M> also <M p=".">{t`\v v_B\cdot\v e_\omega = 2`}</M> Blau <M p=",">{t`\v v_\omega = (0, 2, 0)`}</M> orange <M p=".">{t`\v v_B^\perp = (0, 0, 2)`}</M></> },
        { ms: 4000, holdMs: 4500, caption: <>In <M>{t`P = (1, 0, 0)`}</M> hebt der Drehteil <M>{t`\v\omega\times\v{BP} = (0, 0, -2)`}</M> den orangen Anteil auf: <M p=".">{t`\v v_P = \v v_\omega`}</M></> },
        { ms: 4500, holdMs: 4500, caption: <>Verschiebt man <M>P</M> längs <M p=",">{t`\v\omega`}</M> ändert sich nichts. Die ganze Kante (türkis) gehört zu <M p=".">\zeta</M></> },
        { ms: 3500, holdMs: 4500, caption: <><M p=".">{t`\zeta\colon (1, 0, 0) + \lambda\,(0, 1, 0)`}</M> Ortsvektor eines Punktes plus Richtungsvektor.</> },
        { ms: 7000, caption: <>Bei gleichbleibender Kinemate schraubt der Würfel um <M p=".">\zeta</M> Gezeigt ist eine Vierteldrehung.</> },
      ]}
    >
      {(step, u) => <CubeScrewAnim step={step} t={u} />}
    </StepPlayer>
  );
}

export function EbeneOmega() {
  return (
    <StepPlayer
      label="Animation: Platte in der Ebene E, gekipptes omega würde Punkte aus der Ebene führen"
      steps={[
        { ms: 3500, holdMs: 2500, caption: <>Die Platte <M>{t`K_E`}</M> bewegt sich in der Ebene <M p=".">E</M> Jede Geschwindigkeit hat die <span className="nowrap"><M>z</M>-Komponente</span> <M p=".">0</M></> },
        { ms: 3500, holdMs: 3500, caption: <>Ein zweiter Punkt <M p=":">A</M> <M p=".">{t`\v v_A = \v v_P + \v\omega\times\v{PA}`}</M> Steht <M>{t`\v\omega`}</M> senkrecht auf <M p=",">E</M> liegt alles in <M p=".">E</M></> },
        { ms: 4000, holdMs: 3500, caption: <>Kippt man <M>{t`\v\omega`}</M> (<M p="),">{t`\omega_y \neq 0`}</M> zeigt <M>{t`\v v_A`}</M> aus der Ebene heraus – grün der Anteil <M p=".">{t`v_{Az} = -\omega_y PA_x`}</M> Er muss null sein, also <M p=".">{t`\omega_y = 0`}</M></> },
        { ms: 4000, holdMs: 3500, caption: <>Ein Punkt <M>A</M> in der anderen Richtung (<M>{t`\v{PA}`}</M> längs <M p="),">y</M> <M>{t`\v\omega`}</M> anders gekippt: <M p=".">{t`v_{Az} = \omega_x PA_y`}</M> Also muss auch <M>{t`\omega_x = 0`}</M> sein.</> },
        { ms: 3500, caption: <>Also <M p=".">{t`\v\omega = (0, 0, \omega_z)`}</M> Eine Drehung um eine Achse <M>{t`\mu\perp E`}</M> oder, bei <M p=",">{t`\omega_z = 0`}</M> eine Translation.</> },
      ]}
    >
      {(step, u) => <AnimFigure build={planeScene} step={step} t={u} />}
    </StepPlayer>
  );
}

export function LeiterZentrum() {
  return (
    <StepPlayer
      label="Animation: Leiter, Momentanzentrum als Schnitt der Lote"
      steps={[
        { ms: 2500, holdMs: 3000, caption: <><M>A</M> gleitet mit <M>{t`v_H`}</M> nach links, <M>B</M> die Wand hinunter. Gesucht ist der Betrag <M>{t`v_V`}</M> von <M p=".">{t`\v v_B`}</M></> },
        { ms: 2500, holdMs: 2500, caption: <><M>Z</M> liegt auf der Senkrechten zu <M>{t`\v v_A`}</M> durch <M p=".">A</M></> },
        { ms: 2500, holdMs: 2500, caption: <>Ebenso liegt <M>Z</M> auf der Senkrechten zu <M>{t`\v v_B`}</M> durch <M p=".">B</M></> },
        { ms: 3000, holdMs: 3500, caption: <>Die Lote schneiden sich in <M p=".">Z</M> Aus dem Rechteck liest man ab: <M p=",">{t`|\v{ZA}| = L\sin\varphi`}</M> <M p=".">{t`|\v{ZB}| = L\cos\varphi`}</M></> },
        { ms: 3000, holdMs: 3500, caption: <>Die Leiter dreht sich momentan um <M p=".">Z</M> Aus <M>{t`v_H = \omega\,L\sin\varphi`}</M> folgt <M p=".">{t`\omega = \frac{v_H}{L\sin\varphi}`}</M></> },
        { ms: 3000, holdMs: 3500, caption: <>Damit <M p=".">{t`v_V = \omega\,L\cos\varphi = \frac{v_H}{\tan\varphi}`}</M> Dasselbe liefert der SdpG.</> },
        { ms: 5000, caption: <>Rutscht die Leiter, wandert <M>Z</M> mit. Immer ist <M p=",">{t`|\v{CZ}| = L`}</M> also läuft <M>Z</M> auf einem Kreis um <M p=".">C</M></> },
      ]}
    >
      {(step, u) => <AnimFigure build={ladderScene} step={step} t={u} />}
    </StepPlayer>
  );
}

export function PlanetenHerleitung() {
  return (
    <StepPlayer
      label="Animation: Planetengetriebe, Herleitung von omega_3 und omega_Arm"
      steps={[
        { ms: 5000, holdMs: 2500, caption: <>Sonne <M>{t`\boxed{1}`}</M> und Hohlrad <M>{t`\boxed{2}`}</M> drehen sich um <M p=".">O</M> Der Planet <M>{t`\boxed{3}`}</M> rollt zwischen ihnen und nimmt den Arm mit.</> },
        { ms: 2500, holdMs: 3000, caption: <><M>P</M> ist der Berührpunkt von Planet und Sonne, <M>Q</M> der von Planet und Hohlrad. Beide gehören zum Planeten: <M p=".">{t`P, Q \in \boxed{3}`}</M></> },
        { ms: 3000, holdMs: 3000, caption: <>Bei <M>P</M> rollt der Planet auf der Sonne: Er ist dort so schnell wie die Sonne. Die Sonne dreht sich um <M p=",">O</M> also <M p=".">{t`v_P = \omega_1R_1`}</M></> },
        { ms: 3000, holdMs: 3000, caption: <>Ebenso bei <M p=":">Q</M> Planet und Hohlrad sind gleich schnell, <M p=".">{t`v_Q = \omega_2R_2`}</M></> },
        { ms: 4000, holdMs: 4000, caption: <>Der Planet dreht sich momentan um <M p=".">{t`Z_3`}</M> Also <M p=",">{t`Z_3P\cdot\omega_3 = v_P`}</M> <M p=".">{t`(Z_3P + PQ)\cdot\omega_3 = v_Q`}</M></> },
        { ms: 3000, holdMs: 4000, caption: <>Differenz: <M p=".">{t`PQ\cdot\omega_3 = \omega_2R_2 - \omega_1R_1`}</M> Mit <M>{t`PQ = R_2 - R_1`}</M> folgt <M p=".">{t`\omega_3`}</M></> },
        { ms: 3000, holdMs: 3500, caption: <><M>A</M> liegt in der Mitte von <M p=",">{t`PQ`}</M> und die Geschwindigkeit wächst linear: <M p=".">{t`v_A = \tfrac12(v_P + v_Q)`}</M> Die Spitze von <M>{t`v_A`}</M> liegt auf der roten Geraden.</> },
        { ms: 3500, caption: <><M>A</M> gehört auch zum Arm, der sich um <M>O</M> dreht: <M p=".">{t`\omega_{\text{Arm}} = v_A/L`}</M> mit <M p=".">{t`L = \tfrac12(R_2 + R_1)`}</M></> },
      ]}
    >
      {(step, u) => <AnimFigure build={planetScene} step={step} t={u} />}
    </StepPlayer>
  );
}
