import type { Meta } from '../registry';

/** Analysis, Wochen 1 bis 7. Figuren in ana-a.figs.tsx. */
export const META: Meta[] = [
  /* Woche 1 */
  {
    id: 'a-epsilon-streifen', chapter: 1, kind: 'interaktiv', title: 'Folgen: beschränkt und konvergent',
    lead: 'Die Punkte sind die Glieder einer Folge, um sie herum liegt ein waagerechter Streifen. Beschränkt heisst: Ein Streifen fasst alle Glieder. Konvergent heisst: Jeder noch so schmale Streifen um $L$ fasst ab einer Stelle alle.',
    look: ['Mache $\\varepsilon$ kleiner: Die Stelle $N$, ab der alle Glieder im Streifen liegen, rückt nach rechts.', 'Bei der springenden Folge gibt es für kleines $\\varepsilon$ kein solches $N$: Sie ist beschränkt, aber nicht konvergent.'],
    formula: '\\forall\\varepsilon>0\\;\\exists N\\;\\forall n\\ge N:\\ |a_n-L|<\\varepsilon',
  },
  {
    id: 'a-monoton-beschraenkt', chapter: 1, kind: 'schritt', title: 'Monoton und beschränkt',
    lead: 'Eine wachsende Folge, die nie über eine Schranke steigt, konvergiert. Die Animation zeigt: Ihr Grenzwert ist die kleinste obere Schranke $S$.',
    look: ['Jede Linie unterhalb von $S$ wird früher oder später von einem Glied durchstossen.', 'Weil die Folge wächst, bleiben nach diesem Glied alle weiteren zwischen der Linie und $S$.'],
    formula: 'a_n\\le a_{n+1}\\le M\\ \\Rightarrow\\ a_n\\to S=\\sup_n a_n',
  },
  {
    id: 'a-geometrische-reihe', chapter: 1, kind: 'schritt', title: 'Geometrische Reihe',
    lead: 'Ein Balken der Länge 6 wird mit $3$, $\\tfrac32$, $\\tfrac34$, … gefüllt. Unendlich viele Glieder können eine endliche Summe haben.',
    look: ['Jedes Glied füllt genau die Hälfte der verbleibenden Lücke.', 'Die Lücke geht gegen $0$, die Summe geht nie über $6$.'],
    formula: '\\sum_{k=0}^{\\infty} a q^k=\\frac{a}{1-q}\\quad(|q|<1)',
  },
  {
    id: 'a-harmonische-reihe', chapter: 1, kind: 'schritt', title: 'Harmonische Reihe',
    lead: 'Die Glieder $\\tfrac1k$ werden immer kleiner, trotzdem wächst ihre Summe über jede Grenze. Man sieht es, wenn man die Säulen in Gruppen zusammenfasst.',
    look: ['Jede Gruppe ist doppelt so lang wie die vorige.', 'Jede Gruppe liefert mindestens $\\tfrac12$.'],
    formula: '\\sum_{k=1}^{2^m}\\frac1k\\ \\ge\\ 1+\\frac m2',
  },

  /* Woche 2 */
  {
    id: 'a-sinx-durch-x', chapter: 2, kind: 'schritt', title: 'Warum $\\frac{\\sin x}{x}$ gegen $1$ geht',
    lead: 'Am Einheitskreis liegen zwei Dreiecke und ein Kreissektor ineinander. Ihr Flächenvergleich klemmt den Quotienten ein.',
    look: ['$x$ ist der Winkel im Bogenmass, also die Länge des Bogens.', 'Die drei Flächen sind $\\tfrac12\\sin x$, $\\tfrac12 x$ und $\\tfrac12\\tan x$.', 'Gezeigt ist $x>0$. Weil $\\frac{\\sin x}{x}$ gerade ist, gilt dasselbe für $x<0$.'],
    formula: '\\lim_{x\\to0}\\frac{\\sin x}{x}=1',
  },
  {
    id: 'a-grenzwert-links-rechts', chapter: 2, kind: 'interaktiv', title: 'Grenzwert von links und rechts',
    lead: 'Zwei Punkte laufen von beiden Seiten auf die Stelle $a$ zu. So unterscheidet man stetig, Loch, Sprung und Pol.',
    look: ['Der Grenzwert existiert nur, wenn beide Seiten dieselbe Höhe ansteuern.', 'Ob und wo $f(a)$ liegt, ändert am Grenzwert nichts. Für Stetigkeit muss beides übereinstimmen.'],
    formula: '\\begin{gathered}f\\text{ stetig in }a\\iff\\\\ \\lim_{x\\to a^-}f(x)=\\lim_{x\\to a^+}f(x)=f(a)\\end{gathered}',
  },

  /* Woche 3 */
  {
    id: 'a-zwischenwertsatz', chapter: 3, kind: 'interaktiv', title: 'Zwischenwertsatz',
    lead: 'Eine waagerechte Linie auf der Höhe $m$ liegt zwischen $f(a)$ und $f(b)$. Ein stetiger Graph kommt nicht an ihr vorbei.',
    look: ['Es kann mehrere Treffer geben; der Satz garantiert mindestens einen.', 'Mit einem Sprung kann der Graph die Linie überspringen: Stetigkeit ist nötig.'],
    formula: '\\begin{gathered}f\\text{ stetig auf }[a,b],\\ m\\text{ zwischen }f(a)\\text{ und }f(b)\\\\ \\Rightarrow\\ \\exists c\\in[a,b]:\\ f(c)=m\\end{gathered}',
  },
  {
    id: 'a-bisektion', chapter: 3, kind: 'schritt', title: 'Nullstellen durch Halbieren',
    lead: 'Wechselt eine stetige Funktion das Vorzeichen, halbiert man das Intervall und behält die Hälfte mit dem Wechsel. So wird aus dem Zwischenwertsatz ein Rechenverfahren.',
    look: ['An den Enden des behaltenen Intervalls haben die Werte immer verschiedene Vorzeichen.', 'Das Bild wird mitvergrössert, das Intervall halbiert sich bei jedem Schritt.'],
    formula: 'b_n-a_n=\\frac{b-a}{2^n}',
  },
  {
    id: 'a-transformationen', chapter: 3, kind: 'interaktiv', title: 'Graphen verschieben und strecken',
    lead: 'Vier Zahlen verschieben, strecken und spiegeln den Graphen eines Polynoms $p$ (gestrichelt). Zahlen ausserhalb von $p$ wirken senkrecht, Zahlen im Argument waagerecht.',
    look: ['Im Argument wirkt alles umgekehrt: $p(x+2)$ schiebt den Graphen nach links.', 'Ein negatives $d$ spiegelt an der $x$-Achse, ein negatives $c$ an der $y$-Achse.'],
    formula: 'g(x)=d\\cdot p\\big(c\\,(x-a)\\big)+b',
  },
  {
    id: 'a-umkehrfunktion', chapter: 3, kind: 'schritt', title: 'Umkehrfunktion als Spiegelbild',
    lead: 'Die Umkehrfunktion einer bijektiven Funktion vertauscht Eingabe und Ausgabe. Im Bild ist das eine Spiegelung an der Geraden $y=x$.',
    look: ['Jeder Punkt $(a;\\,b)$ wandert nach $(b;\\,a)$.', 'Definitionsbereich und Wertebereich tauschen die Rollen.'],
    formula: 'f(a)=b\\iff f^{-1}(b)=a',
  },
  {
    id: 'a-injektiv-surjektiv', chapter: 3, kind: 'interaktiv', title: 'Injektiv, surjektiv, bijektiv',
    lead: 'Verschiebe eine waagerechte Linie und zähle die Schnittpunkte mit dem Graphen. Die Anzahl entscheidet, ob die Funktion umkehrbar ist.',
    look: ['Nie zwei Treffer: injektiv.', 'Für jede Höhe im Zielbereich mindestens ein Treffer: surjektiv.'],
    formula: '\\text{bijektiv}\\iff \\forall y\\in Z\\;\\exists!\\,x\\in D:\\ f(x)=y',
  },
  {
    id: 'a-asymptoten', chapter: 3, kind: 'interaktiv', title: 'Asymptoten: der Abstand verschwindet',
    lead: 'Oben Funktion und Asymptote, unten ihr senkrechter Abstand. Eine Asymptote ist eine Kurve, zu der dieser Abstand für grosse $|x|$ gegen null geht.',
    look: ['Die türkise Strecke wird nach aussen immer kürzer.', 'Die Asymptote muss keine Gerade sein.', 'Die senkrechte Gerade an der Polstelle ist eine andere Art: eine vertikale Asymptote.'],
    formula: '\\lim_{x\\to\\pm\\infty}\\big(f(x)-g(x)\\big)=0',
  },

  /* Woche 4 */
  {
    id: 'a-sekante-tangente', chapter: 4, kind: 'schritt', title: 'Von der Sekante zur Tangente',
    lead: 'Ein zweiter Punkt $Q$ rückt auf der Parabel an $P$ heran. Die Steigung der Sekante nähert sich dabei der Ableitung.',
    look: ['Das Steigungsdreieck wird winzig, das Verhältnis $\\Delta y/\\Delta x$ aber nicht.', 'Die Sekantensteigung ist hier genau $2+h$.'],
    formula: "f'(x_0)=\\lim_{h\\to0}\\frac{f(x_0+h)-f(x_0)}{h}",
  },
  {
    id: 'a-tangente-zoom', chapter: 4, kind: 'interaktiv', title: 'Unter der Lupe wird die Kurve gerade',
    lead: 'Vergrössert man den Graphen an einer Stelle immer stärker, ist er von seiner Tangente nicht mehr zu unterscheiden. Darum darf man nahe an $x_0$ linear rechnen.',
    look: ['Die Tangente ist bei jeder Vergrösserung dieselbe Gerade; die Kurve schmiegt sich an sie an.', 'Die grösste Lücke zwischen Kurve und Tangente schrumpft schneller als der Bildausschnitt.'],
    formula: "f(x)\\approx f(x_0)+f'(x_0)\\,(x-x_0)",
  },
  {
    id: 'a-produktregel', chapter: 4, kind: 'interaktiv', title: 'Produktregel als Rechteck',
    lead: 'Das Produkt $u\\,v$ ist die Fläche eines Rechtecks. Wachsen beide Seiten, kommen zwei Streifen und ein kleines Eckstück dazu.',
    look: ['Die beiden Streifen werden proportional zu $h$ kleiner.', 'Das Eckstück ist von der Grösse $h^2$ und fällt im Grenzwert weg.'],
    formula: "(uv)'=u'v+uv'",
  },
  {
    id: 'a-kettenregel', chapter: 4, kind: 'interaktiv', title: 'Kettenregel als zwei Streckungen',
    lead: 'Ein kleines Stück $\\Delta x$ wird zuerst durch $u=x^2$ und dann durch $y=u^2$ gestreckt. Die beiden Streckfaktoren multiplizieren sich.',
    look: ['Der erste Faktor strebt gegen $2x=2$, der zweite gegen $2u=2$.', 'Zusammen wird daraus $4$, die Ableitung von $x^4$ bei $x=1$.'],
    formula: '\\frac{\\dd y}{\\dd x}=\\frac{\\dd y}{\\dd u}\\cdot\\frac{\\dd u}{\\dd x}',
  },

  /* Woche 5 */
  {
    id: 'a-mittelwertsatz', chapter: 5, kind: 'schritt', title: 'Mittelwertsatz',
    lead: 'Eine zur Sekante parallele Gerade wird verschoben, bis sie den Graphen nur noch berührt. An dieser Stelle ist die momentane Steigung gleich der mittleren.',
    look: ['Die Gerade bleibt beim Verschieben immer parallel zur Sekante.', 'Die beiden Schnittpunkte wachsen zu einem Berührpunkt zusammen.', 'Dass $c$ genau in der Mitte liegt, ist eine Besonderheit der Parabel.'],
    formula: "\\begin{gathered}f\\text{ stetig auf }[a,b],\\text{ differenzierbar auf }(a,b)\\\\ \\Rightarrow\\ \\exists c\\in(a,b):\\ f'(c)=\\dfrac{f(b)-f(a)}{b-a}\\end{gathered}",
  },
  {
    id: 'a-komplexe-zahlen', chapter: 5, kind: 'interaktiv', title: 'Komplexe Zahlen in der Ebene',
    lead: 'Eine komplexe Zahl ist ein Punkt, gleichbedeutend ein Pfeil vom Ursprung. Konjugieren, Addieren und Subtrahieren werden damit zu Geometrie.',
    look: ['$\\bar z$ ist das Spiegelbild von $z$ an der reellen Achse.', 'Addieren heisst Pfeile aneinanderhängen.'],
    formula: 'z=x+iy,\\quad |z|=\\sqrt{x^2+y^2}',
  },

  /* Woche 6 */
  {
    id: 'a-komplexe-multiplikation', chapter: 6, kind: 'schritt', title: 'Multiplizieren heisst drehen und strecken',
    lead: 'In Polarform wird aus dem Produkt zweier komplexer Zahlen eine Bewegung: Der erste Pfeil wird gestreckt und gedreht.',
    look: ['Die Längen werden multipliziert.', 'Die Winkel werden addiert.'],
    formula: 'r_1e^{i\\varphi_1}\\cdot r_2e^{i\\varphi_2}=r_1r_2\\,e^{i(\\varphi_1+\\varphi_2)}',
  },
  {
    id: 'a-eulerformel', chapter: 6, kind: 'interaktiv', title: 'Eulerformel',
    lead: 'Der Punkt $e^{i\\varphi}$ läuft auf dem Einheitskreis. Seine beiden Koordinaten sind Kosinus und Sinus, rechts über dem Winkel aufgetragen.',
    look: ['Die Bogenlänge auf dem Kreis ist der Winkel im Bogenmass.', 'Waagerecht liest man $\\cos\\varphi$ ab, senkrecht $\\sin\\varphi$.'],
    formula: 'e^{i\\varphi}=\\cos\\varphi+i\\sin\\varphi',
  },
  {
    id: 'a-einheitswurzeln', chapter: 6, kind: 'interaktiv', title: 'Komplexe Wurzeln',
    lead: 'Die Gleichung $z^n=w$ hat für $w\\ne0$ genau $n$ Lösungen. Sie bilden ein regelmässiges $n$-Eck.',
    look: ['Alle Lösungen haben dieselbe Länge $\\sqrt[n]{|w|}$.', 'Von einer Lösung zur nächsten dreht man um $2\\pi/n$.'],
    formula: '\\begin{gathered}w=R\\,e^{i\\theta}\\ne0\\\\ z_k=\\sqrt[n]{R}\\,e^{i(\\theta+2\\pi k)/n},\\quad k=0,\\dots,n-1\\end{gathered}',
  },

  /* Woche 7 */
  {
    id: 'a-hyperbelfunktionen', chapter: 7, kind: 'schritt', title: 'cosh, sinh und tanh',
    lead: 'Die drei Hyperbelfunktionen entstehen aus $e^x$ und $e^{-x}$. Man sieht, wie sie durch Addieren, Subtrahieren und Teilen zusammengesetzt werden.',
    look: ['$\\cosh$ ist gerade und nie kleiner als $1$.', '$\\sinh$ und $\\tanh$ sind ungerade, $\\tanh$ bleibt zwischen $-1$ und $1$.'],
    formula: '\\cosh x=\\frac{e^x+e^{-x}}{2},\\quad \\sinh x=\\frac{e^x-e^{-x}}{2}',
  },
  {
    id: 'a-wachstum', chapter: 7, kind: 'interaktiv', title: 'Wie schnell wachsen Funktionen?',
    lead: 'Sechs Funktionen und die Konstante $1$ im selben Bild, die senkrechte Achse ist logarithmisch. Für grosse $x$ steht die Rangfolge fest.',
    look: ['Am Anfang überschneiden sich die Kurven, später nicht mehr.', 'Vergrössere den Bereich: Der Abstand zwischen den Kurven wächst weiter.', '$f\\ll g$ heisst: $f(x)/g(x)\\to0$ für $x\\to\\infty$.'],
    formula: '\\ln x\\ll x\\ll x\\ln x\\ll x^2\\ll 2^x\\ll x!',
  },
  {
    id: 'a-nullstellen-paare', chapter: 7, kind: 'interaktiv', title: 'Nullstellen reeller Polynome',
    lead: 'Baue ein Polynom aus seinen Nullstellen in der komplexen Ebene. Bei reellen Koeffizienten kommt jede nicht reelle Nullstelle zusammen mit ihrem Spiegelbild.',
    look: ['Ziehe ein Paar: Die Koeffizienten bleiben reell.', 'Die Anzahl der Nullstellen mit Vielfachheit ist der Grad.'],
    formula: 'p(z)=(z-z_1)(z-z_2)\\cdots(z-z_n)',
  },
];
