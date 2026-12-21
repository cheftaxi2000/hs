#import "lib.typ": *

= Funktionen, Grenzwerte von Funktionen und Stetigkeit

#woche(2, [I.2–3 · Skript I.13–30])[Funktionen sind die Hauptdarsteller der Analysis. Wir lernen die wichtigsten Funktionen kennen, bestimmen Definitions- und Wertebereiche und übertragen den Grenzwertbegriff von Folgen auf Funktionen. Stetig heisst: Der Graph hat keine Sprünge.]

== Funktionen

=== Definition

#idee[Eine Funktion ist eine eindeutige Zuordnung: Jedem erlaubten Input wird _genau ein_ Output zugeordnet. Die meiste Arbeit bei «Bestimme $D$ und $W$» besteht darin herauszufinden, welche Inputs erlaubt sind und welche Outputs überhaupt vorkommen.]

#defn[Funktion][Eine *Funktion* $f: A -> B$, $x |-> f(x)$ ordnet jedem Element $x$ der Menge $A$ *genau ein* Element $f(x)$ der Menge $B$ zu.
- *Definitionsbereich* $D$: alle $x$, die man einsetzen darf.
- *Wertebereich* $W$ (Bild): alle Werte $f(x)$, die tatsächlich herauskommen.]

#intu[Eine Funktion ist wie ein Getränkeautomat: Du drückst eine Taste ($x$) und bekommst ein Getränk ($f(x)$). Eine Taste darf nie zwei verschiedene Getränke liefern, sonst wäre der Automat kaputt. Zwei Tasten dürfen aber dasselbe Getränk liefern, und manche Getränke im Sortiment gibt es vielleicht gar nicht zu kaufen. Der Definitionsbereich sind die Tasten, die funktionieren; der Wertebereich die Getränke, die tatsächlich herauskommen.]

#fg("a01_abbildung", [Eine Funktion. Von jedem $x in D$ geht genau ein Pfeil aus. Zwei Pfeile dürfen im selben Ziel enden ($b$ und $c$), und nicht jedes Element der Zielmenge muss getroffen werden ($3$).], w: 62%)

#merke[«Genau ein Pfeil pro $x$» ist die ganze Definition. Ein Kreis $x^2 + y^2 = 1$ ist deshalb _kein_ Graph einer Funktion $y = f(x)$: Zu $x = 0$ gehören zwei Werte $y = plus.minus 1$. *Vertikaler-Linien-Test:* Jede senkrechte Gerade schneidet den Graphen einer Funktion höchstens einmal.]

#rezept[Definitionsbereich bestimmen][
  Suche alle Stellen, an denen ein Ausdruck nicht erlaubt ist, und nimm sie heraus:
  + *Nenner* $!= 0$.
  + *Gerade Wurzeln* $sqrt(dots)$, $root(4, dots)$: Argument $>= 0$.
  + *Logarithmus* $ln(dots)$: Argument $> 0$.
  + $tan x$: $x != pi\/2 + k pi$. $arcsin$, $arccos$: Argument in $[-1, 1]$.
  Alle Bedingungen gelten gleichzeitig.
]

#rezept[Wertebereich bestimmen][
  Der Wertebereich ist meist schwieriger. Bewährte Wege:
  + *Graph skizzieren* und ablesen.
  + *Verhalten an den Rändern* des Definitionsbereichs und an Definitionslücken untersuchen (Grenzwerte).
  + *Extremwerte* mit der Ableitung bestimmen (Kapitel 5).
  + Oder rechnerisch: Für welche $y$ hat die Gleichung $y = f(x)$ eine Lösung $x in D$?
]

#bsp[$D$ und $W$ von $f(x) = 1\/(x - 3)$][
  #grid(columns: (1fr, 6.2cm), column-gutter: 12pt, align: horizon,
  [
    - *$D$:* Nenner $x - 3 != 0$, also $D = RR without {3}$.
    - *$W$:* Ein Bruch $1\/(dots)$ kann jeden Wert annehmen ausser $0$, denn der Zähler ist $1 != 0$. Rechnerisch: $y = 1\/(x-3) <=> x = 3 + 1\/y$, lösbar für jedes $y != 0$.
    $ W = RR without {0}. $
  ],
  image("figs/a01_dw1.svg", width: 100%))
]

#bsp[$D$ und $W$ von $g(x) = (x - 15)\/(sqrt(x) - 4)$][
  *Definitionsbereich.* Die Wurzel verlangt $x >= 0$, der Nenner $sqrt(x) != 4$, also $x != 16$:
  $ D = RR_0^+ without {16}. $
  *Wertebereich.* Hier lohnt eine Substitution. Setze $u = sqrt(x) - 4$, also $sqrt(x) = u + 4$ mit $u >= -4$, $u != 0$. Dann ist $x = (u + 4)^2$ und
  $ g = ((u+4)^2 - 15)/u = (u^2 + 8u + 1)/u = u + 1/u + 8. $
  - Für $u > 0$ ist $u + 1\/u >= 2$ (Minimum bei $u = 1$, also $x = 25$). Also $g >= 10$, und für $u -> 0^+$ oder $u -> oo$ geht $g -> oo$. Werte: $[10, oo)$.
  - Für $-4 <= u < 0$ ist $u + 1\/u <= -2$ (Maximum bei $u = -1$, also $x = 9$). Also $g <= 6$. Für $u -> 0^-$ geht $g -> -oo$. Werte: $(-oo, 6]$.
  $ W = (-oo, 6] union [10, oo) = RR without (6, 10). $
  #align(center, image("figs/a01_dw2.svg", width: 62%))
  Im Bild sieht man es: Der linke Ast erreicht höchstens $6$ (bei $x = 9$), der rechte Ast fällt nie unter $10$ (bei $x = 25$). Der rote Streifen dazwischen wird nie getroffen.
]

=== Wichtige Funktionen

==== Potenzfunktionen

$ f(x) = a dot x^r, quad r in RR. $
Für ganzzahlige $r >= 0$ ist $D = RR$. Für negative $r$ muss $x != 0$ sein, für gebrochene $r$ (Wurzeln) meist $x >= 0$.

#fg("a01_potenz", [Potenzfunktionen. Alle gehen durch $(1, 1)$. Gerade Potenzen sind symmetrisch zur $y$-Achse, ungerade punktsymmetrisch zum Ursprung.], w: 60%)

#formel[Potenz- und Wurzelregeln ($a, b > 0$)][
  #table(columns: (1fr, 1fr, 1fr), stroke: none, inset: (x: 4pt, y: 4pt),
    [$a^m dot a^n = a^(m+n)$], [$a^m / a^n = a^(m-n)$], [$(a^m)^n = a^(m n)$],
    [$a^n dot b^n = (a b)^n$], [$a^n / b^n = (a/b)^n$], [$a^(-n) = 1/a^n$],
    [$root(n, a^m) = a^(m\/n)$], [$root(n, a) dot root(n, b) = root(n, a b)$], [$root(m, root(n, a)) = root(m n, a)$],
  )
]

#fehler[$(a + b)^2 != a^2 + b^2$ und $sqrt(a + b) != sqrt(a) + sqrt(b)$. Potenzen und Wurzeln vertragen sich mit Produkten, nie mit Summen. Ebenso: $sqrt(x^2) = |x|$, nicht $x$.]

==== Polynome

$ p(x) = a_0 + a_1 x + a_2 x^2 + dots + a_n x^n, quad a_n != 0. $
$n$ heisst *Grad*, $a_n$ *Leitkoeffizient*. Ein Polynom vom Grad $n$ hat höchstens $n$ reelle Nullstellen. Ist $x_1$ eine Nullstelle, kann man den Faktor $(x - x_1)$ abspalten (Polynomdivision). Über $CC$ zerfällt jedes Polynom ganz in Linearfaktoren (Kapitel 7):
$ p(x) = a_n (x - x_1)(x - x_2) dots (x - x_n). $

#fg("a01_poly", [Polynome vom Grad 2, 3 und 4. Für $|x| -> oo$ bestimmt allein der höchste Term $a_n x^n$, wohin der Graph geht.], w: 62%)

#merke[Verhalten für $x -> plus.minus oo$: Nur $a_n x^n$ zählt. Gerader Grad: beide Enden gehen in dieselbe Richtung. Ungerader Grad: die Enden gehen in entgegengesetzte Richtungen, und deshalb hat ein Polynom ungeraden Grades immer mindestens eine reelle Nullstelle.]

==== Rationale Funktionen

$ f(x) = p(x) / q(x), quad p, q "Polynome", quad D = {x : q(x) != 0}. $
An Nullstellen des Nenners entstehen *Polstellen* (der Graph schiesst nach $plus.minus oo$), ausser die Nullstelle kürzt sich mit einer des Zählers weg (*hebbare Lücke*). Für $x -> plus.minus oo$ verhält sich $f$ wie der Quotient der führenden Terme (Kapitel 3, Asymptoten).

#fg("a01_rational", [Zwei rationale Funktionen. $(x-2)\/(x+1)$ hat einen Pol bei $x = -1$ und nähert sich für $x -> plus.minus oo$ der Geraden $y = 1$. $4\/(x^2+1)$ hat keinen Pol, weil der Nenner nie $0$ wird.], w: 60%)

==== Trigonometrische Funktionen

#grid(columns: (4.6cm, 1fr), column-gutter: 14pt, align: horizon,
  image("figs/a01_einheitskreis.svg", width: 100%),
  [Am *Einheitskreis* sind $cos phi$ und $sin phi$ die Koordinaten des Punktes, der zum Winkel $phi$ gehört. Daraus folgt sofort alles Wichtige: $sin^2 + cos^2 = 1$ (Pythagoras), $|sin|, |cos| <= 1$, und beide sind $2 pi$-periodisch (eine Runde). Winkel werden in der Analysis immer im *Bogenmass* gemessen: $180 degree = pi$.])

#fg("a01_sincos", [$sin x$ und $cos x$. Der Kosinus ist der um $pi\/2$ nach links verschobene Sinus: $cos x = sin(x + pi\/2)$.], w: 82%)

#formel[Werte, die man kennen muss][
  #align(center, table(columns: 6, stroke: (x, y) => if y == 0 { (bottom: 0.5pt) }, inset: (x: 8pt, y: 4pt), align: center,
    [$x$], [$0$], [$pi\/6$], [$pi\/4$], [$pi\/3$], [$pi\/2$],
    [$sin x$], [$0$], [$1\/2$], [$sqrt(2)\/2$], [$sqrt(3)\/2$], [$1$],
    [$cos x$], [$1$], [$sqrt(3)\/2$], [$sqrt(2)\/2$], [$1\/2$], [$0$],
    [$tan x$], [$0$], [$sqrt(3)\/3$], [$1$], [$sqrt(3)$], [--]))
  Eselsbrücke: $sin = sqrt(0)\/2, sqrt(1)\/2, sqrt(2)\/2, sqrt(3)\/2, sqrt(4)\/2$; der Kosinus ist dieselbe Liste rückwärts.
]

#formel[Identitäten][
  #table(columns: (1fr, 1fr), stroke: none, inset: (x: 4pt, y: 3pt),
    [$sin^2 x + cos^2 x = 1$], [$tan x = sin x \/ cos x$],
    [$sin(-x) = -sin x$ (ungerade)], [$cos(-x) = cos x$ (gerade)],
    [$sin(x + y) = sin x cos y + cos x sin y$], [$cos(x + y) = cos x cos y - sin x sin y$],
    [$sin(2x) = 2 sin x cos x$], [$cos(2x) = cos^2 x - sin^2 x$],
    [$cos^2 x = (1 + cos 2x)\/2$], [$sin^2 x = (1 - cos 2x)\/2$],
  )
  Mit der Eulerformel (Kapitel 6): $sin x = 1/(2i) (e^(i x) - e^(-i x))$, $cos x = 1/2 (e^(i x) + e^(-i x))$.
]

#trick[Additionstheoreme nicht auswendig lernen][Wer $e^(i x) = cos x + i sin x$ kennt, kann sie jederzeit herleiten: $e^(i(x+y)) = e^(i x) e^(i y)$ ausmultiplizieren und Real- und Imaginärteil vergleichen. Das kommt in Kapitel 6.]

#alltag[Sinus und Kosinus beschreiben alles, was schwingt oder sich dreht: Der Strom aus der Steckdose ist $230 sqrt(2) sin(2 pi dot 50 t)$ Volt; ein Ton ist eine Schwingung des Luftdrucks (der Kammerton a hat 440 Schwingungen pro Sekunde); die Höhe eines Punktes auf einem Riesenrad, Ebbe und Flut, die Tageslänge über das Jahr. Jede periodische Bewegung lässt sich aus Sinus- und Kosinusschwingungen zusammensetzen (Fourier), und darauf beruhen MP3 und JPEG.]

=== Eigenschaften von Funktionen

==== Gerade und ungerade Funktionen

#defn[Symmetrie][
  $f$ heisst *gerade*, wenn $f(-x) = f(x)$ für alle $x$: Der Graph ist spiegelsymmetrisch zur $y$-Achse.\
  $f$ heisst *ungerade*, wenn $f(-x) = -f(x)$ für alle $x$: Der Graph ist punktsymmetrisch zum Ursprung.
]

#fgs(("a01_gerade", "a01_ungerade"), [Links gerade: $f(-x) = f(x)$, die beiden roten Punkte liegen gleich hoch. Rechts ungerade: $f(-x) = -f(x)$, die Punkte liegen gleich weit oben und unten.])

#bsp[Gerade oder ungerade?][
  - $f(x) = x^2$: $f(-x) = (-x)^2 = x^2 = f(x)$, also gerade.
  - $f(x) = x^3$: $f(-x) = (-x)^3 = -x^3 = -f(x)$, also ungerade.
  - $f(x) = x^2 + x$: $f(-x) = x^2 - x$. Das ist weder $f(x)$ noch $-f(x)$, also weder gerade noch ungerade. Die meisten Funktionen sind weder noch.
]

#merke[Produktregeln für Symmetrie: gerade · gerade = gerade, ungerade · ungerade = gerade, gerade · ungerade = ungerade. Beispiel: $x sin x$ ist gerade. Nützlich bei Integralen (Kapitel 9–10) und Taylorreihen (Kapitel 12): Über ein symmetrisches Intervall $[-a, a]$ ist das Integral einer ungeraden Funktion null.]

==== Monotonie

#defn[Monotonie einer Funktion][Für alle $x_1 < x_2$ im betrachteten Intervall gilt:
#table(columns: (auto, auto), stroke: none, inset: (x: 6pt, y: 3pt),
  [monoton wachsend], [$f(x_1) <= f(x_2)$],
  [streng monoton wachsend], [$f(x_1) < f(x_2)$],
  [monoton fallend], [$f(x_1) >= f(x_2)$],
  [streng monoton fallend], [$f(x_1) > f(x_2)$])]

#text(size: 9pt, style: "italic")[Korrektur gegenüber der Vorlage: Dort sind die Ungleichungszeichen bei «wachsend» und «fallend» vertauscht.]

Für differenzierbare Funktionen prüft man Monotonie mit der Ableitung: $f' >= 0$ auf einem Intervall heisst wachsend, $f' > 0$ streng wachsend (Kapitel 5 und 8).

== Grenzwerte von Funktionen und Stetigkeit

=== Grenzwerte von Funktionen

#idee[Bei Folgen läuft $n$ gegen $oo$. Bei Funktionen kann $x$ gegen eine beliebige Stelle $a$ laufen, von links oder von rechts, oder gegen $plus.minus oo$. Gefragt ist immer: Welchem Wert nähert sich $f(x)$? Der Wert $f(a)$ selbst spielt dabei keine Rolle, er muss nicht einmal existieren.]

#defn[Grenzwert einer Funktion][$lim_(x -> a) f(x) = L$ heisst: Für _jede_ Folge $x_n -> a$ mit $x_n != a$ gilt $f(x_n) -> L$. Gleichwertig: Zu jedem $epsilon > 0$ gibt es ein $delta > 0$ mit $|f(x) - L| < epsilon$, sobald $0 < |x - a| < delta$.

Lässt man nur $x > a$ zu, erhält man den *rechtsseitigen Grenzwert* $lim_(x -> a^+) f(x)$, mit $x < a$ den *linksseitigen* $lim_(x -> a^-) f(x)$. Der Grenzwert existiert genau dann, wenn beide einseitigen Grenzwerte existieren und gleich sind.]

Es gelten *dieselben Rechenregeln wie bei Folgen*, mit denselben unbestimmten Formen.

=== Wichtige Grenzwerte

#formel[Grundlegende Grenzwerte][
  $ lim_(x -> oo) 1/x = 0, quad lim_(x -> 0^+) 1/x = +oo, quad lim_(x -> 0^-) 1/x = -oo, quad lim_(x -> 0^+) ln x = -oo $
]

#formel[Trigonometrische Grenzwerte][
  $ lim_(x -> 0) (sin x)/x = 1, quad lim_(x -> 0) x/(sin x) = 1, quad lim_(x -> 0) (sin(a x))/x = a, quad lim_(x -> 0) (1 - cos x)/x^2 = 1/2 $
]

#warum[$sin x \/ x -> 1$][
  Für kleine Winkel ist der Bogen $x$ auf dem Einheitskreis fast gleich lang wie die Höhe $sin x$; der Unterschied ist von höherer Ordnung klein. Genauer zeigt man am Einheitskreis die Ungleichung $cos x <= sin(x)\/x <= 1$ für kleine $x > 0$ und wendet das Sandwich-Kriterium an: Beide Schranken gehen gegen $1$. Mit Taylor (Kapitel 12) sieht man es sofort: $sin x = x - x^3\/6 + dots$, also $sin(x)\/x = 1 - x^2\/6 + dots -> 1$.
]

#formel[Wachstum im Vergleich ($a, m > 0$)][
  $ lim_(x -> oo) e^(m x)/x^a = oo, quad lim_(x -> oo) x^a/e^(m x) = 0, quad lim_(x -> oo) (ln x)/x^a = 0, quad lim_(x -> oo) x^a/(ln x) = oo, quad lim_(x -> 0^+) x^a ln x = 0 $
  *Merke:* $e^x$ wächst schneller als jede Potenz, $ln x$ langsamer als jede Potenz.
]

#formel[Die Zahl $e$][
  $ lim_(x -> oo) (1 + 1/x)^x = e, quad lim_(x -> oo) (1 - 1/x)^x = 1/e, quad lim_(x -> oo) (1 + a/x)^x = e^a, quad lim_(x -> 0) (e^x - 1)/x = 1, quad lim_(x -> 0) (ln(1 + x))/x = 1 $
]

#intu[$(1 + 1\/n)^n$ ist Zinseszins: Ein Franken wird zu 100 % Jahreszins angelegt, aber der Zins wird $n$-mal im Jahr anteilig gutgeschrieben. Bei $n = 1$ hat man Ende Jahr 2 Franken, bei $n = 12$ schon 2.61, bei täglicher Gutschrift 2.71. Mehr als $e approx 2.718$ wird es nie, auch bei «stetiger» Verzinsung nicht.]

=== Grenzwerte berechnen

#rezept[Grenzwert einer Funktion][
  + *Einsetzen.* Kommt eine Zahl heraus (oder $c\/0$ mit $c != 0$, dann $plus.minus oo$ mit Vorzeichen prüfen), ist man fertig.
  + *Unbestimmte Form $0\/0$ oder $oo\/oo$?* Dann Bernoulli–de l'Hôpital (Kapitel 5) oder umformen.
  + *Umformen* ohne l'Hôpital:
    - Bruch: durch die höchste Potenz teilen;
    - Bruch mit gemeinsamer Nullstelle: faktorisieren und kürzen;
    - Wurzeln: mit der 3. binomischen Formel erweitern;
    - Standardgrenzwerte wie $sin(x)\/x -> 1$ herausarbeiten;
    - Formen $1^oo$, $0^0$, $oo^0$: mit $f^g = e^(g ln f)$ umschreiben und den Exponenten untersuchen.
  + *Taylor* (Kapitel 12) ist bei hartnäckigen Fällen oft der schnellste Weg.
]

#bsp[Durch die höchste Potenz teilen][
  $ lim_(x -> oo) (7x^3 + 5)/(2x^3) = lim_(x -> oo) (7 + 5/x^3)/2 = 7/2 $
]

#bsp[Faktorisieren und kürzen][
  Einsetzen von $x = 2$ in $(x^2 + x - 6)\/(x - 2)$ gibt $0\/0$. Also hat der Zähler auch die Nullstelle $2$, und man kann $(x - 2)$ abspalten:
  $ lim_(x -> 2) (x^2 + x - 6)/(x - 2) = lim_(x -> 2) ((x - 2)(x + 3))/(x - 2) = lim_(x -> 2) (x + 3) = 5. $
  Kürzen ist erlaubt, weil beim Grenzwert $x != 2$ ist.
]

#bsp[Mit der 3. binomischen Formel][
  $ lim_(x -> 7) (sqrt(x + 2) - 3)/(x - 7) = lim_(x -> 7) ((sqrt(x+2) - 3)(sqrt(x+2) + 3))/((x - 7)(sqrt(x+2) + 3)) = lim_(x -> 7) ((x+2) - 9)/((x-7)(sqrt(x+2) + 3)) = lim_(x -> 7) 1/(sqrt(x+2) + 3) = 1/6. $
  Der Faktor $x - 7$ hat sich weggekürzt, danach ist Einsetzen möglich.
]

#bsp[Form $1^oo$][
  $lim_(x -> oo) (1 + 2/x)^(3x)$. Umschreiben: $(1 + 2/x)^(3x) = ((1 + 2/x)^x)^3 -> (e^2)^3 = e^6$. Allgemein hilft $f^g = e^(g ln f)$: Hier ist $g ln f = 3x ln(1 + 2\/x)$, und mit $ln(1 + u) approx u$ für kleine $u$ geht das gegen $3x dot 2\/x = 6$.
]

=== Stetigkeit

#idee[Eine stetige Funktion kann man zeichnen, ohne den Stift abzusetzen. Mathematisch: Was der Graph «ankündigt», wenn man sich einer Stelle nähert, ist auch der tatsächliche Funktionswert dort.]

#defn[Stetigkeit][$f$ heisst *stetig in $c$*, wenn $f(c)$ definiert ist und
$ lim_(x -> c^-) f(x) = f(c) = lim_(x -> c^+) f(x). $
$f$ heisst *stetig*, wenn $f$ in jedem Punkt ihres Definitionsbereichs stetig ist.]

Drei Dinge müssen also stimmen: Der Funktionswert existiert, der Grenzwert existiert (links = rechts), und beide sind gleich.

#bsp[Stetig: $f(x) = x^2$ bei $x = 1$][
  $lim_(x -> 1^-) x^2 = 1$, $lim_(x -> 1^+) x^2 = 1$ und $f(1) = 1$. Alle drei stimmen überein, $f$ ist stetig in $1$. Allgemein sind Polynome, $e^x$, $sin$, $cos$ überall stetig, und Summen, Produkte, Quotienten (wo der Nenner $!= 0$) und Verkettungen stetiger Funktionen sind wieder stetig.
]

#bsp[Nicht stetig: Sprung][
  #grid(columns: (1fr, 5.6cm), column-gutter: 12pt, align: horizon,
  [
    $ g(x) = cases(-1 & "für" x < 0, 1 & "für" x >= 0) $
    $lim_(x -> 0^-) g(x) = -1$, aber $lim_(x -> 0^+) g(x) = 1$. Die einseitigen Grenzwerte sind verschieden, also existiert $lim_(x -> 0) g(x)$ nicht, und $g$ ist bei $0$ nicht stetig. Dass $g(0) = 1$ definiert ist, hilft nicht.
  ],
  image("figs/a01_sprung.svg", width: 100%))
]

#merke[Arten von Unstetigkeiten:
- *Sprungstelle:* beide einseitigen Grenzwerte existieren, sind aber verschieden.
- *Polstelle:* mindestens ein einseitiger Grenzwert ist $plus.minus oo$ (z. B. $1\/x$ bei $0$).
- *Hebbare Unstetigkeit:* der Grenzwert existiert, aber $f(c)$ fehlt oder ist falsch. Beispiel: $sin(x)\/x$ ist bei $0$ nicht definiert, aber mit $f(0) := 1$ wird die Funktion stetig.
- *Oszillation:* $sin(1\/x)$ bei $0$ schwankt immer schneller, kein Grenzwert.]

#alltag[Unstetige Funktionen sind im Alltag häufiger, als man denkt: Das Porto eines Briefes springt bei 100 g auf den nächsten Tarif, ein Billett kostet ab einer Zone mehr, ein Schalter ist an oder aus. Physikalische Grössen wie Temperatur, Ort oder Druck ändern sich dagegen stetig. Darum funktioniert der Zwischenwertsatz in der Natur so gut.]

#aufgaben()

#aufg[Definitions- und Wertebereich][
  Bestimme den maximalen Definitionsbereich und den Wertebereich von $f(x) = ln(4 - x^2)$.
][
  *$D$:* Das Argument des Logarithmus muss positiv sein: $4 - x^2 > 0 <=> |x| < 2$, also $D = (-2, 2)$.

  *$W$:* Auf $D$ nimmt $u = 4 - x^2$ alle Werte in $(0, 4]$ an (Maximum $4$ bei $x = 0$, gegen den Rand $-> 0$). $ln$ ist streng wachsend und bildet $(0, 4]$ auf $(-oo, ln 4]$ ab. Also $W = (-oo, ln 4]$.
]

#aufg[Stetigkeit mit Parameter][
  Für welches $a$ ist $f(x) = cases((sin(3x))/x & "für" x != 0, a & "für" x = 0)$ stetig?
][
  Für $x != 0$ ist $f$ als Quotient stetiger Funktionen stetig. Bei $0$ braucht man $lim_(x -> 0) f(x) = f(0) = a$. Mit $sin(a x)\/x -> a$:
  $ lim_(x -> 0) (sin 3x)/x = 3. $
  Also muss $a = 3$ sein.
]

#kurz[
  - $D$: Nenner $!= 0$, Wurzel $>= 0$, $ln > 0$. $W$: Graph, Ränder, Extrema.
  - Trigonometrie: $sin^2 + cos^2 = 1$, Additionstheoreme aus $e^(i x)$.
  - Gerade: $f(-x) = f(x)$; ungerade: $f(-x) = -f(x)$.
  - Wichtige Grenzwerte: $sin(x)\/x -> 1$, $(1 + 1\/n)^n -> e$, $(e^x - 1)\/x -> 1$.
  - Stetig in $c$: links-Limes = rechts-Limes = $f(c)$.
]
