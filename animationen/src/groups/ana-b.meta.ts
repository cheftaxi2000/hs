import type { Meta } from '../registry';

const t = String.raw;

export const META: Meta[] = [
  {
    id: 'a-zykloide', chapter: 8, kind: 'schritt',
    title: 'Die Zykloide am rollenden Rad',
    lead: 'Die Bahn entsteht aus zwei einfachen Bewegungen: Der Mittelpunkt läuft geradeaus, der Punkt dreht sich um ihn. So liest man die Parameterdarstellung direkt aus dem Bild ab.',
    look: ['Der abgerollte Bogen und die Strecke am Boden sind gleich lang: $a\\,t$.', 'Für $b=a$ berührt der Punkt den Boden, dort entsteht eine Spitze.'],
    formula: t`\v r(t)=\begin{pmatrix}a\,t-b\sin t\\ a-b\cos t\end{pmatrix}`,
  },
  {
    id: 'a-geschwindigkeitsvektor', chapter: 8, kind: 'interaktiv',
    title: 'Die Geschwindigkeit auf einer Kurve',
    lead: 'Leitet man $\\v r(t)$ komponentenweise ab, erhält man einen Pfeil, der tangential an der Bahn liegt. Beim rollenden Rad sieht man, woraus er besteht.',
    look: ['Oben ($t=\\pi$) zeigen beide Anteile in dieselbe Richtung. Für $b=1$ ist $P$ dann doppelt so schnell wie der Mittelpunkt.', 'Unten ($t=0$, $b=1$) heben sie sich auf: Die Kurve hat eine Spitze.'],
    formula: t`\v{\dot r}(t)=\begin{pmatrix}\dot x(t)\\ \dot y(t)\end{pmatrix},\qquad \dfrac{\mathrm dy}{\mathrm dx}=\dfrac{\dot y}{\dot x}\ \ (\dot x\neq0)`,
  },
  {
    id: 'a-kruemmungskreis', chapter: 9, kind: 'interaktiv',
    title: 'Krümmungskreis und Evolute',
    lead: 'In jedem Punkt gibt es einen Kreis, der sich am besten an die Kurve anschmiegt. Je stärker die Kurve biegt, desto kleiner ist er.',
    look: ['An den Enden der langen Achse ist der Kreis am kleinsten, oben und unten am grössten.', 'Der Radius $\\rho$ steht immer senkrecht auf der Tangente.'],
    formula: t`k=\dfrac{\dot x\,\ddot y-\ddot x\,\dot y}{\left(\dot x^2+\dot y^2\right)^{3/2}},\qquad \rho=\dfrac{1}{|k|}`,
  },
  {
    id: 'a-riemannsummen', chapter: 9, kind: 'interaktiv',
    title: 'Untersumme und Obersumme',
    lead: 'Die Fläche unter dem Graphen wird von innen und von aussen mit Rechtecken eingeschlossen. Werden die Streifen schmaler, treffen sich beide Werte im Integral.',
    look: ['$U_n$ ist nie grösser, $O_n$ nie kleiner als das Integral.', 'Der rosa Unterschied $O_n-U_n$ geht gegen $0$.'],
    formula: t`\begin{gathered}\int_a^b f(x)\,\mathrm dx=\lim_{n\to\infty}\sum_{k=1}^{n} f(\xi_k)\,\Delta x,\\[4pt] \Delta x=\dfrac{b-a}{n}\end{gathered}`,
  },
  {
    id: 'a-hauptsatz', chapter: 9, kind: 'interaktiv',
    title: 'Der Hauptsatz als Flächenzuwachs',
    lead: 'Oben die Funktion $f$, unten die Fläche $F(x)$ von $0$ bis $x$, unter der Achse negativ gezählt. Die Steigung von $F$ ist an jeder Stelle gleich der Höhe von $f$.',
    look: ['Wo $f$ das Vorzeichen wechselt, hat $F$ ein Maximum oder Minimum.', 'Verkleinere $h$: Der Differenzenquotient nähert sich $f(x)$.'],
    formula: t`\dfrac{\mathrm d}{\mathrm dx}\int_a^x f(t)\,\mathrm dt=f(x)\quad(f\text{ stetig})`,
  },
  {
    id: 'a-partielle-integration', chapter: 10, kind: 'schritt',
    title: 'Partielle Integration als Fläche',
    lead: 'Trägt man $u$ gegen $v$ auf, wird aus der Regel ein Bild: Zwei Flächenstücke ergeben zusammen die Differenz zweier Rechtecke.',
    look: ['Senkrechte Streifen messen $\\int u\\,v\'\\,\\mathrm dx$, waagrechte $\\int u\'\\,v\\,\\mathrm dx$.', 'Das Bild setzt voraus, dass $u$ und $v$ positiv sind und wachsen. Die Regel gilt für alle stetig differenzierbaren $u$, $v$.'],
    formula: t`\int_a^b u'\,v\,\mathrm dx=[u\,v]_a^b-\int_a^b u\,v'\,\mathrm dx`,
  },
  {
    id: 'a-substitution', chapter: 10, kind: 'schritt',
    title: 'Substitution streckt die Breiten',
    lead: 'Beim Wechsel von $x$ zu $u=g(x)$ werden die Streifen breiter oder schmaler. Der Faktor $g\'(x)$ gleicht das aus, die Fläche bleibt gleich.',
    look: ['Der Streckfaktor $g\'(x)=2x$ ist für $x<\\tfrac12$ kleiner als $1$ (Stauchung), für $x>\\tfrac12$ grösser (Streckung).', 'Mit der Variable wechseln auch die Grenzen.'],
    formula: t`\int_a^b f(g(x))\,g'(x)\,\mathrm dx=\int_{g(a)}^{g(b)} f(u)\,\mathrm du`,
  },
  {
    id: 'a-polarflaeche', chapter: 11, kind: 'interaktiv',
    title: 'Fläche in Polarkoordinaten',
    lead: 'In Polarkoordinaten zerlegt man nicht in senkrechte Streifen, sondern in schmale Sektoren vom Ursprung aus. Jeder hat die Fläche $\\tfrac12 r^2\\,\\Delta\\varphi$.',
    look: ['Der Radius geht quadratisch ein. Sektoren mit grossem Radius zählen deshalb viel mehr.', 'Mit mehr Sektoren verschwinden die Stufen am Rand.'],
    formula: t`A=\tfrac12\int_{\varphi_1}^{\varphi_2} r(\varphi)^2\,\mathrm d\varphi`,
  },
  {
    id: 'a-bogenlaenge', chapter: 11, kind: 'interaktiv',
    title: 'Bogenlänge als Streckenzug',
    lead: 'Man ersetzt die Kurve durch kurze gerade Strecken und zählt ihre Längen zusammen. Im Grenzwert entsteht das Integral für die Bogenlänge.',
    look: ['Jede Strecke ist die Hypotenuse aus $\\Delta x$ und $\\Delta y$.', 'Die Summe wächst beim Verfeinern und bleibt unter der wahren Länge.'],
    formula: t`L=\int_{t_1}^{t_2}\sqrt{\dot x^2+\dot y^2}\,\mathrm dt`,
  },
  {
    id: 'a-konvergenzradius', chapter: 11, kind: 'interaktiv',
    title: 'Warum eine Potenzreihe einen Radius hat',
    lead: 'Die Potenzreihe von $\\frac{1}{1+x^2}$ um $x_0$ nähert die Funktion nur in einem Intervall, obwohl diese überall glatt ist. In der komplexen Ebene sieht man den Grund.',
    look: ['Mit wachsendem $N$ wird die Näherung innerhalb beliebig gut, ausserhalb nicht.', 'Verschiebe $x_0$: Der Radius ist der Abstand zu $\\pm i$.'],
    formula: t`\begin{gathered}\rho=\text{Abstand von }x_0\text{ zur}\\ \text{nächsten Singularität in }\mathbb C\end{gathered}`,
  },
  {
    id: 'a-taylor', chapter: 12, kind: 'interaktiv',
    title: 'Taylorpolynome',
    lead: 'Ein Taylorpolynom stimmt bei $0$ im Wert und in den ersten $n$ Ableitungen mit der Funktion überein. Oft folgt es ihr mit wachsendem Grad immer weiter, aber nicht immer.',
    look: ['Das markierte Intervall zeigt, wo der Fehler höchstens $0{,}1$ ist.', 'Bei $\\ln(1+x)$ endet der Fortschritt bei $x=1$.'],
    formula: t`\begin{gathered}P_n(x)=\sum_{k=0}^{n}\frac{f^{(k)}(0)}{k!}\,x^k\\[4pt] R_n(x)=\frac{f^{(n+1)}(\xi)}{(n+1)!}\,x^{n+1}\\[2pt] \text{mit }\xi\text{ zwischen }0\text{ und }x\end{gathered}`,
  },
  {
    id: 'a-scheiben', chapter: 13, kind: 'schritt',
    title: 'Rotationskörper aus Scheiben',
    lead: 'Dreht sich eine Fläche um die $x$-Achse, entsteht ein Körper mit kreisförmigen Querschnitten. Sein Volumen ist die Summe dünner Scheiben.',
    look: ['Der Radius jeder Scheibe ist der Funktionswert $f(x)$.', 'Er geht im Quadrat ein: Jede Scheibe ist ein flacher Zylinder mit Grundfläche $\\pi f(x)^2$.'],
    formula: t`V=\pi\int_{x_1}^{x_2} f(x)^2\,\mathrm dx`,
  },
  {
    id: 'a-schalen', chapter: 13, kind: 'schritt',
    title: 'Rotationskörper aus Schalen',
    lead: 'Bei Drehung um die $y$-Achse zerlegt man den Körper in ineinandergesteckte Rohre. Abgerollt ist jedes eine flache Platte.',
    look: ['Der Radius steht nur einfach, als Umfang $2\\pi x$.', 'Die Schalen liegen parallel zur Drehachse, Scheiben stehen senkrecht darauf.'],
    formula: t`V=2\pi\int_a^b x\,f(x)\,\mathrm dx`,
  },
  {
    id: 'a-uneigentlich', chapter: 14, kind: 'interaktiv',
    title: 'Uneigentliche Integrale',
    lead: 'Eine Fläche kann unendlich lang oder unendlich hoch sein und trotzdem einen endlichen Inhalt haben. Man schneidet bei $R$ oder $\\varepsilon$ ab und schaut, ob die Fläche beim Wandern der Grenze gegen einen Wert strebt.',
    look: ['Unten ist die Achse logarithmisch: jeder Schritt ein Faktor $10$.', 'Bei $p=1$ kommt mit jedem Faktor $10$ gleich viel Fläche dazu.', 'Für $x^{-p}$ entscheidet allein $p$.'],
    formula: t`\begin{gathered}\int_1^\infty\frac{\mathrm dx}{x^p}=\frac{1}{p-1}\ \ (p>1)\\[4pt] \int_0^1\frac{\mathrm dx}{x^p}=\frac{1}{1-p}\ \ (p<1)\end{gathered}`,
  },
];
