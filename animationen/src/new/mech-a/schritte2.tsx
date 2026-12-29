/* Schritt-Animationen, Bildunterschriften für die Galerie überarbeitet (Figuren aus src/viz). */
import { M } from '../../components/Tex';
import { StepPlayer } from '../../viz/anim/StepPlayer';
import { velScene } from '../../viz/anim/velScene';
import { AnimFigure } from '../../viz/anim/AnimFigure';
import { erhoScene } from '../../viz/anim/erhoScene';
import { CircleAnim } from '../../viz/anim/CircleAnim';

const t = String.raw;

export function GeschwindigkeitHerleitung() {
  return (
    <StepPlayer
      label="Animation: vom Differenzenquotienten zum Geschwindigkeitsvektor"
      steps={[
        { ms: 4500, caption: <>Der Punkt fährt auf der grauen <b>Bahnkurve</b>. <M>{t`\v r(t)`}</M> zeigt von <M>O</M> zu seiner Lage <M p=".">M</M> Türkis die zurückgelegte Weglänge <M p=".">{t`s(t)`}</M></> },
        { ms: 3000, holdMs: 3000, caption: <>Kurz darauf, zur Zeit <M p=",">{t`t+\Delta t`}</M> ist er weiter (Kreis). Der blaue Pfeil <M>{t`\Delta\v r = \v r(t+\Delta t) - \v r(t)`}</M> ist die Sehne, <M>{t`\Delta s`}</M> das gebogene Kurvenstück.</> },
        { ms: 7000, holdMs: 3000, caption: <>Nun <M p=":">{t`\Delta t \to 0`}</M> Die Sehne legt sich an die Kurve, <M p=".">{t`|\Delta\v r|/\Delta s \to 1`}</M> Der rote Pfeil <M>{t`\Delta\v r/\Delta t`}</M> wird zur Geschwindigkeit <M p=".">{t`\dot{\v r}`}</M></> },
        { ms: 3500, caption: <>Ergebnis: <M p=".">{t`\v v = \dot{\v r} = \dot s\,\v\tau`}</M> Der Einheitsvektor <M>{t`\v\tau`}</M> (schwarz) sagt, <b>wohin</b>, die Zahl <M>{t`\dot s`}</M> sagt, <b>wie schnell</b>.</> },
      ]}
    >
      {(step, u) => <AnimFigure build={velScene} step={step} t={u} />}
    </StepPlayer>
  );
}

export function ERhoAbleitung() {
  return (
    <StepPlayer
      label="Animation: Ableitung von e_rho"
      steps={[
        { ms: 4000, holdMs: 2500, caption: <>Von oben gesehen: <M>{t`\v e_\rho`}</M> zeigt von der Achse weg und hat Länge 1. Seine Schatten auf die Achsen sind <M>{t`\cos\varphi`}</M> und <M p=":">{t`\sin\varphi`}</M> <M p=".">{t`\v e_\rho = \cos\varphi\,\v e_x + \sin\varphi\,\v e_y`}</M></> },
        { ms: 4000, holdMs: 2500, caption: <><M>{t`\v e_\varphi`}</M> ist <M p=",">{t`\v e_\rho`}</M> um <M>{t`90^\circ`}</M> gegen den Uhrzeigersinn gedreht. Aus den Schatten <M>{t`(\cos, \sin)`}</M> wird <M p=".">{t`(-\sin, \cos)`}</M></> },
        { ms: 4500, holdMs: 2500, caption: <><M>M</M> dreht um <M>{t`\Delta\varphi`}</M> weiter, <M>{t`\v e_\rho`}</M> um denselben Winkel. <M>{t`\Delta\v e_\rho`}</M> (blau) verbindet die beiden Spitzen.</> },
        { ms: 6500, holdMs: 2500, caption: <>Nun <M p=":">{t`\Delta\varphi \to 0`}</M> <M>{t`\Delta\v e_\rho`}</M> zeigt in Richtung <M>{t`\v e_\varphi`}</M> und ist so lang wie der Bogen <M p=".">{t`\Delta\varphi`}</M> Also <M p=".">{t`\dd\v e_\rho/\dd\varphi = \v e_\varphi`}</M></> },
        { ms: 4000, caption: <>Mit der Zeit ändert sich <M>\varphi</M> mit der Rate <M p=".">{t`\dot\varphi`}</M> Darum ist <M>{t`\dot{\v e}_\rho = \dot\varphi\,\v e_\varphi`}</M> (roter Pfeil an der Spitze).</> },
      ]}
    >
      {(step, u) => <AnimFigure build={erhoScene} step={step} t={u} />}
    </StepPlayer>
  );
}

export function KreisbewegungAnim() {
  return (
    <StepPlayer
      label="Animation: Kreisbewegung und v = ω × r"
      steps={[
        { ms: 4500, caption: <><M>M</M> fährt auf einem Kreis um die <span className="nowrap"><M>z</M>-Achse</span>. Es ändert sich nur der Winkel <M p=".">\varphi</M></> },
        { ms: 3500, holdMs: 2500, caption: <>In <M>M</M> die Basis <M p=".">{t`\v e_\rho, \v e_\varphi, \v e_z`}</M> Die Geschwindigkeit ist <M p=",">{t`\v v = R\dot\varphi\,\v e_\varphi`}</M> tangential zum Kreis (rot).</> },
        { ms: 3500, holdMs: 2500, caption: <>Auf der Achse der Pfeil <M p=".">{t`\v\omega = \dot\varphi\,\v e_z`}</M> Rechte-Hand-Regel: Daumen längs <M p=",">{t`\v\omega`}</M> die Finger zeigen den Drehsinn.</> },
        { ms: 3500, holdMs: 2500, caption: <>Erstens: <M p=".">{t`\v e_\varphi = \v e_z\times\v e_\rho`}</M> Das ist <M p=",">{t`\v e_\rho`}</M> um <M>{t`\v e_z`}</M> eine Vierteldrehung weitergedreht (Rechtssystem).</> },
        { ms: 4000, holdMs: 2500, caption: <>Zweitens: Der Ortsvektor (schwarz) ist <M>{t`\v r = z_0\,\v e_z + R\,\v e_\rho`}</M> (grün und türkis). Also <M p=".">{t`R\,\v e_\rho = \v r - z_0\,\v e_z`}</M></> },
        { ms: 3500, caption: <>Einsetzen: <M p=".">{t`\v v = \dot\varphi\,\v e_z\times(\v r - z_0\,\v e_z)`}</M> Der Term mit <M>{t`z_0`}</M> fällt weg, denn er ist parallel zu <M p=".">{t`\v\omega`}</M> Also <M p=".">{t`\v v = \v\omega\times\v r`}</M></> },
      ]}
    >
      {(step, u) => <CircleAnim step={step} t={u} />}
    </StepPlayer>
  );
}
