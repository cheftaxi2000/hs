#import "lib.typ": *

= Taylorpolynome und Taylorreihen

#woche(12, [VIII.3–5 · Skript VIII.8–26])[Jede glatte Funktion lässt sich in der Nähe eines Punktes durch ein Polynom annähern, und viele sind sogar gleich ihrer Taylorreihe. Damit berechnet man Funktionswerte, Grenzwerte und Integrale, die sonst nicht gehen.]

== Taylorpolynome und Taylorreihen

=== Ableitungen bestimmen die Koeffizienten

#idee[Welches Polynom vom Grad $n$ passt am besten zu $f$ in der Nähe von $x_0$? Die Antwort: das Polynom, das mit $f$ im Punkt $x_0$ übereinstimmt *und* dieselbe Steigung, dieselbe Krümmung und so weiter bis zur $n$-ten Ableitung hat.]

Für $P(x) = a_0 + a_1 x + a_2 x^2 + dots + a_n x^n$ (Entwicklung um $0$) gilt:
$ P(0) = a_0, quad P'(0) = a_1, quad P''(0) = 2 a_2, quad P'''(0) = 3 dot 2 dot a_3, quad dots, quad P^((k))(0) = k! a_k. $
Jeder Koeffizient bestimmt genau eine Ableitung im Entwicklungspunkt. Fordert man $P^((k))(0) = f^((k))(0)$, so folgt
$ a_k = (f^((k))(0))/k!. $

#intu[*Wo ist das Auto in einer Sekunde?* Kennst du nur den Ort, ist die beste Schätzung: am selben Ort ($P_0$). Kennst du auch die Geschwindigkeit $v$, schätzt du Ort $+ v t$ ($P_1$). Kennst du zusätzlich die Beschleunigung $a$, wird es Ort $+ v t + 1/2 a t^2$ ($P_2$), die Formel aus der Physik. Jede weitere Ableitung macht die Vorhersage genauer, und je weiter man in die Zukunft schaut, desto mehr Ableitungen braucht man. Genau das ist ein Taylorpolynom: eine Vorhersage aus dem, was man an einer einzigen Stelle über die Funktion weiss.]

=== Taylorpolynom

#defn[Taylorpolynom vom Grad $n$ um $x_0$][
  $ P_n (x) = sum_(k=0)^n (f^((k))(x_0))/k! (x - x_0)^k = f(x_0) + f'(x_0)(x - x_0) + (f''(x_0))/2! (x - x_0)^2 + dots + (f^((n))(x_0))/n! (x - x_0)^n $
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

=== Taylorreihe

#defn[Taylorreihe][Das «Taylorpolynom vom Grad unendlich»:
$ f(x) = sum_(k=0)^oo (f^((k))(x_0))/k! (x - x_0)^k. $
Sie stellt $f$ dort dar, wo sie konvergiert und das Restglied gegen $0$ geht. Bei allen Funktionen in dieser Vorlesung ist das innerhalb des Konvergenzradius der Fall.]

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

#rezept[Wie viele Glieder braucht man?][So viele, bis nach dem Kürzen ein Glied übrig bleibt, das nicht verschwindet. Steht im Nenner $x^4$, muss man im Zähler alle Reihen mindestens bis $x^4$ mitnehmen.]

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
