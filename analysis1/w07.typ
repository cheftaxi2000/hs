#import "lib.typ": *

= Polynome, Exponentialfunktion, Logarithmus und Grössenordnungen

#woche(7, [A, II.5–6 · PolyBook, Skript II.35–56])[Polynomgleichungen lösen (auch komplex), Polynomdivision, dann die Exponentialfunktion, der Logarithmus und die Hyperbelfunktionen. Zum Schluss vergleichen wir, wie schnell Funktionen wachsen.]

== Polynomgleichungen

=== Quadratische Gleichungen

#satz[Mitternachtsformel über $CC$][$a z^2 + b z + c = 0$ hat die Lösungen
$ z_(1,2) = (-b plus.minus sqrt(b^2 - 4 a c))/(2a). $
Ist die Diskriminante $D = b^2 - 4 a c < 0$ (bei reellen Koeffizienten), so ist $sqrt(D) = i sqrt(|D|)$, und es gibt zwei *konjugiert komplexe* Lösungen.]

#bsp[$x^2 + 2x + 3 = 0$][
  $ x_(1,2) = (-2 plus.minus sqrt(4 - 12))/2 = (-2 plus.minus sqrt(-8))/2 = (-2 plus.minus i 2 sqrt(2))/2 = -1 plus.minus sqrt(2) i. $
  Die beiden Lösungen sind konjugiert zueinander, wie es bei reellen Koeffizienten sein muss.
]

#bsp[Komplexe Koeffizienten: $z^2 - 2i z - 2 = 0$][
  Die Formel gilt weiter, nur ist die Wurzel jetzt die einer komplexen Zahl:
  $ z = (2i plus.minus sqrt((2 i)^2 + 8))/2 = (2i plus.minus sqrt(-4 + 8))/2 = (2 i plus.minus 2)/2 = plus.minus 1 + i. $
  Hier sind die Lösungen _nicht_ konjugiert: Die Paar-Regel gilt nur bei reellen Koeffizienten. Ist die Diskriminante selbst komplex, berechnet man ihre Wurzel wie im Abschnitt «Wurzelziehen» (Kapitel 6).
]

#trick[Quadratisch ergänzen][Statt der Formel kann man auch ergänzen: $z^2 - 2 i z - 2 = (z - i)^2 - i^2 - 2 = (z - i)^2 - 1 = 0$, also $z - i = plus.minus 1$. Oft schneller und weniger fehleranfällig.]

=== Polynome höherer Ordnung

#satz[Fundamentalsatz der Algebra][Jedes Polynom vom Grad $n >= 1$ hat in $CC$ genau $n$ Nullstellen (mit Vielfachheit gezählt) und zerfällt in Linearfaktoren:
$ p(z) = a_n (z - z_1)(z - z_2) dots (z - z_n). $]

#satz[Konjugierte Paare][Hat ein Polynom *reelle* Koeffizienten, so sind seine Nullstellen entweder reell, oder sie treten in konjugierten Paaren auf: Ist $z_1$ eine Nullstelle, dann auch $overline(z_1)$. Das Produkt $(z - z_1)(z - overline(z_1)) = z^2 - 2 Re(z_1) z + |z_1|^2$ ist ein reelles quadratisches Polynom.]

#warum[Konjugierte Paare][
  Konjugieren ändert reelle Koeffizienten nicht. Aus $p(z_1) = 0$ folgt $0 = overline(p(z_1)) = sum overline(a_k) overline(z_1)^k = sum a_k overline(z_1)^k = p(overline(z_1))$.
]

#merke[Folgerung: Ein reelles Polynom von *ungeradem* Grad hat mindestens eine *reelle* Nullstelle, weil die komplexen Nullstellen paarweise auftreten.]

#alltag[Wie eine Brücke, ein Gebäude oder ein Auto schwingt, steht in den Nullstellen eines Polynoms (dem «charakteristischen Polynom» seiner Schwingungsgleichung). Der Imaginärteil einer Nullstelle ist die Schwingungsfrequenz, der Realteil sagt, ob die Schwingung abklingt (negativ) oder sich aufschaukelt (positiv). Ingenieure prüfen deshalb, dass alle Nullstellen in der linken Halbebene liegen. Dass sie paarweise konjugiert auftreten, kommt daher, dass die Koeffizienten (Massen, Federn, Dämpfer) reell sind.]

#rezept[Alle Nullstellen eines Polynoms finden][
  + Ist eine komplexe Nullstelle $z_1$ gegeben, ist bei reellen Koeffizienten auch $overline(z_1)$ eine. Das Produkt $(z - z_1)(z - overline(z_1))$ ausrechnen (es ist reell).
  + Polynomdivision durch dieses quadratische Polynom.
  + Im Restpolynom Nullstellen *raten*: Bei ganzzahligen Koeffizienten und Leitkoeffizient $1$ sind ganzzahlige Nullstellen Teiler des konstanten Terms. Probiere $plus.minus 1$, $plus.minus 2$, $dots$, auch $plus.minus i$.
  + Gefundene Nullstelle abspalten, wiederholen, bis ein quadratisches Polynom übrig bleibt; dieses mit der Mitternachtsformel lösen.
]

#bsp[$x^5 - 4x^4 + 10x^3 - 14x^2 + 9x - 10 = 0$, gegeben $x_1 = 1 + 2i$][
  *Schritt 1.* Die Koeffizienten sind reell, also ist auch $x_2 = 1 - 2i$ eine Nullstelle. Das Produkt der Faktoren:
  $ (x - (1 + 2 i))(x - (1 - 2 i)) = (x - 1)^2 - (2 i)^2 = x^2 - 2x + 1 + 4 = x^2 - 2x + 5. $
  (Dritte binomische Formel mit $a = x - 1$, $b = 2i$.)

  *Schritt 2.* Polynomdivision:
  $ (x^5 - 4x^4 + 10x^3 - 14x^2 + 9x - 10) : (x^2 - 2x + 5) = x^3 - 2x^2 + x - 2. $
  Kontrolle durch Ausmultiplizieren: $(x^2 - 2x + 5)(x^3 - 2x^2 + x - 2) = x^5 - 4x^4 + 10x^3 - 14x^2 + 9x - 10$. #sym.checkmark

  *Schritt 3.* Nullstellen von $x^3 - 2x^2 + x - 2$ raten. Teiler von $-2$: $plus.minus 1$, $plus.minus 2$. $x = 2$: $8 - 8 + 2 - 2 = 0$. #sym.checkmark Oder man sieht die Faktorisierung durch Gruppieren:
  $ x^3 - 2x^2 + x - 2 = x^2 (x - 2) + (x - 2) = (x^2 + 1)(x - 2). $
  *Schritt 4.* $x^2 + 1 = 0 <=> x = plus.minus i$.

  #grid(columns: (1fr, 5.4cm), column-gutter: 12pt, align: horizon,
  [
    *Alle fünf Nullstellen:*
    $ x_1 = 1 + 2i, quad x_2 = 1 - 2i, quad x_3 = 2, quad x_4 = i, quad x_5 = -i. $
    Rechts der reelle Graph: Er schneidet die $x$-Achse nur einmal, bei $x = 2$. Die vier komplexen Nullstellen sieht man im reellen Bild nicht.
  ],
  image("figs/a03_poly.svg", width: 100%))
]

== Exponentialfunktion, Logarithmus und Hyperbelfunktionen

=== Exponential- und Logarithmusfunktion

$ f(x) = a^x = e^(x ln a), wide log_a x = (ln x)/(ln a). $
Der natürliche Logarithmus $ln$ ist die Umkehrfunktion von $e^x$: $e^(ln x) = x$ für $x > 0$ und $ln(e^x) = x$ für alle $x$.

#grid(columns: (5.6cm, 1fr), column-gutter: 14pt, align: horizon,
  image("figs/a01_explog.svg", width: 100%),
  [
    #formel[Logarithmusregeln][
      $ ln(x y) = ln x + ln y $
      $ ln(x / y) = ln x - ln y $
      $ ln(x^b) = b ln x $
      $ ln 1 = 0, quad ln e = 1 $
    ]
    $e^x$ ist überall positiv und wächst schneller als jede Potenz. $ln x$ existiert nur für $x > 0$ und wächst langsamer als jede Potenz. Die Graphen sind Spiegelbilder an $y = x$.
  ])

#alltag[
  - *Exponentielles Wachstum und Zerfall:* Bakterien, die sich alle 20 Minuten teilen; Zinseszins; radioaktiver Zerfall (C-14 hat eine Halbwertszeit von 5730 Jahren, daraus bestimmt man das Alter von Funden); ein heisser Kaffee, dessen Temperaturunterschied zum Raum exponentiell abnimmt.
  - *Logarithmische Skalen* machen riesige Bereiche handlich, weil der Logarithmus Faktoren in Summanden verwandelt: Dezibel (plus 10 dB heisst zehnfache Schallleistung, plus 3 dB etwa doppelte), der pH-Wert ($-log_(10)$ der Säurekonzentration), die Richterskala bei Erdbeben, Blendenzahlen bei Kameras.
  - *Faustregel 72:* Bei $p$ % Zins verdoppelt sich ein Kapital in etwa $72\/p$ Jahren. Grund: Verdopplung heisst $(1 + p\/100)^n = 2$, also $n = ln 2 \/ ln(1 + p\/100) approx 0.69 dot 100\/p$, mit der Näherung $ln(1 + x) approx x$ aus Kapitel 4.
]

#fehler[$ln(x + y) != ln x + ln y$. Und $ln(x)^2$ ist mehrdeutig: $(ln x)^2 != ln(x^2) = 2 ln x$. Klammern setzen!]

=== Hyperbolische Funktionen

$ sinh x = (e^x - e^(-x))/2, quad cosh x = (e^x + e^(-x))/2, quad tanh x = (sinh x)/(cosh x). $

#grid(columns: (1fr, 6.2cm), column-gutter: 12pt, align: horizon,
  [
    *Woher der Name?* Für Sinus und Kosinus gilt $cos^2 + sin^2 = 1$: Der Punkt $(cos t, sin t)$ liegt auf dem Kreis. Für die hyperbolischen Funktionen gilt
    $ cosh^2 x - sinh^2 x = 1, $
    also liegt $(cosh t, sinh t)$ auf der *Hyperbel* $x^2 - y^2 = 1$. Daher der Name.

    $cosh$ ist gerade und hat sein Minimum $1$ bei $x = 0$. Er beschreibt die Form einer durchhängenden Kette (Kettenlinie). $sinh$ ist ungerade und streng wachsend. $tanh$ läuft von $-1$ nach $1$.
  ],
  image("figs/a01_hyp.svg", width: 100%))

#alltag[Eine Kette, ein Stromkabel zwischen zwei Masten oder ein Seilbahnseil hängt *nicht* als Parabel durch, sondern als Kosinus hyperbolicus, $y = a cosh(x\/a)$, die *Kettenlinie*. Dreht man die Form um, erhält man einen Bogen, in dem nur Druck und keine Biegung herrscht. Deshalb hat der Gateway Arch in St. Louis diese Form, und Gaudí hat seine Gewölbe mit hängenden Ketten entworfen.]

#formel[Identitäten der hyperbolischen Funktionen][
  #table(columns: (1fr, 1fr), stroke: none, inset: (x: 4pt, y: 3pt),
    [$cosh^2 x - sinh^2 x = 1$], [$sinh(-x) = -sinh x, quad cosh(-x) = cosh x$],
    [$sinh(x+y) = sinh x cosh y + cosh x sinh y$], [$cosh(x+y) = cosh x cosh y + sinh x sinh y$],
    [$arsinh x = ln(x + sqrt(x^2 + 1))$], [$arcosh x = ln(x + sqrt(x^2 - 1)), quad x >= 1$],
  )
  Merkhilfe: Die Formeln sehen aus wie die trigonometrischen, nur mit anderen Vorzeichen bei Termen mit zwei $sinh$.
]

#warum[$arsinh x = ln(x + sqrt(x^2 + 1))$][
  Löse $y = sinh x = (e^x - e^(-x))\/2$ nach $x$ auf. Mit $u = e^x > 0$: $2y = u - 1\/u$, also $u^2 - 2 y u - 1 = 0$ und $u = y plus.minus sqrt(y^2 + 1)$. Weil $u > 0$ sein muss, gilt nur das Plus. Also $x = ln u = ln(y + sqrt(y^2+1))$.
]

== Grössenordnungen von Funktionen

#idee[Für grosse $x$ interessiert oft nur, _wie schnell_ etwas wächst, nicht der genaue Wert. Die Landau-Symbole $o$ und $O$ sind eine Kurzschrift dafür: $o$ heisst «verschwindend klein im Vergleich», $O$ heisst «höchstens so gross, bis auf einen Faktor».]

#defn[Klein-o][$f$ ist von *kleinerer Grössenordnung* als $g$ für $x -> oo$, wenn
$ lim_(x -> oo) f(x)/g(x) = 0. $
Man schreibt $f(x) = o(g(x))$ und sagt: $f$ wächst langsamer als $g$.]

#defn[Gross-O][$f(x) = O(g(x))$ für $x -> oo$, wenn $|f(x)\/g(x)|$ beschränkt bleibt, also wenn es ein $C > 0$ gibt mit $|f(x)| <= C |g(x)|$ für grosse $x$. In Worten: $f$ wächst *höchstens so schnell* wie $g$, bis auf einen konstanten Faktor. (Hinreichend: $lim |f\/g| = A$ mit $A < oo$.)]

#fg("a02_wachstum", [Die Rangliste des Wachstums: $ln x << x << x^2 << e^x$. Jede Funktion ist ab einer Stelle für immer kleiner als die nächste.], w: 60%)

#formel[Regeln für $x -> oo$][
  $ ln x = o(x^a) quad (a > 0), wide x^a = o(e^x), wide x^a = o(x^b) quad (a < b), wide e^(a x) = o(e^(b x)) quad (a < b) $
]

#alltag[*Laufzeit von Programmen.* Informatiker beschreiben Algorithmen mit $O$: Ein einfaches Sortierverfahren braucht $O(n^2)$ Schritte, ein gutes $O(n log n)$. Bei einer Million Einträgen sind das $10^(12)$ gegen etwa $2 dot 10^7$ Schritte; bei einer Milliarde Schritten pro Sekunde 17 Minuten gegen 0.02 Sekunden. Und exponentielles Wachstum ist der Grund, warum lange Passwörter sicher sind: Jedes zusätzliche Zeichen multipliziert die Zahl der Möglichkeiten, die ein Angreifer durchprobieren muss.]

#bsp[Grössenordnungen ordnen][
  Ordne nach Wachstum für $x -> oo$:
  $ f_1 = x^3, quad f_2 = e^(5x + 1), quad f_3 = ln(x^3), quad f_4 = ln(e^(x^4) - 2), quad f_5 = ln(x^2). $
  *Vereinfachen hilft:* $f_3 = 3 ln x$, $f_5 = 2 ln x$, und $f_4 approx ln(e^(x^4)) = x^4$, weil die $-2$ neben $e^(x^4)$ keine Rolle spielt.
  - $f_3\/f_5 = (3 ln x)\/(2 ln x) = 3\/2$: gleiche Grössenordnung, $f_3 = O(f_5)$ und umgekehrt.
  - $(ln x)\/x^3 -> 0$: $f_3, f_5 = o(f_1)$.
  - $x^3\/x^4 -> 0$: $f_1 = o(f_4)$.
  - $x^4\/e^(5x+1) -> 0$: $f_4 = o(f_2)$.
  $ e^(5x + 1) >> ln(e^(x^4) - 2) >> x^3 >> ln(x^3) approx ln(x^2) $
  («$approx$» heisst hier: gleiche Grössenordnung.)
]

#bsp[$O$ und $o$ im Vergleich][
  - $3x^2 + 5x = O(x^2)$, denn $(3x^2 + 5x)\/x^2 -> 3 < oo$. Aber nicht $o(x^2)$, da der Grenzwert nicht $0$ ist.
  - $x = o(x^2)$, denn $x \/ x^2 -> 0$. Damit auch $x = O(x^2)$: Aus $o$ folgt immer $O$.
]

#merke[Die Symbole werden auch für $x -> 0$ verwendet, mit umgekehrter Rangliste: Dort ist $x^3 = o(x^2)$, weil kleine Potenzen schneller verschwinden. Das braucht man bei Taylor (Kapitel 12): $sin x = x - x^3\/6 + o(x^4)$.]

== Wo man das im Alltag und im Beruf braucht

#alltag[*Logarithmen: Dezibel, Richter und pH.* Wo Grössen über viele Zehnerpotenzen laufen, misst man den Logarithmus. $+10$ dB heisst zehnmal mehr Schallintensität, $+3$ dB ungefähr doppelt so viel; ein Presslufthammer ($approx 100$ dB) ist deshalb nicht «ein bisschen» lauter als Flüstern ($approx 30$ dB), sondern $10^7$-mal intensiver. Bei der Richterskala bedeutet eine Magnitude mehr $10 times$ grössere Bodenbewegung und rund $32 times$ mehr Energie. Ein pH-Wert um eins kleiner heisst zehnmal mehr $H^+$. Immer, wenn eine Skala logarithmisch ist, steckt diese Funktion dahinter.]

#aufgaben()

#aufg[Quadratische Gleichung][
  Löse $z^2 - (3 + i) z + (2 + 2 i) = 0$.
][
  Diskriminante: $(3 + i)^2 - 4(2 + 2 i) = 9 + 6i - 1 - 8 - 8i = -2i$.

  Wurzel aus $-2i = 2 e^(-i pi\/2)$: $plus.minus sqrt(2) e^(-i pi\/4) = plus.minus (1 - i)$.
  $ z_(1,2) = ((3 + i) plus.minus (1 - i))/2 quad => quad z_1 = 2, quad z_2 = 1 + i. $
  Probe: $z_1 + z_2 = 3 + i$ und $z_1 z_2 = 2 + 2i$ (Satz von Vieta). #sym.checkmark
]

#kurz[
  - Polynom vom Grad $n$: genau $n$ komplexe Nullstellen (mit Vielfachheit). Reelle Koeffizienten: nicht reelle Nullstellen in konjugierten Paaren, also ist ihre Anzahl gerade.
  - Polynomdivision spaltet eine bekannte Nullstelle $x_1$ als Faktor $(x - x_1)$ ab.
  - $e^x$ und $ln x$ sind Umkehrfunktionen; $a^x = e^(x ln a)$. $cosh^2 - sinh^2 = 1$.
  - $ln x << x^a << e^x$ für $x -> oo$. $f = o(g)$: $f\/g -> 0$. $f = O(g)$: $f\/g$ beschränkt.
]
