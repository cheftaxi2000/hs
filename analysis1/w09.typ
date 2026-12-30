#import "lib.typ": *

= Krümmung und das bestimmte Integral

#woche(9, [II.8, III.1–2 · Skript II.69–79, III.3–11])[Erst schliessen wir die ebenen Kurven ab: Tangente, Normale, Krümmung, Krümmungskreis und Evolute. Dann beginnt die Integralrechnung: Fläche als Grenzwert von Riemann-Summen, Mittelwertsatz der Integralrechnung und der Hauptsatz.]

== Tangente, Normale und Krümmung

#idee[Bei einer Parameterkurve $vr(t)$ ist $dot(vr)(t) = (dot(x), dot(y))$ der *Geschwindigkeitsvektor*: Er zeigt in Bewegungsrichtung, also tangential an die Kurve. Dreht man ihn um $90 degree$ nach links, erhält man die Normale. Die Krümmung misst, wie schnell sich die Richtung ändert.]

#fg("a02_tangnorm", [Tangentenvektor $dot(vr)$ (blau) und Normalenvektor $vec(h)$ (rot), um $90 degree$ nach links gedreht.], w: 55%)

#formel[Tangente und Normale im Punkt $vr(t_0)$][
  #table(columns: (1fr, 1fr), stroke: none, inset: (x: 4pt, y: 5pt),
    [Tangentenrichtung: $dot(vr)(t_0) = vec(dot(x)(t_0), dot(y)(t_0))$], [Normalenrichtung: $vec(h)(t_0) = vec(-dot(y)(t_0), dot(x)(t_0))$],
    [Tangente: $vec(t)(s) = vr(t_0) + s dot(vr)(t_0)$], [Normale: $vec(n)(s) = vr(t_0) + s vec(h)(t_0)$],
    [Steigung: $m = display((dot(y)(t_0))/(dot(x)(t_0)))$], [Einheitsnormale: $hat(vn) = display(1/sqrt(dot(x)^2 + dot(y)^2) vec(-dot(y), dot(x)))$],
  )
]

#warum[Steigung $m = dot(y)\/dot(x)$][
  Kettenregel: $(dif y)/(dif x) = (dif y \/ dif t)/(dif x \/ dif t)$. Für eine explizite Kurve ($x = t$) wird daraus einfach $f'(x)$. Ist $dot(x) = 0$ und $dot(y) != 0$, ist die Tangente senkrecht.
]

#defn[Krümmung][
  $ k(t) = (dot(x)(t) dot.op dot.double(y)(t) - dot.double(x)(t) dot.op dot(y)(t))/(dot(x)^2(t) + dot(y)^2(t))^(3\/2) $
  $k > 0$: *Linkskurve* (die Kurve biegt in Fahrtrichtung nach links). $k < 0$: *Rechtskurve*. $k = 0$: gerade oder Wendepunkt.
]

#text(size: 9pt, style: "italic")[Korrektur gegenüber der Vorlage: Dort sind «links-» und «rechtsgekrümmt» vertauscht. Probe: Der Einheitskreis $vr = (cos t, sin t)$ wird gegen den Uhrzeigersinn durchlaufen, also links herum, und die Formel ergibt $k = (sin^2 t + cos^2 t)\/1 = 1 > 0$.]

#warum[Woher kommt die Formel?][
  Krümmung heisst: *Richtungsänderung pro zurückgelegtem Weg*, $k = dif theta \/ dif s$. Dabei ist $theta$ der Winkel der Tangente zur $x$-Achse und $s$ die Bogenlänge. Beides leitet man zuerst nach der Zeit $t$ ab.

  *Richtung:* $tan theta = dot(y)\/dot(x)$, also $theta = arctan(dot(y)\/dot(x))$ (bis auf ein Vielfaches von $pi$). Mit Ketten- und Quotientenregel:
  $ dot(theta) = 1/(1 + (dot(y)\/dot(x))^2) dot (dot.double(y) dot(x) - dot(y) dot.double(x))/dot(x)^2 = (dot(x) dot.double(y) - dot.double(x) dot(y))/(dot(x)^2 + dot(y)^2). $
  *Weg:* Die Geschwindigkeit ist $dot(s) = sqrt(dot(x)^2 + dot(y)^2)$.

  *Quotient:*
  $ k = dot(theta)/dot(s) = (dot(x) dot.double(y) - dot.double(x) dot(y))/(dot(x)^2 + dot(y)^2)^(3\/2). $
  Das Teilen durch $dot(s)$ sorgt dafür, dass es egal ist, wie schnell man die Kurve durchfährt. Nur ihre Form zählt.
]

#merke[Für eine explizite Kurve $y = f(x)$ (also $x = t$, $dot(x) = 1$, $dot.double(x) = 0$) vereinfacht sich die Formel zu
$ k(x) = (f''(x))/(1 + f'(x)^2)^(3\/2). $
Das Vorzeichen von $k$ ist das von $f''$, passend zu «$f'' > 0$ heisst linksgekrümmt» aus der Kurvendiskussion.]

#defn[Krümmungskreis][Der Kreis, der die Kurve im Punkt $vr(t)$ am besten annähert: gleicher Punkt, gleiche Tangente, gleiche Krümmung.
$ "Radius:" quad rho = 1/(|k(t)|), wide "Mittelpunkt:" quad vec(M)(t) = vr(t) + 1/(k(t)) hat(vn)(t). $]

#fg("a02_kruemmung", [Krümmungskreise an einer Parabel. Am Scheitel ist die Krümmung gross und der Kreis klein; weiter aussen wird die Kurve flacher, und der Krümmungskreis wird grösser.], w: 60%)

#bsp[Krümmung des Kreises und der Parabel][
  *Kreis* $vr(t) = (R cos t, R sin t)$: $dot(x) = -R sin t$, $dot(y) = R cos t$, $dot.double(x) = -R cos t$, $dot.double(y) = -R sin t$.
  $ k = ((-R sin t)(-R sin t) - (-R cos t)(R cos t))/(R^2)^(3\/2) = R^2/R^3 = 1/R. $
  Ein Kreis hat überall dieselbe Krümmung $1\/R$, und sein Krümmungskreis ist er selbst.

  *Parabel* $y = x^2\/2$: $f' = x$, $f'' = 1$, also $k(x) = 1\/(1 + x^2)^(3\/2)$. Am Scheitel $k(0) = 1$ (Krümmungsradius $1$), bei $x = 1$ nur noch $k = 2^(-3\/2) approx 0.35$.
]

#alltag[
  - Wer mit dem Auto mit Geschwindigkeit $v$ durch eine Kurve mit Krümmung $k$ fährt, spürt die Querbeschleunigung $a = v^2 k = v^2\/rho$. Deshalb sind Autobahnausfahrten so geplant, dass die Krümmung nicht plötzlich springt.
  - Strassen und Bahngleise gehen deshalb nie direkt von einer Geraden ($k = 0$) in einen Kreis ($k = 1\/R$) über, sondern über eine *Klothoide*, deren Krümmung linear mit der Bogenlänge wächst. Am Steuer heisst das: Man dreht das Lenkrad gleichmässig ein. Aus demselben Grund sind Achterbahn-Loopings keine Kreise.
]

#defn[Evolute][Die Kurve, auf der die Mittelpunkte aller Krümmungskreise liegen:
$ vec(E)(t) = vr(t) + 1/(k(t)) hat(vn)(t) = vec(x - dot(y) (dot(x)^2 + dot(y)^2)/(dot(x) dot.double(y) - dot.double(x) dot(y)), y + dot(x) (dot(x)^2 + dot(y)^2)/(dot(x) dot.double(y) - dot.double(x) dot(y))). $]

#fg("a02_evolute", [Die Evolute einer Ellipse (rot) ist eine gestreckte Astroide. Für jeden Punkt der Ellipse liegt der Mittelpunkt des Krümmungskreises (grün) auf ihr. Wo die Ellipse am stärksten gekrümmt ist (an den Enden der langen Achse), ist der Kreis am kleinsten, und die Evolute hat dort ihre Spitzen nahe an der Kurve.], w: 58%)

// ALLTAG-BEGIN

== Das Integral

=== Fläche als Grenzwert

#idee[Wie berechnet man die Fläche unter einer krummen Kurve? Man zerlegt sie in schmale Rechtecke, deren Fläche man kennt, und addiert sie. Je schmaler die Rechtecke, desto genauer. Das Integral ist der Grenzwert dieser Summen.]

#fg("a04_riemann", [Riemann-Summe: $n$ Rechtecke der Breite $Delta x = (b - a)\/n$ und der Höhe $f(xi_k)$ an einer Stelle $xi_k$ im $k$-ten Teilintervall.], w: 60%)

#defn[Bestimmtes Integral][
  $ integral_a^b f(x) dif x = lim_(n -> oo) sum_(k=1)^n f(xi_k) Delta x, wide Delta x = (b - a)/n. $
  Existiert der Grenzwert (unabhängig von der Wahl der $xi_k$), heisst $f$ *integrierbar* auf $[a, b]$. Jede stetige Funktion auf $[a, b]$ ist integrierbar.
]

#intu[Die Schreibweise erzählt die Herleitung nach: $integral$ ist ein langgezogenes S für «Summe», $f(x) dif x$ ist die Fläche eines unendlich schmalen Rechtecks mit Höhe $f(x)$ und Breite $dif x$. In Anwendungen (Bogenlänge, Volumen, Schwerpunkt) überlegt man sich immer zuerst: Was ist der Beitrag eines kleinen Stücks $dif x$? Dann integriert man.]

#grid(columns: (1fr, 6.2cm), column-gutter: 12pt, align: horizon,
  [
    *Das Integral misst Fläche mit Vorzeichen.*
    - Teile oberhalb der $x$-Achse zählen positiv.
    - Teile unterhalb zählen negativ.
    Will man die *geometrische* Fläche, muss man an den Nullstellen aufteilen und die Beträge der Teilintegrale addieren.
  ],
  image("figs/a04_flaeche.svg", width: 100%))

#alltag[
  - Der *Stromzähler* integriert: Die Leistung $P(t)$ (in kW) ändert sich ständig, abgerechnet wird die Energie $integral P dif t$ in kWh.
  - Ein *Fahrtenschreiber* zeichnet die Geschwindigkeit auf; der Weg ist das Integral darüber.
  - Die *Wassermenge*, die durch ein Rohr fliesst, ist das Integral der Durchflussrate; der Regen eines Tages das Integral der Regenintensität.
  Das Vorzeichen hat dabei eine Bedeutung: Fährst du zurück, ist $v < 0$, und das Integral gibt die Verschiebung, nicht die gefahrene Strecke.
]

#bsp[Integral ist nicht gleich Fläche][
  $integral_0^(2pi) sin x dif x = 0$, weil sich die positive und die negative Hälfte aufheben. Die Fläche zwischen Sinus und $x$-Achse ist dagegen
  $ integral_0^pi sin x dif x + |integral_pi^(2pi) sin x dif x| = 2 + 2 = 4. $
]

=== Stammfunktion und Hauptsatz

#defn[Stammfunktion, unbestimmtes Integral][Eine Funktion $F$ heisst *Stammfunktion* von $f$, wenn $F'(x) = f(x)$. Mit $F$ ist auch jedes $F + C$ eine Stammfunktion, und andere gibt es (auf einem Intervall) nicht. Man schreibt
$ integral f(x) dif x = F(x) + C. $]

#satz[Hauptsatz der Differential- und Integralrechnung][
  *Teil 1:* Ist $f$ stetig, so ist die Flächenfunktion $F(x) = integral_a^x f(t) dif t$ differenzierbar mit
  $ dif/(dif x) integral_a^x f(t) dif t = f(x). $
  *Teil 2:* Ist $F$ irgendeine Stammfunktion von $f$, so gilt
  $ integral_a^b f(x) dif x = [F(x)]_a^b = F(b) - F(a). $
]

#fg("a04_hauptsatz", [Warum Teil 1 gilt: Schiebt man die rechte Grenze von $x$ nach $x + h$, wächst die Fläche um einen schmalen Streifen der Fläche $approx f(x) h$. Also $(F(x + h) - F(x))\/h approx f(x)$, und für $h -> 0$ wird daraus $F'(x) = f(x)$.], w: 60%)

#intu[Teil 1 sagt: Die Fläche wächst gerade so schnell, wie die Kurve hoch ist. Teil 2 ist die praktische Folgerung: Um eine Fläche zu berechnen, muss man keine Grenzwerte von Summen bilden, sondern nur eine Funktion finden, deren Ableitung $f$ ist. Integrieren ist «rückwärts ableiten».]

#alltag[*Die Badewanne.* $f(t)$ ist die Menge Wasser pro Minute, die gerade einläuft, $F(t)$ die Wassermenge in der Wanne. Der Hauptsatz sagt: Die Wassermenge steigt genau so schnell, wie Wasser zufliesst, $F' = f$. Und wie viel Wasser zwischen zwei Zeitpunkten dazugekommen ist, ist der Unterschied der Füllstände $F(b) - F(a)$, egal wie der Zufluss dazwischen geschwankt hat.]

#bsp[Hauptsatz am Beispiel][
  $f(t) = 3t^2$, $G(x) = integral_1^x 3t^2 dif t$. Eine Stammfunktion ist $t^3$, also
  $ G(x) = [t^3]_1^x = x^3 - 1, wide G'(x) = 3x^2 = f(x). #sym.checkmark $
]

#satz[Ableitung mit variablen Grenzen][
  $ F(x) = integral_(h(x))^(g(x)) f(t) dif t quad => quad F'(x) = f(g(x)) g'(x) - f(h(x)) h'(x). $
]

#warum[Ableitung mit variablen Grenzen][Mit einer Stammfunktion $Phi$ von $f$ ist $F(x) = Phi(g(x)) - Phi(h(x))$. Kettenregel: $F' = Phi'(g) g' - Phi'(h) h' = f(g) g' - f(h) h'$.]

#bsp[Variable Grenzen][
  $ dif/(dif x) integral_0^(x^2) sin(t) dif t = sin(x^2) dot 2x, wide dif/(dif x) integral_x^(2x) e^(-t^2) dif t = e^(-4x^2) dot 2 - e^(-x^2) dot 1. $
  Man muss das Integral dafür nicht ausrechnen können. $integral e^(-t^2) dif t$ hat gar keine elementare Stammfunktion.
]

=== Rechenregeln

#formel[Rechenregeln][
  #table(columns: (1fr, 1fr), stroke: none, inset: (x: 4pt, y: 4.5pt),
    [$integral_a^b (f + g) dif x = integral_a^b f dif x + integral_a^b g dif x$], [$integral_a^b c f dif x = c integral_a^b f dif x$],
    [$integral_a^b f dif x = -integral_b^a f dif x$], [$integral_a^a f dif x = 0$],
    [$integral_a^b f dif x + integral_b^c f dif x = integral_a^c f dif x$], [$f <= g => integral_a^b f dif x <= integral_a^b g dif x$],
  )
  Symmetrie: Ist $f$ ungerade, so ist $integral_(-a)^a f dif x = 0$. Ist $f$ gerade, so ist $integral_(-a)^a f dif x = 2 integral_0^a f dif x$.
]

#fehler[Es gibt *keine* Produkt- oder Quotientenregel für Integrale: $integral f g dif x != integral f dif x dot integral g dif x$. Für Produkte braucht man partielle Integration oder Substitution.]

#satz[Mittelwertsatz der Integralrechnung][Ist $f$ stetig auf $[a, b]$ mit $a < b$, so gibt es ein $c in [a, b]$ mit
$ f(c) = 1/(b - a) integral_a^b f(x) dif x. $
Die rechte Seite heisst *Mittelwert* von $f$ auf $[a, b]$.]

#grid(columns: (1fr, 5.0cm), column-gutter: 12pt, align: horizon,
  intu[Ein Rechteck über $[a, b]$ mit der Höhe $f(c)$ hat dieselbe Fläche wie die Fläche unter dem Graphen: Was oben übersteht, füllt unten die Lücke. Dass es eine solche Stelle $c$ gibt, folgt aus dem Zwischenwertsatz: Der Mittelwert liegt zwischen Minimum und Maximum von $f$, und eine stetige Funktion nimmt jeden Wert dazwischen an. Es ist derselbe Satz wie in der Differentialrechnung, angewandt auf die Stammfunktion $F$: $(F(b) - F(a))\/(b - a) = F'(c) = f(c)$.],
  image("figs/a04_mws_int.svg", width: 100%))

#bsp[Mittelwert von $x^2$ auf $[0, 1]$][
  $integral_0^1 x^2 dif x = 1\/3$, Intervalllänge $1$, also ist die mittlere Höhe $1\/3$. Die Stelle: $c^2 = 1\/3$, also $c = 1\/sqrt(3) approx 0.577$. Sie liegt rechts der Intervallmitte, weil $x^2$ dort steiler wächst und die grossen Werte am rechten Ende den Mittelwert hochziehen.
]

#formel[Grundintegrale][
  #table(columns: (1fr, 1fr), stroke: none, inset: (x: 4pt, y: 5pt),
    [$integral x^n dif x = x^(n+1)/(n+1) + C quad (n != -1)$], [$integral 1/x dif x = ln|x| + C$],
    [$integral e^x dif x = e^x + C$], [$integral a^x dif x = a^x/(ln a) + C$],
    [$integral sin x dif x = -cos x + C$], [$integral cos x dif x = sin x + C$],
    [$integral 1/(cos^2 x) dif x = tan x + C$], [$integral tan x dif x = -ln|cos x| + C$],
    [$integral sinh x dif x = cosh x + C$], [$integral cosh x dif x = sinh x + C$],
    [$integral 1/(1 + x^2) dif x = arctan x + C$], [$integral 1/sqrt(1 - x^2) dif x = arcsin x + C$],
    [$integral 1/sqrt(x^2 + 1) dif x = arsinh x + C$], [$integral ln x dif x = x ln x - x + C$],
  )
]

#bsp[Der Betrag in $ln|x|$][
  $integral 1/(x - 1) dif x = ln|x - 1| + C$. Warum der Betrag? Für $x > 1$ ist $(ln(x - 1))' = 1\/(x-1)$. Für $x < 1$ ist $ln(x-1)$ nicht definiert, aber $(ln(1 - x))' = 1/(1-x) dot (-1) = 1/(x - 1)$. Beide Fälle fasst $ln|x - 1|$ zusammen.
]

== Wo man das im Alltag und im Beruf braucht

#alltag[*Effektivwert: warum die Steckdose $230$ V und nicht $325$ V heisst.* Die Spannung schwingt zwischen $-325$ V und $+325$ V. Wichtig ist, wie viel Leistung sie im Mittel liefert, und das ist der quadratische Mittelwert $U_("eff") = sqrt(1\/T integral_0^T u(t)^2 thin dif t) = hat(u)\/sqrt(2)$. Mit $hat(u) = 325$ V ergibt das $325\/1.414 approx 230$ V. Der «Effektivwert» ist das, was auf dem Typenschild jedes Geräts steht. Dasselbe Prinzip steckt im Mittel von Lärm (Schallpegel), von Vibrationen und von Messfehlern.]

#aufgaben()

#aufg[Krümmung einer Parameterkurve][
  Berechne die Krümmung der Zykloide $vr(t) = (t - sin t, 1 - cos t)$ bei $t = pi$ (höchster Punkt).
][
  $dot(x) = 1 - cos t$, $dot(y) = sin t$, $dot.double(x) = sin t$, $dot.double(y) = cos t$. Bei $t = pi$: $dot(x) = 2$, $dot(y) = 0$, $dot.double(x) = 0$, $dot.double(y) = -1$.
  $ k(pi) = (2 dot (-1) - 0 dot 0)/(4 + 0)^(3\/2) = -2/8 = -1/4. $
  Negativ: Rechtskurve, wie erwartet oben auf dem Bogen (man fährt nach rechts und biegt nach unten ab). Krümmungsradius $4$, also doppelt so gross wie die Bogenhöhe.
]

#aufg[Hauptsatz][
  Bestimme die lokalen Extrema von $F(x) = integral_0^x (t^2 - 1) e^(-t^2) dif t$.
][
  Nach dem Hauptsatz ist $F'(x) = (x^2 - 1) e^(-x^2)$. Nullstellen: $x = plus.minus 1$. Da $e^(-x^2) > 0$, bestimmt $x^2 - 1$ das Vorzeichen: $F' > 0$ für $|x| > 1$, $F' < 0$ für $|x| < 1$.
  - Bei $x = -1$ wechselt $F'$ von $+$ nach $-$: lokales Maximum.
  - Bei $x = 1$ von $-$ nach $+$: lokales Minimum.
  Die Werte selbst kann man nicht elementar ausrechnen, das ist für die Frage auch nicht nötig.
]

#kurz[
  - Tangentenvektor $(dot(x), dot(y))$, Normale $(-dot(y), dot(x))$, Steigung $dot(y)\/dot(x)$.
  - Krümmung $k = (dot(x) dot.double(y) - dot.double(x) dot(y))\/(dot(x)^2 + dot(y)^2)^(3\/2)$, $k > 0$ Linkskurve; Krümmungsradius $1\/|k|$. Streckung um $lambda$ teilt $k$ durch $lambda$.
  - $integral_a^b f dif x$ = Grenzwert von Riemann-Summen = Fläche mit Vorzeichen.
  - Hauptsatz: $(integral_a^x f)' = f(x)$ und $integral_a^b f = F(b) - F(a)$. Variable Grenzen: $f(g) g' - f(h) h'$.
]
