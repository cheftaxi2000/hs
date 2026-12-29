/**
 * Die Schritt-Animationen der Gruppe mech-b (Kräfte, Leistung, Äquivalenz): Szenen aus der Figurenbibliothek,
 * Bildunterschriften neu und kurz gefasst. Formeln stehen zwischen $…$.
 */
import type { ReactNode } from 'react';
import { AnimFigure } from '../../viz/anim/AnimFigure';
import { StepPlayer, type AnimStep } from '../../viz/anim/StepPlayer';
import { reactionScene } from '../../viz/force/reactionScene';
import { resultantScene } from '../../viz/force/resultantScene';
import { freeScene } from '../../viz/force/k3FreeScene';
import { weightScene } from '../../viz/force/k4WeightScene';
import { lineScene } from '../../viz/force/k4LineScene';
import { whyScene } from '../../viz/force/k5WhyScene';
import { DeriveAnim, RefAnim } from '../../viz/force/K6Figures3D';
import { proofScene } from '../../viz/force/K7ProofScene';
import { LH, LW } from '../../viz/force/K7LadderScene';
import { ladderSolScene } from '../../viz/force/K7LadderSolScene';
import { SceneView } from '../../viz/force/K7Svg';
import { AxisProofFig, Cube39Fig, Cube43Fig, GroupMomentFig, HalfCircleAnimFig, ProofFig, TwoForcesFig, WaageFig } from '../../viz/statik/StatikFigures';
import { useLang } from '../../i18n';
import { Rich } from '../../Rich';
import '../../viz/force/force.css';
import '../../viz/force/k34.css';
import '../../viz/force/lp.css';
import '../../viz/force/K7.css';

const cap = (s: string): ReactNode => <Rich text={s} />;
/** [Dauer in ms, Bildunterschrift] */
const mk = (list: [number, string][], hold = 3200): AnimStep[] => list.map(([ms, s]) => ({ ms, holdMs: hold, caption: cap(s) }));

function Play({ label, steps, children }: { label: string; steps: [number, string][]; children: (s: number, t: number) => ReactNode }) {
  return <StepPlayer label={label} steps={mk(steps)}>{children}</StepPlayer>;
}
type Build = Parameters<typeof AnimFigure>[0]['build'];
const scene = (build: Build) => (s: number, t: number) => <AnimFigure build={build} step={s} t={t} />;

/* ------------------------------------------------------------------ Kapitel 4 */
export const Resultante = () => (
  <Play label="Fünf Kräfte am selben Punkt werden zur Resultierenden addiert" steps={[
    [3600, 'Fünf Kräfte $\\v F_1$ bis $\\v F_5$ greifen im selben Punkt $A$ an.'],
    [3600, 'Eine Kopie von $\\v F_2$ kommt an die Spitze von $\\v F_1$. Der gestrichelte Pfeil ab $A$ ist $\\v F_1+\\v F_2$.'],
    [3000, 'Kopie von $\\v F_3$ an die Spitze: Der Pfeil ab $A$ ist jetzt $\\v F_1+\\v F_2+\\v F_3$.'],
    [3000, 'Ebenso mit $\\v F_4$. Die Kette läuft zurück nach oben.'],
    [3600, 'Mit $\\v F_5$ ist die Kette vollständig. Der Pfeil von $A$ bis zu ihrem Ende ist die Resultierende $\\v R=(25;\\ 45)\\,\\mathrm{N}$.'],
    [3000, 'Ohne Hilfslinien: Die eine Kraft $\\{A\\,|\\,\\v R\\}$ ersetzt die fünf Kräfte $\\{A\\,|\\,\\v F_i\\}$.'],
  ]}>{scene(resultantScene)}</Play>
);

export const Reaktion = () => (
  <Play label="Actio und Reactio wirken auf zwei verschiedene Körper" steps={[
    [2800, 'Zwei Körper berühren sich in einem Punkt. $A_1$ drückt auf $A_2$ mit der Kraft $\\v F$. Sie greift an $A_2$ an.'],
    [2800, '$A_2$ drückt gleichzeitig zurück: $-\\v F$ greift an $A_1$ an, auf derselben Wirkungslinie, gleich gross und entgegengesetzt.'],
    [3400, 'Zieht man die Körper in Gedanken auseinander, sieht man: Auf $A_2$ wirkt $\\v F$, auf $A_1$ wirkt $-\\v F$. An einem einzelnen Körper heben sie sich nicht auf.'],
    [2800, 'Actio und Reactio: gleich gross, entgegengesetzt, gleiche Wirkungslinie, zwei verschiedene Körper.'],
  ]}>{scene(reactionScene)}</Play>
);

export const Freischneiden = () => (
  <Play label="Freischneiden eines Lastkörpers: innere und äussere Kräfte" steps={[
    [2200, 'Ein Lastkörper liegt auf einem Träger mit zwei Stützen. An ihm ziehen das Gewicht $\\v G$ und eine Kraft $\\v Z$.'],
    [2600, 'Die gestrichelte Linie ist die Systemgrenze: Was darin liegt, gehört zum System, alles andere nicht.'],
    [2600, 'Wir heben den Lastkörper ab. Was der Träger bisher getan hat, fehlt jetzt.'],
    [3200, 'Wir ersetzen den Träger durch Kräfte an den Berührpunkten: $\\v N_1,\\v N_2$ und $\\v R_1,\\v R_2$. Ihre Reaktionen (blass) wirken auf den Träger. Weil $\\v Z$ weiter oben zieht, ist $N_2$ grösser als $N_1$.'],
    [2800, 'Alle sechs Reaktionen greifen ausserhalb der Grenze an (Erde, Zugmittel, Träger). Die sechs Kräfte sind deshalb äussere Kräfte.'],
    [3800, 'Jetzt gehört auch der Träger dazu: $\\v N,\\v R$ und ihre Reaktionen werden innere Kräfte (grau). Neu von aussen: die Stützkräfte $\\v F_A,\\v F_B$.'],
  ]}>{scene(freeScene)}</Play>
);

export const Volumengewicht = () => (
  <Play label="Das Gewicht als Summe über alle Volumenelemente" steps={[
    [1500, 'Das Gewicht eines Körpers sitzt nicht in einem Punkt, sondern in jedem Stückchen davon.'],
    [2400, 'Ein Würfelchen $\\mathrm dV$ hat die Masse $\\rho\\,\\mathrm dV$. Die Erde zieht daran: $\\mathrm d\\v G=-\\rho g\\,\\mathrm dV\\,\\v e_z$.'],
    [2800, 'Jedes Würfelchen hat seinen eigenen Pfeil (hier ist der Körper unten dichter). Das Gewicht ist ihre Summe: $\\v G=-\\iiint_V\\rho g\\,\\mathrm dV\\,\\v e_z$.'],
    [3200, 'Ist der Körper homogen, steht $\\rho g$ vor dem Integral, und es bleibt das Volumen: $\\v G=-\\rho gV\\,\\v e_z$.'],
  ]}>{scene(weightScene)}</Play>
);

export const Streckenlast = () => (
  <Play label="Die Summe der Teilkräfte nähert sich dem Integral" steps={[
    [2200, 'Ein Balken trägt eine Last, die nach rechts zunimmt. Die Pfeile zeigen die Linienkraftdichte $q(x)$ in N/m.'],
    [2400, 'Zwei Stücke, je «Höhe in der Mitte mal Breite» $\\Delta F_i\\approx q(x_i)\\,\\Delta x$. Summe: $155\\,\\mathrm N$.'],
    [2200, 'Vier Stücke: Die Treppe folgt der Kurve besser. Summe: $158{,}75\\,\\mathrm N$.'],
    [2200, 'Acht Stücke: $159{,}69\\,\\mathrm N$.'],
    [2200, 'Sechzehn Stücke: $159{,}92\\,\\mathrm N$. Die Summe strebt gegen $160\\,\\mathrm N$.'],
    [3000, 'Im Grenzfall wird die Summe zum Integral, der Fläche unter $q(x)$: $R=\\int_0^L q\\,\\mathrm dx=160\\,\\mathrm N$.'],
  ]}>{scene(lineScene)}</Play>
);

/* ------------------------------------------------------------------ Kapitel 5 */
export const LeistungWarum = () => (
  <Play label="Warum die Leistung F mal v ist" steps={[
    [2500, 'Der Punkt $A$ bewegt sich mit $\\v v_A$, an ihm zieht die Kraft $\\v F$. Wie stark treibt sie ihn an?'],
    [3000, 'In der kurzen Zeit $\\mathrm dt$ legt $A$ das Stück $\\mathrm d\\v r=\\v v_A\\,\\mathrm dt$ zurück (gezeichnet mit $\\mathrm dt=0{,}5\\,\\mathrm s$).'],
    [3000, 'Nur der Anteil von $\\v F$ längs des Weges zählt: $|\\v F|\\cos\\alpha$. Der Anteil quer dazu treibt nicht an.'],
    [3000, 'Kraftanteil mal Weg ist die Rechtecksfläche: $\\v F\\cdot\\mathrm d\\v r$, die Arbeit auf diesem Stück.'],
    [3500, 'Geteilt durch $\\mathrm dt$ wird daraus Arbeit pro Zeit, die Leistung: $P=|\\v F|\\cos\\alpha\\,|\\v v_A|=\\v F\\cdot\\v v_A$.'],
  ]}>{scene(whyScene)}</Play>
);

const DERIVE = [
  'Eine Scheibe dreht sich um die senkrechte Achse $\\mu$. $\\v\\omega$ liegt auf der Achse, $O$ ist ein Punkt der Achse, $P$ ein Punkt der Scheibe.',
  '$P$ läuft auf einem Kreis. Seine Geschwindigkeit $\\v v_P=\\v\\omega\\times\\v{OP}$ liegt tangential am Kreis.',
  'In $P$ greift die Kraft $\\v F$ an. Es zählt nur ihr Anteil längs $\\v v_P$: $P=\\v F\\cdot\\v v_P=0{,}96\\,\\mathrm W$.',
  '$\\v\\omega$, $\\v{OP}$ und $\\v F$ spannen einen Spat (schiefen Quader) auf. Sein Volumen ist $V=(\\v\\omega\\times\\v{OP})\\cdot\\v F$.',
  'Derselbe Quader mit der Grundfläche aus $\\v{OP}$ und $\\v F$: $V=\\v\\omega\\cdot(\\v{OP}\\times\\v F)$.',
  'Der neue Vektor $\\v M_O=\\v{OP}\\times\\v F$ heisst Moment. Nur sein Anteil längs der Achse zählt: $P=\\v\\omega\\cdot\\v M_O=\\omega M_z$.',
].map(cap);
const DERIVE_MS = [2500, 3000, 3500, 4500, 4500, 4500];
export const MomentEntsteht = () => (
  <StepPlayer label="Aus der Leistung entsteht das Moment" steps={DERIVE.map((caption, i) => ({ ms: DERIVE_MS[i], holdMs: 3500, caption }))}>
    {(s, t) => <DeriveAnim step={s} t={t} captions={DERIVE} />}
  </StepPlayer>
);

const REF = [
  'Zwei Bezugspunkte $O$ und $O\'$ liegen auf der Achse. Sie liefern zwei verschiedene Momente $\\v M_O$ und $\\v M_{O\'}$.',
  'Der Weg von $O\'$ zu $P$ führt über $O$: $\\v{O\'P}=\\v{O\'O}+\\v{OP}$.',
  'Mit $\\times\\,\\v F$ wird daraus $\\v M_{O\'}=\\v M_O+\\v{O\'O}\\times\\v F$. Die drei Pfeile bilden ein Dreieck.',
  'Der Zusatz $\\v{O\'O}\\times\\v F$ steht senkrecht auf der Achse, also auch senkrecht auf $\\v\\omega$. Er leistet nichts.',
  'Beide Momente haben denselben Anteil längs der Achse: $M_z=M_z\'$. Die Leistung $P=\\omega M_z$ ist dieselbe.',
].map(cap);
const REF_MS = [3500, 3500, 4500, 3500, 3500];
export const Bezugspunkt = () => (
  <StepPlayer label="Die Leistung hängt nicht vom Bezugspunkt auf der Achse ab" steps={REF.map((caption, i) => ({ ms: REF_MS[i], holdMs: 3500, caption }))}>
    {(s, t) => <RefAnim step={s} t={t} captions={REF} />}
  </StepPlayer>
);

export const Gesamtleistung = () => (
  <Play label="Die Gesamtleistung ist R mal v plus M mal omega" steps={[
    [3500, 'Eine Platte mit zwei Kräften $\\v F_1$, $\\v F_2$. Bekannt sind in $B$ die Geschwindigkeit $\\v v_B$ und die Drehung $\\v\\omega$ (aus dem Bild heraus).'],
    [4000, 'Jeder Angriffspunkt hat $\\v v_i=\\v v_B+\\v\\omega\\times\\v{BA}_i$: Verschiebung plus Drehung.'],
    [4000, 'Jede Kraft leistet $P_i=\\v F_i\\cdot\\v v_i$. Rechts liegen die beiden Balken übereinander: $P=P_1+P_2$.'],
    [4500, 'Setzt man $\\v v_i$ ein, zerfällt jeder Balken in einen Verschiebungsteil (rosa) und einen Drehteil (violett).'],
    [4500, 'Die rosa Stücke haben alle dasselbe $\\v v_B$. Zusammen: $(\\v F_1+\\v F_2)\\cdot\\v v_B=\\v R\\cdot\\v v_B$.'],
    [5000, 'Für die violetten Stücke gilt $\\v F_i\\cdot(\\v\\omega\\times\\v{BA}_i)=\\v\\omega\\cdot(\\v{BA}_i\\times\\v F_i)$. Zusammen: $\\v M_B\\cdot\\v\\omega$.'],
    [4000, 'Zwei Produkte genügen: $P=\\v R\\cdot\\v v_B+\\v M_B\\cdot\\v\\omega$, hier $5{,}5\\,\\mathrm W$.'],
  ]}>{scene(proofScene)}</Play>
);

export function Leiter() {
  const lang = useLang();
  return (
    <Play label="Leiter: die Gesamtleistung auf zwei Wegen" steps={[
      [3000, 'Eine Leiter mit den Kräften $\\v F_B$ (Gewicht $G$) und $\\v F_C$ (Zug $W$). Bekannt: $\\v v_A$ und $\\omega$. Gesucht: die Gesamtleistung $P$.'],
      [4500, 'Grundgleichung: $\\v v_C$ und $\\v v_B$ sind $\\v v_A$ (rosa) plus Drehanteil (violett).'],
      [4500, 'Weg I, Kraft für Kraft: $P_B=-28{,}3\\,\\mathrm W$ und $P_C=4{,}4\\,\\mathrm W$.'],
      [4500, 'Weg II: Beide Kräfte zu $\\v R$ addieren und ihre Momente um $A$ zu $\\v M_A$.'],
      [3500, '$\\v R\\cdot\\v v_A=-10{,}6\\,\\mathrm W$ und $\\v M_A\\cdot\\v\\omega=-13{,}3\\,\\mathrm W$.'],
      [3500, 'Beide Wege ergeben $P=-23{,}9\\,\\mathrm W$. Negativ heisst: Die Kräfte bremsen die Bewegung.'],
    ]}>{(s, t) => <SceneView scene={ladderSolScene(s, t, lang)} W={LW} H={LH} className="wide" label="Leiter, Lösung in sechs Schritten" />}</Play>
  );
}

/* ------------------------------------------------------------------ Kapitel 6 */
export const Testbewegungen = () => (
  <Play label="Äquivalenz: zwei Testbewegungen" steps={[
    [600, 'Oben eine Kräftegruppe, unten ihre Resultierende in $O$ und ein Kräftepaar mit demselben Moment. Sind beide gleichwertig?'],
    [1200, 'Test 1, reines Schieben ($\\v\\omega=\\v 0$): Die Leistung ist $\\v v_O\\cdot\\v R$. Gleich für jedes $\\v v_O$ nur, wenn $\\v R=\\v R^*$.'],
    [1200, 'Test 2, reines Drehen um $O$ ($\\v v_O=\\v 0$): Die Leistung ist $\\v\\omega\\cdot\\v M_O$. Gleich für jedes $\\v\\omega$ nur, wenn $\\v M_O=\\v M_O^*$.'],
    [700, 'Jede Starrkörperbewegung ist Schieben plus Drehen. Gleiche Resultierende und gleiches Moment genügen also.'],
  ]}>{(s, t) => <ProofFig step={s} t={t} />}</Play>
);

export const Halbkreis = () => (
  <Play label="Resultierende einer Last auf einem Halbkreis" steps={[
    [600, 'Eine Linienlast $q$ (Kraft pro Länge) drückt überall zum Mittelpunkt $M$.'],
    [1200, 'Ein Stück beim Winkel $\\varphi$ trägt $\\mathrm d\\v F$ mit den Anteilen $\\mathrm dF\\cos\\varphi$ ($x$) und $\\mathrm dF\\sin\\varphi$ ($y$).'],
    [1300, 'Zu jedem Stück rechts gibt es ein gespiegeltes links. Die $x$-Anteile heben sich auf: $R_x=0$.'],
    [1300, 'Die $y$-Anteile zeigen alle nach unten und addieren sich: $R_y=-2qr$.'],
    [900, 'Ergebnis: $\\v R=-2qr\\,\\v e_y$, so gross wie die Last auf der geraden Strecke $2r$.'],
  ]}>{(s, t) => <HalfCircleAnimFig step={s} t={t} />}</Play>
);

export const Wuerfelmoment = () => (
  <Play label="Moment einer Kraft am Würfel" steps={[
    [600, 'Die Kraft $\\v F$ greift in $A$ an und zeigt in $y$-Richtung, entlang der Kante durch $B$.'],
    [1200, 'Mit $\\v{OA}=(L,L,0)$ ist $\\v M_O=\\v{OA}\\times\\v F=(0,0,LF)$, senkrecht nach oben.'],
    [1200, 'Mit $\\v{OB}=(L,0,0)$ kommt dasselbe heraus, denn $B$ liegt auf der Wirkungslinie.'],
  ]}>{(s, t) => <Cube39Fig step={s} t={t} />}</Play>
);

export const Achsmomentbeweis = () => (
  <Play label="Moment um eine Achse hängt nicht vom Achsenpunkt ab" steps={[
    [600, 'Achse $\\gamma$ mit Punkt $B$, Kraft $\\v F$ in $A$. Wie stark dreht $\\v F$ um die Achse?'],
    [1200, '$B\'$ ist der Achsenpunkt auf der Höhe von $A$. Zerlege $\\v{AB}=\\v{AB\'}+\\v{B\'B}$.'],
    [900, '$\\v{B\'B}$ liegt auf der Achse und liefert keinen Anteil längs der Achse. Wo $B$ sitzt, ist also egal.'],
    [1200, '$\\v F$ zerfällt in $\\v F_\\gamma$ (längs) und $\\v F^\\perp$ (quer). Nur der Queranteil dreht um die Achse.'],
    [1200, 'In der Querebene bleibt ein ebenes Moment: $|M_\\gamma|=|\\v F^\\perp|\\,a$ mit dem Abstand $a$ von der Achse.'],
  ]}>{(s, t) => <AxisProofFig step={s} t={t} />}</Play>
);

export const Bezugswechsel = () => (
  <Play label="Moment einer Kräftegruppe: Wechsel des Bezugspunkts" steps={[
    [600, 'Drei Kräfte. Ihr Moment um $P$ ist die Summe $\\sum\\v{PA}_i\\times\\v F_i$.'],
    [1300, 'Jeder Weg führt über $O$: $\\v{PA}_i=\\v{PO}+\\v{OA}_i$. Das Stück $\\v{PO}$ ist für alle gleich.'],
    [1200, 'Die Teile mit $\\v{PO}$ ergeben $\\v{PO}\\times\\v R$, als ob $\\v R$ in $O$ angriffe. Die übrigen ergeben $\\v M_O$.'],
    [700, 'Also $\\v M_P=\\v M_O+\\v R\\times\\v{OP}$. Die Zahlen oben rechts bestätigen es.'],
  ]}>{(s, t) => <GroupMomentFig step={s} t={t} />}</Play>
);

export const ZweiKraefte = () => (
  <Play label="Zwei Kräfte in einer Ebene werden zu einer Einzelkraft" steps={[
    [600, 'Zwei nicht parallele Kräfte in einer Ebene. Ihre Wirkungslinien schneiden sich in $S$.'],
    [1500, 'Jede Kraft gleitet auf ihrer Wirkungslinie nach $S$. Am starren Körper ändert das nichts.'],
    [1200, 'In $S$ haben beide denselben Angriffspunkt: Parallelogramm, $\\v R=\\v F_1+\\v F_2$.'],
    [1300, '$\\v R$ darf auf seiner eigenen Wirkungslinie weitergleiten. Aus zwei Kräften ist eine geworden.'],
  ]}>{(s, t) => <TwoForcesFig step={s} t={t} />}</Play>
);

export const Wuerfelgleichgewicht = () => (
  <Play label="Würfel mit vier Kräften: Gleichgewicht prüfen" steps={[
    [600, 'Vier Kräfte greifen in $A,B,C,D$ an. $\\v F_D$ ist $\\sqrt3$-mal so lang wie die anderen.'],
    [900, 'In jeder Richtung steht ein $+F$ gegen ein $-F$: $\\v R=\\v 0$.'],
    [1200, 'Momente um $A$: die Hebel $\\v{AC},\\v{AB},\\v{AD}$ (grau) und die drei Momente.'],
    [800, 'Ihre Summe ist $\\v 0$. Beide Bedingungen sind erfüllt, die Gruppe ist im Gleichgewicht.'],
  ]}>{(s, t) => <Cube43Fig step={s} t={t} />}</Play>
);

export const Waage = () => (
  <Play label="Waage freischneiden und Gleichgewicht ansetzen" steps={[
    [600, 'Eine Waage mit zwei Lasten, gelagert in $A$.'],
    [1200, 'Freischneiden: Das Lager wird durch $A_x,A_y,A_z$ ersetzt. In $x$ und $z$ wirkt sonst nichts, also $A_x=A_z=0$.'],
    [900, 'Kräfte in $y$: $A_y=F_1+F_2$. Das Lager trägt beide Lasten.'],
    [900, 'Momente um $A$: $F_1a_1=F_2a_2$, also $a_2=a_1F_1/F_2$.'],
  ]}>{(s, t) => <WaageFig step={s} t={t} />}</Play>
);
