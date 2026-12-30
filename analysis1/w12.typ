#import "lib.typ": *

= Taylorpolynome und Taylorreihen

#woche(12, [VIII.3–5 · Skript VIII.8–26])[Jede glatte Funktion lässt sich in der Nähe eines Punktes durch ein Polynom annähern, und viele sind sogar gleich ihrer Taylorreihe. Damit berechnet man Funktionswerte, Grenzwerte und Integrale, die sonst nicht gehen.]

== Taylorpolynome und Taylorreihen

=== Die Grundidee, Schritt für Schritt

#idee[Eine Funktion wie $e^x$ kann man nicht von Hand ausrechnen: Was ist $e^(0.5)$? Ein *Polynom* dagegen braucht nur Plus und Mal. Taylor ersetzt deshalb die schwierige Funktion durch ein Polynom, das in der Nähe eines Punktes fast dasselbe tut.]

Das Besondere an $e^x$: Bei $x_0 = 0$ kennen wir alles. Der Wert ist $1$, die Steigung ist $1$, die Krümmung ($f''$) ist $1$, und so weiter. Gesucht ist der Wert ein Stück daneben, bei $x = 0.5$. Jetzt verlangt man vom Polynom Schritt für Schritt mehr:

#table(columns: (auto, 1fr, auto, auto), stroke: none, inset: (x: 5pt, y: 6pt), align: (left, left, right, right),
  table.hline(stroke: 0.7pt),
  [*Polynom*], [*stimmt bei $0$ überein in*], [*Wert bei $0.5$*], [*Fehler*],
  table.hline(stroke: 0.4pt),
  [$P_0 = 1$], [Funktionswert], [$1.000000$], [$0.648721$],
  [$P_1 = 1 + x$], [... und Steigung], [$1.500000$], [$0.148721$],
  [$P_2 = 1 + x + x^2/2$], [... und Krümmung], [$1.625000$], [$0.023721$],
  [$P_3 = 1 + x + x^2/2 + x^3/6$], [... und dritter Ableitung], [$1.645833$], [$0.002888$],
  [$P_4 = P_3 + x^4/24$], [... und vierter Ableitung], [$1.648438$], [$0.000284$],
  table.hline(stroke: 0.7pt),
)

Der wahre Wert ist $e^(0.5) = 1.648721 dots$ Jedes neue Glied verkleinert den Fehler etwa um den Faktor zehn. Drei Fragen bleiben, und sie sind der Inhalt dieses Kapitels: *Woher kommen die Zahlen* $1, 1, 1/2, 1/6, 1/24$? *Wie gross ist der Fehler*, wenn man den wahren Wert nicht kennt? Und was passiert, wenn man *nie aufhört*?

=== Ableitungen bestimmen die Koeffizienten

#idee[Welches Polynom vom Grad $n$ passt am besten zu $f$ in der Nähe von $x_0$? Die Antwort: das Polynom, das mit $f$ im Punkt $x_0$ übereinstimmt *und* dieselbe Steigung, dieselbe Krümmung und so weiter bis zur $n$-ten Ableitung hat.]

Für $P(x) = a_0 + a_1 x + a_2 x^2 + dots + a_n x^n$ (Entwicklung um $0$) gilt:
$ P(0) = a_0, quad P'(0) = a_1, quad P''(0) = 2 a_2, quad P'''(0) = 3 dot 2 dot a_3, quad dots, quad P^((k))(0) = k! a_k. $
Jeder Koeffizient bestimmt genau eine Ableitung im Entwicklungspunkt. Fordert man $P^((k))(0) = f^((k))(0)$, so folgt
$ a_k = (f^((k))(0))/k!. $

Am Polynom vierten Grades sieht man, woher die Fakultät kommt. Man leitet ab und setzt jedes Mal $x = 0$ ein. Alle Glieder, die noch ein $x$ enthalten, verschwinden dann, und genau eines bleibt übrig:
$ P(x) &= a_0 + a_1 x + a_2 x^2 + a_3 x^3 + a_4 x^4 && quad => P(0) = a_0 \
  P'(x) &= a_1 + 2 a_2 x + 3 a_3 x^2 + 4 a_4 x^3 && quad => P'(0) = a_1 \
  P''(x) &= 2 a_2 + 3 dot 2 a_3 x + 4 dot 3 a_4 x^2 && quad => P''(0) = 2 a_2 \
  P'''(x) &= 3 dot 2 a_3 + 4 dot 3 dot 2 a_4 x && quad => P'''(0) = 6 a_3 \
  P^((4))(x) &= 4 dot 3 dot 2 a_4 && quad => P^((4))(0) = 24 a_4 $
Beim $k$-maligen Ableiten von $x^k$ rutscht der Exponent nacheinander nach vorn: $k (k - 1) dots 2 dot 1 = k!$. Darum muss man durch $k!$ teilen.

#merke[*Warum $(x - x_0)$ statt $x$?* Will man das Polynom um einen anderen Punkt $x_0$ bauen, schreibt man es in Potenzen von $(x - x_0)$. Dann verschwinden beim Einsetzen von $x = x_0$ wieder alle Glieder bis auf eines, und die Rechnung von oben funktioniert unverändert: $a_k = f^((k))(x_0)\/k!$. Die Grösse $x - x_0$ ist der *Abstand vom bekannten Punkt*. Je kleiner er ist, desto besser die Näherung.]

#intu[*Wo ist das Auto in einer Sekunde?* Kennst du nur den Ort, ist die beste Schätzung: am selben Ort ($P_0$). Kennst du auch die Geschwindigkeit $v$, schätzt du Ort $+ v t$ ($P_1$). Kennst du zusätzlich die Beschleunigung $a$, wird es Ort $+ v t + 1/2 a t^2$ ($P_2$), die Formel aus der Physik. Jede weitere Ableitung macht die Vorhersage genauer, und je weiter man in die Zukunft schaut, desto mehr Ableitungen braucht man. Genau das ist ein Taylorpolynom: eine Vorhersage aus dem, was man an einer einzigen Stelle über die Funktion weiss.]

=== Taylorpolynom

#defn[Taylorpolynom vom Grad $n$ um $x_0$][
  $ P_n (x) &= sum_(k=0)^n (f^((k))(x_0))/k! (x - x_0)^k \
    &= f(x_0) + f'(x_0)(x - x_0) + (f''(x_0))/2! (x - x_0)^2 + dots + (f^((n))(x_0))/n! (x - x_0)^n $
  $P_1$ ist die Tangente, $P_2$ die Schmiegparabel.
]

#fg("a05_exp", [$e^x$ und seine Taylorpolynome um $0$. Alle gehen durch $(0, 1)$, und jedes weitere Glied verbessert die Näherung.], w: 56%)

#alltag[
  - *Taschenrechner und Computer* können nur addieren und multiplizieren. Um $sin x$ oder $e^x$ zu berechnen, werten sie (nach geschickter Reduktion des Arguments) ein Polynom aus, das aus der Taylorreihe stammt.
  - *Einstein und Newton:* Die Energie eines bewegten Körpers ist nach der Relativitätstheorie $E = m c^2 (1 - v^2\/c^2)^(-1\/2)$. Mit $(1 + x)^alpha approx 1 + alpha x$ wird daraus $E approx m c^2 + 1/2 m v^2$. Das zweite Glied ist die bekannte Bewegungsenergie: Newtons Physik ist das Taylorpolynom der Relativitätstheorie für kleine Geschwindigkeiten.
  - *Gleichgewicht:* In der Nähe einer stabilen Lage ist jede Kraft ungefähr linear in der Auslenkung (das Taylorglied 1. Grades). Deshalb gilt das Hookesche Gesetz $F = -c x$ für fast jede Feder und jede Struktur, solange die Verformung klein ist.
]

#rezept[Taylorpolynom berechnen][
  + Ableitungen $f, f', f'', dots, f^((n))$ bestimmen.
  + Im Entwicklungspunkt $x_0$ auswerten.
  + Durch $k!$ teilen und mit $(x - x_0)^k$ multiplizieren.
  + *Oft schneller:* bekannte Reihen einsetzen, multiplizieren, substituieren (siehe unten). Ableiten ist bei Produkten und Verkettungen sehr fehleranfällig.
]

#bsp[$P_2$ von $sqrt(x)$ um $x_0 = 4$][
  $f(4) = 2$. $f'(x) = 1/(2 sqrt(x))$, $f'(4) = 1\/4$. $f''(x) = -1/(4 x^(3\/2))$, $f''(4) = -1\/32$.
  $ P_2(x) = 2 + 1/4 (x - 4) - 1/64 (x - 4)^2. $
  *Anwendung:* $sqrt(4.2) approx 2 + 0.05 - 0.000625 = 2.049375$. Der exakte Wert ist $2.049390 dots$
]

==== Die Koeffizienten mit einer Tabelle finden

Wenn man die allgemeine Formel für alle Koeffizienten sucht, rechnet man einige Ableitungen aus, ohne die Zahlen zusammenzufassen, und sucht das Muster.

#bsp[$ln(1 + x)$ um $x_0 = 0$][
  #table(columns: (auto, 1fr, auto, auto), stroke: none, inset: (x: 5pt, y: 6pt), align: (center, left, right, right),
    [*$k$*], [*$f^((k))(x)$*], [*$f^((k))(0)$*], [*$a_k = f^((k))(0)\/k!$*],
    table.hline(stroke: 0.4pt),
    [$0$], [$ln(1 + x)$], [$0$], [$0$],
    [$1$], [$(1 + x)^(-1)$], [$1$], [$1$],
    [$2$], [$-1 dot (1 + x)^(-2)$], [$-1$], [$-1\/2$],
    [$3$], [$+1 dot 2 dot (1 + x)^(-3)$], [$2$], [$1\/3$],
    [$4$], [$-1 dot 2 dot 3 dot (1 + x)^(-4)$], [$-6$], [$-1\/4$],
  )
  *Muster:* Das Vorzeichen wechselt, also $(-1)^(k+1)$. Im Zähler steht $(k - 1)!$. Für $k >= 1$ gilt damit
  $ f^((k))(0) = (-1)^(k+1) (k - 1)!, wide a_k = ((-1)^(k+1) (k - 1)!)/k! = (-1)^(k+1)/k. $
  Gekürzt wurde mit $k! = k dot (k - 1)!$. Also $ln(1 + x) = x - x^2/2 + x^3/3 - x^4/4 + dots$
]

=== Restglied: Wie gut ist die Näherung?

#satz[Taylorformel mit Restglied nach Lagrange][Ist $f$ $(n+1)$-mal differenzierbar, so gilt $f(x) = P_n (x) + R_n (x)$ mit
$ R_n (x) = (f^((n+1))(xi))/(n + 1)! (x - x_0)^(n+1) $
für ein $xi$ zwischen $x_0$ und $x$.]

#intu[Das Restglied sieht aus wie das nächste Glied der Reihe, nur wird die Ableitung an einer unbekannten Zwischenstelle $xi$ ausgewertet. Für $n = 0$ ist das genau der Mittelwertsatz. Um den Fehler abzuschätzen, setzt man für $|f^((n+1))(xi)|$ den grössten Wert ein, den die Ableitung zwischen $x_0$ und $x$ haben kann.]

#bsp[Fehlerabschätzung][
  Wie genau ist $e^(0.1) approx P_2(0.1) = 1 + 0.1 + 0.005 = 1.105$?
  $ |R_2| = (e^xi)/3! dot 0.1^3 quad "mit" 0 < xi < 0.1, quad "also" |R_2| <= e^(0.1)/6 dot 0.001 < 3/6 dot 0.001 = 0.0005. $
  (Wir haben $e^(0.1) < 3$ grob abgeschätzt.) Der wahre Fehler ist $1.10517 - 1.105 = 0.00017$.
]

==== Was bedeutet $xi$, und wie schätzt man den Fehler ab?

Die Zahl $xi$ (griechisch «xi») liegt irgendwo zwischen $x_0$ und $x$. *Man kennt sie nicht und muss sie auch nicht kennen.* Man fragt nur: Wie gross kann die Ableitung dort *höchstens* sein? Daraus folgt eine sichere obere Schranke für den Fehler.

#rezept[Fehlerschranke mit dem Restglied][
  + Die *nächste* Ableitung $f^((n+1))$ bestimmen (eine mehr, als im Polynom steckt).
  + Eine Zahl $M$ finden mit $|f^((n+1))(xi)| <= M$ für *alle* $xi$ zwischen $x_0$ und $x$. Lieber grosszügig und einfach abschätzen als genau und kompliziert. Für $sin$ und $cos$ geht immer $M = 1$.
  + Einsetzen: $display(|R_n (x)| <= M/(n + 1)! |x - x_0|^(n+1)).$
]

#bsp[$sin(0.5)$ mit Schranke][
  $sin x approx x - x^3\/6$, also $sin(0.5) approx 0.5 - 0.020833 = 0.479167$.

  Weil das $x^4$-Glied des Sinus null ist, ist dieses Polynom gleichzeitig $P_3$ und $P_4$. Man darf also das schärfere Restglied $R_4$ nehmen. Die fünfte Ableitung ist $cos$, also $M = 1$:
  $ |R_4| <= 1/5! dot 0.5^5 = 0.03125/120 = 0.00026. $
  Somit liegt $sin(0.5)$ sicher zwischen $0.47891$ und $0.47943$. Tatsächlich ist $sin(0.5) = 0.479426$.
]

#bsp[Wie viele Glieder braucht man?][
  Gesucht ist $e = e^1$ mit einem Fehler unter $0.001$. Alle Ableitungen sind $e^x$, und für $0 < xi < 1$ gilt $e^xi < 3$. Also
  $ |R_n (1)| <= 3/(n + 1)!. $
  Jetzt probiert man $n$ durch:
  $ n = 5: quad 3/720 = 0.0042 quad "(zu gross)", wide n = 6: quad 3/5040 = 0.0006 quad "(genügt)". $
  $ P_6 (1) = 1 + 1 + 1/2 + 1/6 + 1/24 + 1/120 + 1/720 = 2.71806. $
  Der wahre Wert ist $2.71828$.
]

#bsp[Bis zu welchem Winkel gilt $sin x approx x$?][
  $x$ ist das Polynom $P_2$ (das $x^2$-Glied ist null). Mit $M = 1$:
  $ |R_2| <= (|x|^3)/6 < 0.001 quad <=> quad |x|^3 < 0.006 quad <=> quad |x| < 0.18. $
  Bis etwa $10 degree$ ist der Fehler also kleiner als $0.001$. Deshalb darf man beim Pendel für kleine Ausschläge $sin phi approx phi$ setzen.
]

#trick[Bei alternierenden Reihen geht es schneller][
  Wechseln die Glieder das Vorzeichen und werden ihre Beträge immer kleiner (gegen $0$), so ist der Fehler höchstens so gross wie das *erste weggelassene Glied* (Leibniz-Kriterium). Man braucht dann weder $xi$ noch $M$. Bei $sin(0.5)$: erstes weggelassenes Glied $0.5^5\/120 = 0.00026$, dieselbe Schranke wie oben.
]

=== Taylorreihe

#defn[Taylorreihe][Das «Taylorpolynom vom Grad unendlich»:
$ f(x) = sum_(k=0)^oo (f^((k))(x_0))/k! (x - x_0)^k. $
Sie stellt $f$ dort dar, wo sie konvergiert und das Restglied gegen $0$ geht. Bei allen Funktionen in dieser Vorlesung ist das innerhalb des Konvergenzradius der Fall.]

Ein *Taylorpolynom* hat endlich viele Glieder und ist eine Näherung. Die *Taylorreihe* hat unendlich viele, und dann stellen sich zwei Fragen nacheinander:
+ *Konvergiert die Reihe* bei diesem $x$ überhaupt? Das beantwortet der Konvergenzradius (Kapitel 11).
+ Wenn ja: *Ist ihr Wert wirklich $f(x)$?* Das ist der Fall genau dann, wenn $R_n (x) -> 0$ für $n -> oo$.

#bsp[Warum $e^x$ wirklich gleich seiner Reihe ist][
  Für ein festes $x$ liegt $xi$ zwischen $0$ und $x$, also $e^xi <= e^(|x|)$. Damit
  $ |R_n (x)| <= e^(|x|) dot (|x|^(n+1))/(n + 1)! -> 0 quad "für" n -> oo, $
  denn die Fakultät wächst schneller als jede Potenz (Kapitel 1). Also gilt $e^x = sum x^k\/k!$ für *jedes* $x in RR$.
]

#warum[Die zweite Frage ist nicht überflüssig][
  Die Funktion $f(x) = e^(-1\/x^2)$ mit $f(0) = 0$ ist bei $0$ so unglaublich flach, dass *alle* Ableitungen dort null sind. Ihre Taylorreihe ist also $0 + 0 + 0 + dots$ und konvergiert überall, aber gegen die falsche Funktion: Für $x != 0$ ist $f(x) > 0$. In dieser Vorlesung kommen solche Fälle sonst nicht vor, aber es zeigt, dass «Reihe konvergiert» und «Reihe ist gleich $f$» zwei verschiedene Aussagen sind.
]

#formel[Die wichtigsten Taylorreihen (um $x_0 = 0$)][
  #table(columns: (1fr, auto), stroke: none, inset: (x: 4pt, y: 5pt),
    [$display(e^x = sum_(k=0)^oo x^k/k! = 1 + x + x^2/2! + x^3/3! + dots)$], [$x in RR$],
    [$display(sin x = sum_(k=0)^oo (-1)^k x^(2k+1)/(2k+1)! = x - x^3/3! + x^5/5! - dots)$], [$x in RR$],
    [$display(cos x = sum_(k=0)^oo (-1)^k x^(2k)/(2k)! = 1 - x^2/2! + x^4/4! - dots)$], [$x in RR$],
    [$display(sinh x = x + x^3/3! + x^5/5! + dots), quad display(cosh x = 1 + x^2/2! + x^4/4! + dots)$], [$x in RR$],
    [$display(1/(1 - x) = sum_(k=0)^oo x^k = 1 + x + x^2 + dots)$], [$|x| < 1$],
    [$display(ln(1 + x) = sum_(k=1)^oo (-1)^(k+1) x^k/k = x - x^2/2 + x^3/3 - dots)$], [$-1 < x <= 1$],
    [$display(arctan x = sum_(k=0)^oo (-1)^k x^(2k+1)/(2k+1) = x - x^3/3 + x^5/5 - dots)$], [$|x| <= 1$],
    [$display((1 + x)^alpha = sum_(k=0)^oo binom(alpha, k) x^k = 1 + alpha x + (alpha(alpha - 1))/2! x^2 + dots)$], [$|x| < 1$],
  )
]

#merke[*Symmetrie:* Bei einer ungeraden Funktion ($sin$, $tan$, $arctan$, $sinh$) fehlen alle geraden Potenzen, bei einer geraden Funktion ($cos$, $cosh$) alle ungeraden (Entwicklung um $0$). Das ist eine schnelle Kontrolle.]

#bsp[Die Binomialreihe benutzen: $sqrt(1 + x)$][
  Für beliebiges $alpha$ ist $binom(alpha, k)$ so definiert: oben $k$ Faktoren, die bei $alpha$ beginnen und je um $1$ kleiner werden, unten $k!$:
  $ binom(alpha, k) = (alpha (alpha - 1) dots (alpha - k + 1))/k!, wide binom(alpha, 0) = 1. $
  Für $sqrt(1 + x) = (1 + x)^(1\/2)$ ist $alpha = 1\/2$:
  $ binom(1\/2, 1) &= 1/2 \
    binom(1\/2, 2) &= (1\/2 dot (-1\/2))/2 = -1/8 \
    binom(1\/2, 3) &= (1\/2 dot (-1\/2) dot (-3\/2))/6 = 1/16 $
  $ sqrt(1 + x) = 1 + x/2 - x^2/8 + x^3/16 - dots $
  Probe mit $x = 0.2$: $1 + 0.1 - 0.005 + 0.0005 = 1.0955$. Der wahre Wert ist $sqrt(1.2) = 1.09545$.
]

=== Taylorreihen mit bekannten Reihen

#trick[Nicht ableiten, sondern umformen][Man bringt die Funktion in die Form einer bekannten Reihe, meist der geometrischen $1\/(1 - q)$ oder $ln(1 + z)$, und setzt den passenden Ausdruck für $q$ bzw. $z$ ein. Das ist schneller und liefert direkt die allgemeine Formel für alle Koeffizienten.]

#bsp[$1\/(2x + 5)$ um $x_0 = -1$][
  Ziel: Form $c dot 1/(1 - q)$ mit $q$ proportional zu $(x - x_0) = (x + 1)$.
  $ 1/(2x + 5) = 1/(2(x + 1) + 3) = 1/3 dot 1/(1 + 2/3 (x + 1)) = 1/3 dot 1/(1 - q), quad q = -2/3 (x + 1). $
  Geometrische Reihe einsetzen:
  $ 1/(2x + 5) = 1/3 sum_(k=0)^oo (-2/3)^k (x + 1)^k = sum_(k=0)^oo (-2)^k/3^(k+1) (x + 1)^k. $
  *Konvergenz:* $|q| < 1 <=> |x + 1| < 3\/2$, also $rho = 3\/2$. Das ist genau der Abstand von $x_0 = -1$ zur Polstelle $x = -5\/2$.
]

#bsp[$ln x$ um $x_0 = 3$][
  Ziel: Form $ln(1 + z)$ mit $z$ proportional zu $(x - 3)$.
  $ ln x = ln(3 + (x - 3)) = ln(3 (1 + (x - 3)/3)) = ln 3 + ln(1 + (x - 3)/3). $
  Reihe von $ln(1 + z)$ mit $z = (x - 3)\/3$ einsetzen:
  $ ln x = ln 3 + sum_(k=1)^oo (-1)^(k+1) 1/k ((x - 3)/3)^k = ln 3 + (x - 3)/3 - (x - 3)^2/18 + (x - 3)^3/81 - dots $
  *Konvergenzradius* mit der Formel, $a_k = (-1)^(k+1)\/(k 3^k)$:
  $ |a_k/a_(k+1)| = ((k + 1) 3^(k+1))/(k 3^k) = 3 (k + 1)/k -> 3. $
  Also $rho = 3$, Konvergenz für $|x - 3| < 3 <=> 0 < x < 6$. (Am rechten Rand $x = 6$ konvergiert die Reihe sogar noch, nach Leibniz.)
  #align(center, image("figs/a05_ln.svg", width: 72%))
  Im Bild sieht man es: Innerhalb von $(0, 6)$ schmiegen sich die Polynome immer besser an $ln x$. Ausserhalb laufen sie weg, egal wie hoch der Grad ist.
]

#trick[Konvergenzradius ohne Rechnung][In den allermeisten Fällen ist der Konvergenzradius der *Abstand vom Entwicklungspunkt zur nächsten Stelle, an der $f$ «kaputt» ist*: Polstelle, Definitionslücke, Rand des Definitionsbereichs. Bei $ln x$ um $3$: nächste Problemstelle $x = 0$, Abstand $3$. Bei $1\/(2x + 5)$ um $-1$: Pol bei $-5\/2$, Abstand $3\/2$.

Vorsicht: Die Problemstelle kann auch komplex sein. $1\/(1 + x^2)$ ist auf ganz $RR$ harmlos, hat aber $rho = 1$ um $0$, weil der Nenner bei $x = plus.minus i$ null wird.]

#bsp[Produkte und Verkettungen][
  - $x^2 e^(-x) = x^2 (1 - x + x^2/2 - dots) = x^2 - x^3 + x^4/2 - dots$
  - $e^(-x^2) = 1 - x^2 + x^4/2! - x^6/3! + dots$ (in $e^u$ einfach $u = -x^2$ einsetzen).
  - $sin(x)\/x = 1 - x^2/3! + x^4/5! - dots$ (Reihe durch $x$ teilen). Daraus sofort $lim_(x -> 0) sin(x)\/x = 1$.
]

==== Der Werkzeugkasten: aus bekannten Reihen neue bauen

Fast jede Prüfungsaufgabe löst man, ohne eine einzige hohe Ableitung zu bilden. Man nimmt eine Reihe aus der Tabelle und verändert sie. Innerhalb des Konvergenzbereichs ist alles Folgende erlaubt:

#block(breakable: false)[
#table(columns: (auto, 1fr), stroke: none, inset: (x: 6pt, y: 6.5pt), align: (left, left),
  table.hline(stroke: 0.7pt),
  [*Operation*], [*Beispiel*],
  table.hline(stroke: 0.4pt),
  [*Einsetzen* \ $x$ ersetzen], [$display(e^(3x) = sum (3x)^k/k! = 1 + 3x + 9/2 x^2 + dots)$],
  [*Mit $x^m$ malnehmen*], [$display(x^2 cos x = x^2 - x^4/2 + x^6/24 - dots)$],
  [*Addieren*], [$display((e^x + e^(-x))/2 = 1 + x^2/2 + x^4/24 + dots = cosh x)$: die ungeraden Glieder heben sich weg.],
  [*Ableiten* \ Glied für Glied], [$display(dif/(dif x) (x - x^3/6 + x^5/120) = 1 - x^2/2 + x^4/24)$: aus $sin$ wird $cos$.],
  [*Integrieren* \ Glied für Glied], [siehe unten. *Konstante nicht vergessen:* beide Seiten bei $x = 0$ vergleichen.],
  table.hline(stroke: 0.7pt),
)
]

#bsp[$arctan x$ durch Integrieren][
  Die Reihe von $arctan$ direkt zu bestimmen wäre mühsam. Seine *Ableitung* ist aber einfach, und sie ist eine geometrische Reihe mit $q = -x^2$:
  $ dif/(dif x) arctan x = 1/(1 + x^2) = 1 - x^2 + x^4 - x^6 + dots quad (|x| < 1). $
  Gliedweise integrieren:
  $ arctan x = C + x - x^3/3 + x^5/5 - x^7/7 + dots $
  Bei $x = 0$ ist $arctan 0 = 0$, also $C = 0$.
]

#bsp[Ein Integral, das anders nicht geht][
  Gesucht ist $integral_0^1 (sin x)\/x dif x$. Der Integrand hat keine elementare Stammfunktion. Mit der Reihe wird der Integrand zum Polynom:
  $ integral_0^1 (sin x)/x dif x &= integral_0^1 (1 - x^2/6 + x^4/120 - x^6/5040 + dots) dif x \
    &= 1 - 1/18 + 1/600 - 1/35280 + dots $
  Die Reihe alterniert. Nach drei Gliedern ($0.94611$) ist der Fehler höchstens $1\/35280 = 0.00003$.
]

#trick[Hohe Ableitungen aus der Reihe ablesen][
  Der Koeffizient vor $(x - x_0)^k$ ist $a_k = f^((k))(x_0)\/k!$. Umgestellt:
  $ f^((k))(x_0) = k! dot a_k. $
  *Beispiel:* Gesucht ist $f^((10))(0)$ für $f(x) = e^(-x^2)$. Aus $e^(-x^2) = sum (-x^2)^m\/m!$ gehört $x^(10)$ zu $m = 5$, also $a_(10) = -1\/5!$. Damit
  $ f^((10))(0) = -(10!)/(5!) = -30240. $
  Kommt eine Potenz in der Reihe nicht vor, ist die entsprechende Ableitung $0$ (hier alle ungeraden).
]

=== Koeffizientenvergleich

#bsp[Taylorreihe von $tan x$ um $0$][
  $tan$ abzuleiten wird schnell mühsam. Stattdessen: $tan x = sin x \/ cos x$, also $tan x dot cos x = sin x$. Da $tan$ ungerade ist, setzen wir gleich nur ungerade Potenzen an:
  $ (a_1 x + a_3 x^3 + a_5 x^5 + dots)(1 - x^2/2 + x^4/24 - dots) = x - x^3/6 + x^5/120 - dots $
  Ausmultiplizieren und Koeffizienten gleicher Potenzen vergleichen:
  - $x^1$: $a_1 = 1$.
  - $x^3$: $a_3 - a_1\/2 = -1\/6$, also $a_3 = 1\/2 - 1\/6 = 1\/3$.
  - $x^5$: $a_5 - a_3\/2 + a_1\/24 = 1\/120$, also $a_5 = 1/120 + 1/6 - 1/24 = (1 + 20 - 5)/120 = 2/15$.
  $ tan x = x + x^3/3 + (2 x^5)/15 + dots $
  (Die Vorlage setzt auch die geraden Koeffizienten an und zeigt, dass sie $0$ sind. Mit dem Symmetrie-Argument spart man diese Arbeit.)
]

#bsp[Quotient: $sin(x)\/e^x$ um $0$][
  Ansatz $sin(x)\/e^x = a_0 + a_1 x + a_2 x^2 + a_3 x^3 + dots$, also $sin x = (a_0 + a_1 x + a_2 x^2 + a_3 x^3 + dots) dot e^x$:
  $ x - x^3/6 + dots = (a_0 + a_1 x + a_2 x^2 + a_3 x^3 + dots)(1 + x + x^2/2 + x^3/6 + dots). $
  Koeffizienten gleicher Potenzen vergleichen (Cauchy-Produkt):
  - $x^0$: $0 = a_0$, also $a_0 = 0$.
  - $x^1$: $1 = a_0 + a_1$, also $a_1 = 1$.
  - $x^2$: $0 = a_0\/2 + a_1 + a_2$, also $a_2 = -1$.
  - $x^3$: $-1\/6 = a_0\/6 + a_1\/2 + a_2 + a_3$, also $a_3 = -1/6 - 1/2 + 1 = 1/3$.
  $ sin(x)/e^x = x - x^2 + x^3/3 + dots $
  *Kontrolle auf einem zweiten Weg:* $sin(x)\/e^x = sin(x) dot e^(-x) = (x - x^3/6)(1 - x + x^2/2) + dots = x - x^2 + (1/2 - 1/6) x^3 + dots$ #sym.checkmark
]

=== Grenzwerte mit Taylor

#trick[Grenzwerte mit Taylorreihen][Bei Grenzwerten $x -> 0$ der Form $0\/0$ ersetzt man jede Funktion durch die ersten Glieder ihrer Taylorreihe. Was übrig bleibt, ist ein Bruch aus Polynomen, und der niedrigste Grad entscheidet. Oft viel schneller als mehrfaches l'Hôpital.]

#bsp[Grenzwerte mit Taylor][
  $ lim_(x -> 0) (x - sin x)/x^3 = lim_(x -> 0) (x - (x - x^3\/6 + x^5\/120 - dots))/x^3 = lim_(x -> 0) (x^3\/6 - x^5\/120 + dots)/x^3 = 1/6. $
  $ lim_(x -> 0) (cos x - 1 + x^2\/2)/x^4 = lim_(x -> 0) (x^4\/24 - x^6\/720 + dots)/x^4 = 1/24. $
  Mit l'Hôpital bräuchte man für den zweiten Grenzwert viermal Ableiten.
]

#bsp[Ausführlich: welche Glieder überleben?][
  $ lim_(x -> 0) (e^(x^2) - 1 - x sin x)/x^4 $
  Der Nenner hat Grad $4$, also braucht jeder Teil des Zählers alle Glieder bis $x^4$:
  $ e^(x^2) &= 1 + x^2 + x^4/2 + dots \
    x sin x &= x (x - x^3/6 + dots) = x^2 - x^4/6 + dots $
  Einsetzen und nach Potenzen ordnen:
  $ e^(x^2) - 1 - x sin x &= (1 - 1) + (x^2 - x^2) + (x^4/2 + x^4/6) + dots \
    &= 2/3 x^4 + dots $
  Nach dem Kürzen mit $x^4$ bleibt der Grenzwert $2\/3$. Alle weiteren Glieder enthalten noch ein $x$ und gehen gegen $0$.
]

#rezept[Wie viele Glieder braucht man?][So viele, bis nach dem Kürzen ein Glied übrig bleibt, das nicht verschwindet. Steht im Nenner $x^4$, muss man im Zähler alle Reihen mindestens bis $x^4$ mitnehmen.]

=== Überblick: Welche Aufgabe, welcher Weg?

#block(breakable: false)[
#table(columns: (1fr, 1.25fr), stroke: none, inset: (x: 6pt, y: 6pt), align: (left, left),
  table.hline(stroke: 0.7pt),
  [*Gefragt ist*], [*Weg*],
  table.hline(stroke: 0.4pt),
  [Taylorpolynom kleinen Grades, einfache Funktion], [ableiten, bei $x_0$ einsetzen, durch $k!$ teilen],
  [Produkt, Verkettung, Bruch], [bekannte Reihen einsetzen und ausmultiplizieren],
  [ganze Reihe mit allgemeinem Glied], [auf $1\/(1 - q)$, $ln(1 + z)$, $e^u$, $sin u$ umformen; sonst Muster aus der Tabelle],
  [Entwicklungspunkt $x_0 != 0$], [$u = x - x_0$ setzen, also $x = x_0 + u$, und um $u = 0$ entwickeln],
  [Fehler einer Näherung], [Restglied abschätzen; bei alternierender Reihe das erste weggelassene Glied],
  [$f^((k))(x_0)$ für grosses $k$], [Reihe bilden, $k! dot a_k$ ablesen],
  [Grenzwert $0\/0$ oder Integral ohne Stammfunktion], [Reihe einsetzen, kürzen bzw. gliedweise integrieren],
  table.hline(stroke: 0.7pt),
)
]

== Wo man das im Alltag und im Beruf braucht

#alltag[*Wie ein Rechner $sin$ und $exp$ berechnet.* Ein Prozessor kann nur addieren und multiplizieren. Für $sin x$ nimmt er ein Polynom: $sin x approx x - x^3\/6 + x^5\/120 - x^7\/5040$. Für $x = 1$ ergibt das $0.841468$, richtig ist $0.841471$, also ein Fehler in der sechsten Stelle. Mit der Fehlerabschätzung der Taylor-Reihe weiss man ausserdem vorher, wie viele Terme man braucht. Jeder Taschenrechner, jede Grafikkarte und jede Tabellenkalkulation lebt von solchen Polynomen (oder verwandten Verfahren).]

#alltag[*Physik: Näherungen erster Ordnung.* Die kinetische Energie $m v^2\/2$ ist nur der erste Term einer Taylor-Reihe: Die relativistische Energie $(gamma - 1) m c^2$ mit $gamma = 1\/sqrt(1 - v^2\/c^2)$ liefert $m v^2\/2 + 3 m v^4\/(8 c^2) + dots$. Bei $v = 0.01 c$ ist der zweite Term schon um den Faktor $10^(-4)$ kleiner, und Newton genügt. Ähnlich rechnet man die Schwingung eines Pendels oder die Durchbiegung eines Balkens bei kleiner Last in der Praxis mit der ersten Ordnung der Reihe, weil die höheren Terme vernachlässigbar sind.]

#alltag[*Simulationen: Wetter und Crashtests.* Wettermodelle und Crashsimulationen lösen Differentialgleichungen, indem sie den Zustand in kleinen Zeitschritten $h$ weiterschieben: $y(t + h) approx y(t) + h y'(t)$. Das ist die Taylor-Reihe nach dem ersten Term, das Euler-Verfahren. Bessere Verfahren nehmen mehr Terme mit. Wie gross der Fehler pro Schritt ist (proportional zu $h^2$), sagt das Restglied. Darum muss man für eine genaue Prognose die Schritte klein wählen, und darum braucht der Wetterdienst Supercomputer.]

#aufgaben()

#aufg[Taylorpolynom][
  Bestimme das Taylorpolynom 3. Grades von $f(x) = e^x cos x$ um $x_0 = 0$.
][
  Reihen multiplizieren statt dreimal ableiten:
  $ (1 + x + x^2/2 + x^3/6)(1 - x^2/2) = 1 + x + (1/2 - 1/2) x^2 + (1/6 - 1/2) x^3 + dots $
  $ P_3(x) = 1 + x - x^3/3. $
]

#aufg[Taylorreihe mit bekannten Reihen][
  Bestimme die Taylorreihe von $f(x) = x\/(1 + x^2)$ um $0$ und ihren Konvergenzradius. Was ist $f^((7))(0)$?
][
  $ x/(1 + x^2) = x sum_(k=0)^oo (-x^2)^k = sum_(k=0)^oo (-1)^k x^(2k+1) = x - x^3 + x^5 - x^7 + dots $
  Konvergenz für $|x^2| < 1$, also $rho = 1$ (Pole bei $plus.minus i$).

  Der Koeffizient von $x^7$ ist $-1$ und gleichzeitig $f^((7))(0)\/7!$. Also $f^((7))(0) = -7! = -5040$. Ohne Reihe müsste man siebenmal ableiten.
]

#aufg[Grenzwert mit Taylor][
  Berechne $display(lim_(x -> 0) (e^x - 1 - ln(1 + x) - x^2)/x^3)$.
][
  $e^x - 1 = x + x^2/2 + x^3/6 + dots$ und $ln(1 + x) = x - x^2/2 + x^3/3 - dots$. Also
  $ e^x - 1 - ln(1+x) - x^2 = (x - x) + (x^2/2 + x^2/2 - x^2) + (x^3/6 - x^3/3) + dots = -x^3/6 + dots $
  Der Grenzwert ist $-1\/6$.
]

#aufg[Fehlerschranke][
  Berechne $cos(0.3)$ mit $P_2$ um $0$ und gib eine möglichst gute Fehlerschranke an.
][
  $P_2 (0.3) = 1 - 0.09\/2 = 0.955$. Weil das $x^3$-Glied des Kosinus null ist, gilt $P_2 = P_3$, und man darf $R_3$ verwenden. Die vierte Ableitung ist $cos$, also $M = 1$:
  $ |R_3| <= (0.3^4)/4! = 0.0081/24 = 0.00034. $
  Also $cos(0.3) = 0.955 plus.minus 0.00034$. (Wahr: $0.955336$.)
]

#aufg[Hohe Ableitung][
  Bestimme $f^((5))(0)$ für $f(x) = x^3 e^(2x)$.
][
  $ x^3 e^(2x) = x^3 (1 + 2x + (2x)^2/2 + dots) = x^3 + 2 x^4 + 2 x^5 + dots $
  Also $a_5 = 2$ und $f^((5))(0) = 5! dot 2 = 240$.
]

#aufg[Integral mit Reihe][
  Berechne $display(integral_0^(1\/2) e^(-x^2) dif x)$ auf drei Nachkommastellen.
][
  $e^(-x^2)$ hat keine elementare Stammfunktion, aber gliedweise integrieren geht:
  $ integral_0^(1\/2) (1 - x^2 + x^4/2 - x^6/6 + dots) dif x &= [x - x^3/3 + x^5/10 - x^7/42 + dots]_0^(1\/2) \
  &= 0.5 - 0.04167 + 0.00313 - 0.00019 + dots $
  Die Reihe alterniert mit fallenden Gliedern; der Fehler nach drei Gliedern ist kleiner als das vierte Glied $0.00019$. Also $integral approx 0.461$.
]

#kurz[
  - Taylor: $a_k = f^((k))(x_0)\/k!$. Restglied $f^((n+1))(xi)\/(n+1)! dot (x - x_0)^(n+1)$.
  - Taylorreihen aus bekannten Reihen bauen: einsetzen, multiplizieren, ableiten, integrieren. Binomialreihe $(1 + z)^alpha = sum binom(alpha, k) z^k$ für $|z| < 1$.
  - $rho$ = Abstand zur nächsten (auch komplexen) Singularität.
  - Grenzwerte $x -> 0$: Taylor einsetzen, niedrigste Potenz entscheidet.
]
