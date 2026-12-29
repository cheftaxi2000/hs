import type { Meta } from '../registry';

export const META: Meta[] = [
  {
    id: 'm-kraeftemittelpunkt', chapter: 7, kind: 'interaktiv',
    title: 'Der Kräftemittelpunkt',
    lead: 'Dreht man alle parallelen Kräfte um ihre Angriffspunkte, dreht sich die Resultierende mit. Ihre Wirkungslinie geht dabei immer durch denselben Punkt $S$.',
    look: ['Alle gemerkten Wirkungslinien schneiden sich in $S$.', 'Eine grössere Kraft zieht $S$ zu ihrem Angriffspunkt.', 'Die Lage von $S$ hängt nicht von der Richtung $\\theta$ ab. Die Punkte lassen sich ziehen.'],
    formula: '\\v r_S=\\dfrac{\\sum_i F_i\\,\\v r_i}{\\sum_i F_i}',
  },
  {
    id: 'm-ersatzkraft', chapter: 7, kind: 'interaktiv',
    title: 'Eine Streckenlast ersetzen',
    lead: 'Eine verteilte Last wirkt statisch wie eine einzige Kraft: Ihr Betrag ist die Fläche unter dem Lastdiagramm, ihre Wirkungslinie geht durch dessen Schwerpunkt.',
    look: ['Bei der Gleichlast liegt die Kraft in der Mitte.', 'Beim Dreieck liegt sie bei $\\tfrac23 L$ von der Spitze.', 'Ein Trapez darf man auch in Rechteck und Dreieck zerlegen.'],
    formula: 'R=\\int_0^L q(x)\\,\\mathrm{d}x,\\qquad x_S=\\dfrac{1}{R}\\int_0^L x\\,q(x)\\,\\mathrm{d}x',
  },
  {
    id: 'm-schwerpunkt-loch', chapter: 7, kind: 'interaktiv',
    title: 'Schwerpunkt einer Scheibe mit Loch',
    lead: 'Ein Loch rechnet man wie einen Teil mit negativer Fläche. Der Schwerpunkt weicht vom Loch weg.',
    look: ['$S$ liegt auf der Geraden durch die Mitte $O$ der Scheibe und die Mitte $S_2$ des Lochs, auf der anderen Seite von $O$.', 'Je grösser oder weiter aussen das Loch, desto weiter wandert $S$. Das Loch lässt sich ziehen.'],
    formula: 'x_S=\\dfrac{x_1A_1+x_2A_2}{A_1+A_2},\\qquad A_2<0',
  },
  {
    id: 'm-virtuelle-bewegung', chapter: 8, kind: 'interaktiv',
    title: 'Virtuelle Bewegungen am Klotz',
    lead: 'Ein Klotz ruht auf einer glatten schiefen Ebene, gehalten von der waagrechten Kraft $\\v F$. Jede gedachte (virtuelle) Bewegung bringt andere Kräfte ins Spiel und liefert genau eine Gleichung.',
    look: ['Längs der Ebene leistet $\\v N$ nichts: Es bleibt die Haltekraft.', 'Senkrecht zur Ebene kommt $\\v N$ ins Spiel.', 'Die Drehung um $S$ liefert den Angriffspunkt von $\\v N$. Die Verschiebungen sind übertrieben gezeichnet.'],
    formula: '\\tilde{\\mathcal P}=\\sum_i \\v F_i\\cdot\\tilde{\\v v}_i=0',
  },
  {
    id: 'm-hauptsatz-zwei-staebe', chapter: 8, kind: 'schritt',
    title: 'Gleichgewicht am Ganzen genügt nicht',
    lead: 'Die äusseren Kräfte an zwei gelenkig verbundenen Stäben heben sich auf, und trotzdem bewegt sich das System. Der Hauptsatz ist nur notwendig.',
    look: ['Die äusseren Kräfte liegen auf einer Geraden: Resultierende und Moment sind null.', 'Erst am einzelnen Stab zeigt sich das Kräftepaar.'],
    formula: '\\begin{gathered}\\v R^{(a)}=\\v 0,\\quad \\v M_O^{(a)}=\\v 0\\\\ \\text{für jeden starren Teil einzeln}\\end{gathered}',
  },
  {
    id: 'm-lagertypen', chapter: 9, kind: 'interaktiv',
    title: 'Was ein Lager verhindert',
    lead: 'Man versucht, den Träger am Lager zu bewegen. Wo das Lager dagegenhält, steht im Freischnitt eine Kraft oder ein Moment.',
    look: ['Jede verhinderte Bewegung entspricht genau einer Komponente.', 'Das Loslager kann nur drücken, die Pendelstütze auch ziehen.', 'Nur die Einspannung bringt ein Moment auf.'],
    formula: '\\begin{gathered}\\text{verhinderte Bewegung}\\\\ \\Updownarrow\\\\ \\text{Lagerkraftkomponente}\\end{gathered}',
  },
  {
    id: 'm-balken-lagerkraefte', chapter: 9, kind: 'interaktiv',
    title: 'Wandernde Last auf zwei Lagern',
    lead: 'Die Last lässt sich über den Balken ziehen. Die Lagerkräfte ändern sich linear mit ihrem Ort, und jenseits einer Grenze kippt der Balken.',
    look: ['Das Lager, das näher an der Last ist, trägt mehr.', 'Die Summe $A_y+B_y$ bleibt gleich.', 'Wird $A_y$ negativ, müsste das Auflager ziehen: Das kann es nicht.'],
    formula: '\\sum M_B=0:\\quad A_y=\\dfrac G4+F\\,\\dfrac{L-a}{L}',
  },
  {
    id: 'm-standfestigkeit', chapter: 9, kind: 'interaktiv',
    title: 'Standfestigkeit und Kippen',
    lead: 'Die Unterlage kann nur innerhalb der Standfläche drücken. Mit wachsender Seitenkraft wandert der Angriffspunkt $P$ der Normalkraft zur Kante.',
    look: ['$P$ liegt dort, wo die Wirkungslinie der Resultierenden aus $\\v G$ und $\\v K$ den Boden trifft.', 'Erreicht $P$ die Kante, kippt der Klotz. Reicht vorher die Reibung nicht, gleitet er.'],
    formula: 'x=\\dfrac{K\\,h}{G}\\le\\dfrac b2,\\qquad K\\le\\mu_0\\,G',
  },
  {
    id: 'm-dreigelenkbogen', chapter: 10, kind: 'schritt',
    title: 'Dreigelenkbogen zerlegen',
    lead: 'Am ganzen Bogen, dessen Eigengewicht vernachlässigt wird, fehlt eine Gleichung. Schneidet man ihn im Scheitelgelenk auf, lassen sich alle Kräfte berechnen.',
    look: ['Am Schnitt treten die Kräfte an beiden Teilen entgegengesetzt gleich auf.', 'Am unbelasteten Teil zeigt die Lagerkraft genau auf das Gelenk $C$.'],
    formula: '\\text{je Teil: }\\sum X=0,\\ \\sum Y=0,\\ \\sum M=0',
  },
  {
    id: 'm-stehleiter', chapter: 10, kind: 'interaktiv',
    title: 'Seilkraft in der Stehleiter',
    lead: 'Die Last sitzt im Gelenk, das Seil verbindet die Mitten der Holme, der Boden ist glatt und die Leiter gewichtslos. Das Prinzip der virtuellen Leistungen liefert die Seilkraft in einer einzigen Gleichung, ohne die Leiter zu zerlegen.',
    look: ['Beim Einsinken gibt die Last positive Leistung ab, die Seilkräfte negative.', 'Die Bodenkräfte stehen senkrecht auf der Geschwindigkeit der Füsse und leisten nichts.', 'Mit einem anderen $S$ ist die Summe nicht null.'],
    formula: '\\tilde{\\mathcal P}=(G\\sin\\beta-S\\cos\\beta)\\,L\\,\\dot{\\tilde\\beta}=0\\ \\Rightarrow\\ S=G\\tan\\beta',
  },
];
