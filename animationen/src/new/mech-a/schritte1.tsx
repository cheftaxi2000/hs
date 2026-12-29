/* Schritt-Animationen, Bildunterschriften für die Galerie überarbeitet (Figuren aus src/viz). */
import { M, MD } from '../../components/Tex';
import { StepPlayer } from '../../viz/anim/StepPlayer';
import { cylScene } from '../../viz/anim/cylScene';
import { AnimFigure } from '../../viz/anim/AnimFigure';
import { sphScene } from '../../viz/anim/sphScene';
import { CylBasisAnim } from '../../viz/anim/CylBasisAnim';

const t = String.raw;

export function ZylinderHerleitung() {
  return (
    <StepPlayer
      label="Animation der Herleitung von x = ρ cos φ, y = ρ sin φ"
      steps={[
        { ms: 4500, holdMs: 3000, caption: <>Projiziere <M>M</M> senkrecht auf die <span className="nowrap"><M>{t`xy`}</M>-Ebene</span>: Fusspunkt <M p=".">{t`M_{xy}`}</M> Dabei ändern sich <M>x</M> und <M>y</M> nicht.</> },
        { ms: 5500, holdMs: 3500, caption: <>Von oben gesehen: <M>{t`O`}</M>, <M>{t`M_x`}</M> und <M>{t`M_{xy}`}</M> bilden ein rechtwinkliges Dreieck mit Hypotenuse <M>\rho</M> und Winkel <M>\varphi</M> bei <M p=".">O</M></> },
        { ms: 10000, holdMs: 3500, caption: <>Ankathete <M p=",">{t`x = \rho\cos\varphi`}</M> Gegenkathete <M p=".">{t`y = \rho\sin\varphi`}</M> Die Vorzeichen stimmen in allen vier Quadranten.</> },
        { ms: 5500, holdMs: 2500, caption: <>Zurück: <M p=".">{t`\rho^2 = x^2+y^2,\ \tan\varphi = y/x`}</M> <M>\varphi</M> und <M>{t`\varphi+180^\circ`}</M> haben denselben Tangens. Für <M>{t`x<0`}</M> addiert man deshalb <M>{t`180^\circ`}</M> zum <M p=".">\arctan</M></> },
        { ms: 8000, caption: <><b>Grenzfälle.</b> <M>{t`\varphi = 0`}</M> gibt <M>{t`(x,y) = (\rho, 0)`}</M> auf der <span className="nowrap"><M>x</M>-Achse</span>, <M>{t`\varphi = \pi/2`}</M> gibt <M>{t`(0, \rho)`}</M> auf der <span className="nowrap"><M>y</M>-Achse</span>.</> },
      ]}
    >
      {(step, u) => <AnimFigure build={cylScene} step={step} t={u} />}
    </StepPlayer>
  );
}

export function KugelHerleitung() {
  return (
    <StepPlayer
      label="Animation der Herleitung der sphärischen Koordinaten"
      steps={[
        { ms: 5000, holdMs: 3000, caption: <>In der senkrechten Ebene durch <M>M</M> bilden <M p=",">O</M> <M>M</M> und <M>{t`M_z`}</M> ein rechtwinkliges Dreieck: Hypotenuse <M p=",">r</M> Winkel <M>\theta</M> bei <M p=".">O</M></> },
        { ms: 10000, holdMs: 4000, caption: <><M>{t`z = r\cos\theta`}</M> längs der Achse, <M>{t`\rho = r\sin\theta`}</M> quer dazu. Für <M>{t`\theta > 90^\circ`}</M> ist <M p=".">{t`z<0`}</M></> },
        { ms: 9000, holdMs: 4000, caption: <>Von oben gesehen teilt sich <M>\rho</M> wie bei den Zylinderkoordinaten auf, jetzt mit dem Winkel <M p=":">\psi</M> <MD>{t`\begin{gathered} x = r\sin\theta\cos\psi, \\ y = r\sin\theta\sin\psi. \end{gathered}`}</MD></> },
        { ms: 7000, holdMs: 3000, caption: <>Kontrolle: <M>{t`x^2+y^2+z^2 = r^2`}</M> (zweimal Pythagoras).</> },
        { ms: 4500, caption: <>Zurück: <M p=",">{t`r = \sqrt{x^2+y^2+z^2}`}</M> <M p=".">{t`\theta = \arccos(z/r)`}</M> Den Winkel <M>\psi</M> findet man wie <M p=".">\varphi</M></> },
      ]}
    >
      {(step, u) => <AnimFigure build={sphScene} step={step} t={u} />}
    </StepPlayer>
  );
}

export function ZylinderBasisAnim() {
  return (
    <StepPlayer
      label="Animation: zylindrische Basis in M"
      steps={[
        { ms: 4500, caption: <>Durch <M>M</M> laufen drei Koordinatenlinien: die <span className="nowrap"><M>\rho</M>-Linie</span> (Strahl weg von der <span className="nowrap"><M>z</M>-Achse</span>), die <span className="nowrap"><M>\varphi</M>-Linie</span> (waagrechter Kreis) und die <span className="nowrap"><M>z</M>-Linie</span> (Senkrechte).</> },
        { ms: 2500, holdMs: 2500, caption: <>Die Basisvektoren sind die Einheitstangenten in <M p=",">M</M> in Richtung der wachsenden Koordinate. Sie stehen paarweise senkrecht.</> },
        { ms: 4500, holdMs: 2500, caption: <>Wandert <M>M</M> auf dem Kreis, drehen sich <M>{t`\v e_\rho`}</M> und <M>{t`\v e_\varphi`}</M> mit (grau: alte Lage), <M>{t`\v e_z`}</M> und <M>{t`\v e_x`}</M> bleiben gleich. Darum schreibt man <M p=".">{t`\v e_\rho(\varphi)`}</M></> },
        { ms: 4000, caption: <>Ortsvektor: <M p=".">{t`\v r = \rho\,\v e_\rho + z\,\v e_z`}</M> Der Winkel steckt in <M p=".">{t`\v e_\rho(\varphi)`}</M></> },
      ]}
    >
      {(step, u) => <CylBasisAnim step={step} t={u} />}
    </StepPlayer>
  );
}
