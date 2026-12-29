import { M } from '../../components/Tex';
import { StepPlayer, type AnimStep } from '../../viz/anim/StepPlayer';
import { KNOTEN_H, knotenScene } from './knotenScene';
import { MdFig } from './MdFig';

const t = String.raw;

const STEPS: AnimStep[] = [
  { ms: 1600, caption: <>Zuerst die Lagerkräfte am ganzen Fachwerk. Die Momentenbedingung um <M>A</M> gibt <M p=".">{t`B_y=\tfrac F2`}</M> Aus Symmetrie ist auch <M p=".">{t`A_y=\tfrac F2`}</M></> },
  { ms: 2200, holdMs: 2600, caption: <>Knoten <M>A</M> freischneiden. Nur zwei Stabkräfte sind unbekannt. Beide werden als Zug angesetzt, also vom Knoten weg.</> },
  { ms: 2600, holdMs: 3200, caption: <>Das Krafteck muss sich schliessen: <M p=".">{t`S_1=-\tfrac{F}{\sqrt2}`}</M> Das Minus heisst Druck, der Pfeil dreht um. <M p=".">{t`S_2=\tfrac F2`}</M></> },
  { ms: 2200, holdMs: 2600, caption: <>Knoten <M p=".">D</M> <M>{t`S_1`}</M> ist jetzt bekannt: Der Druckstab drückt auf den Knoten. Neu unbekannt sind nur <M>{t`S_3`}</M> und <M p=".">{t`S_6`}</M></> },
  { ms: 2600, holdMs: 3200, caption: <>Wieder schliesst sich das Krafteck: <M>{t`S_3=\tfrac{F}{\sqrt2}`}</M> ist Zug, <M>{t`S_6=-F`}</M> ist Druck.</> },
  { ms: 3000, holdMs: 3200, caption: <>Wegen der Symmetrie ist <M p=",">{t`S_4=S_3`}</M> <M p=".">{t`S_5=S_2`}</M> Knoten <M>C</M> ist die Kontrolle: Die fünf Kräfte bilden ein geschlossenes Vieleck.</> },
  { ms: 1800, caption: <>Ergebnis: Obergurt und äussere Diagonalen sind gedrückt, Untergurt und innere Diagonalen gezogen. Wie bei einem durchgebogenen Balken: oben Druck, unten Zug.</> },
];

export function Knoten() {
  return (
    <div className="md-step">
      <StepPlayer steps={STEPS} label="Knotengleichgewicht am Fachwerk mit sieben Stäben">
        {(step, tt) => <MdFig scene={knotenScene(step, tt)} h={KNOTEN_H} />}
      </StepPlayer>
    </div>
  );
}
