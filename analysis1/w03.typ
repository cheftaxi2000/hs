#import "lib.typ": *

= Zwischenwertsatz, Transformationen, Umkehrfunktionen und Asymptoten

#woche(3, [I.4–7 · Skript I.31–61])[Was stetige Funktionen garantieren (Zwischenwertsatz, Extremwertsatz), wie sich Graphen verschieben und strecken lassen, wann eine Funktion umkehrbar ist und wie sich ein Graph für grosse $x$ verhält.]

== Was stetige Funktionen können

#satz[Zwischenwertsatz][Ist $f$ stetig auf $[a, b]$ und liegt $c$ zwischen $f(a)$ und $f(b)$, dann gibt es (mindestens) ein $x in [a, b]$ mit $f(x) = c$.

Spezialfall *Nullstellensatz*: Haben $f(a)$ und $f(b)$ verschiedene Vorzeichen, so hat $f$ in $(a, b)$ eine Nullstelle.]

#fg("a01_zws", [Zwischenwertsatz: Wer stetig von $f(a)$ unten nach $f(b)$ oben läuft, muss die Höhe $c$ dazwischen mindestens einmal kreuzen. Hier sogar dreimal.], w: 58%)

#bsp[Existenz einer Lösung][
  Hat $x^5 + x = 1$ eine reelle Lösung? Setze $f(x) = x^5 + x - 1$. Es ist $f(0) = -1 < 0$ und $f(1) = 1 > 0$. $f$ ist stetig (Polynom), also gibt es nach dem Nullstellensatz ein $x in (0, 1)$ mit $f(x) = 0$. Da $f'(x) = 5x^4 + 1 > 0$, ist $f$ streng wachsend, und die Lösung ist sogar eindeutig.
]

#alltag[
  - *Der wackelnde Tisch.* Ein Tisch mit vier gleich langen Beinen wackelt auf unebenem Boden. Dreht man ihn um seine Mitte, steht er irgendwann (spätestens nach einer Vierteldrehung) auf allen vier Beinen. Der Grund ist der Zwischenwertsatz: Man betrachtet, wie weit ein Bein über dem Boden schwebt, als stetige Funktion des Drehwinkels; diese wechselt beim Drehen das Vorzeichen, also hat sie dazwischen eine Nullstelle.
  - *Die Bergwanderung.* Du steigst am Samstag von 8 bis 16 Uhr auf einen Berg und am Sonntag auf demselben Weg von 8 bis 16 Uhr hinunter. Dann gibt es eine Uhrzeit, zu der du an beiden Tagen an genau derselben Stelle warst. (Stell dir beide Wanderungen gleichzeitig vor: Die beiden Personen müssen sich begegnen.)
]

#satz[Satz vom Maximum und Minimum][Eine stetige Funktion auf einem *abgeschlossenen und beschränkten* Intervall $[a, b]$ nimmt dort ein Maximum und ein Minimum an.]

#merke[Beide Voraussetzungen sind nötig. $f(x) = 1\/x$ auf $(0, 1]$ hat kein Maximum (Intervall nicht abgeschlossen), $f(x) = x$ auf $[0, oo)$ auch nicht (nicht beschränkt). Auf $[a, b]$ dagegen ist das Maximum garantiert, und man findet es mit dem Rezept aus Kapitel 5.]

== Transformationen von Graphen

#idee[Aus dem Graphen von $f$ entstehen durch einfache Änderungen der Formel verschobene, gespiegelte und gestreckte Graphen. Wer die sieben Regeln kennt, kann viele Funktionen skizzieren, ohne eine Wertetabelle zu machen. Als Beispiel dient immer $f(x) = 2x^3 - 3x^2 - 6x + 6$ (grau).]

#formel[Die Regeln auf einen Blick][
  #table(columns: (auto, 1fr), stroke: none, inset: (x: 5pt, y: 3.5pt),
    [$-f(x)$], [Spiegelung an der $x$-Achse],
    [$f(-x)$], [Spiegelung an der $y$-Achse],
    [$f(x + a)$], [Verschiebung um $a$ nach *links* ($a > 0$)],
    [$f(x) + b$], [Verschiebung um $b$ nach oben],
    [$f(c x)$], [Stauchung in $x$-Richtung um den Faktor $c$ ($c > 1$), Streckung für $0 < c < 1$],
    [$d dot f(x)$], [Streckung in $y$-Richtung ($d > 1$), Stauchung für $0 < d < 1$],
    [$1 \/ f(x)$], [Kehrwert: Nullstellen werden zu Polen, Pole zu Nullstellen],
  )
]

#merke[*Was innen steht, wirkt umgekehrt.* Änderungen _am Argument_ ($x + a$, $c x$, $-x$) wirken auf die $x$-Richtung, und zwar «verkehrt herum»: $f(x + 2)$ verschiebt nach _links_, $f(2x)$ _staucht_. Der Grund: $f(x + 2)$ erreicht den Wert, den $f$ bei $x = 0$ hat, schon bei $x = -2$. Änderungen _aussen_ ($+ b$, $d dot$) wirken direkt und intuitiv auf die $y$-Richtung.]

#figure(grid(columns: 4, column-gutter: 6pt, row-gutter: 8pt,
  image("figs/a01_t_spx.svg"), image("figs/a01_t_spy.svg"), image("figs/a01_t_vx.svg"), image("figs/a01_t_vy.svg"),
  image("figs/a01_t_sx.svg"), image("figs/a01_t_dx.svg"), image("figs/a01_t_dy.svg"), image("figs/a01_t_kw.svg")),
  caption: [Die sieben Transformationen am Beispiel $f(x) = 2x^3 - 3x^2 - 6x + 6$ (grau). Beim Kehrwert (unten rechts) entsteht an jeder Nullstelle von $f$ eine Polstelle, und wo $f$ gross ist, ist $1\/f$ nahe bei $0$.])

#alltag[In der Audiotechnik sind das alltägliche Operationen an einem Signal $f(t)$: $d dot f(t)$ ist Lautstärke aufdrehen, $f(t - a)$ ist eine Verzögerung (Echo, Delay), $f(2t)$ spielt die Aufnahme doppelt so schnell ab (alles eine Oktave höher, der «Mickey-Mouse-Effekt»), $f(-t)$ spielt sie rückwärts ab. Auch die Umrechnung Celsius in Fahrenheit, $F = 1.8 C + 32$, ist eine Streckung mit anschliessender Verschiebung.]

#bsp[Ausgeschrieben][
  Mit $f_1(x) = 2x^3 - 3x^2 - 6x + 6$:
  - $f_1(x + 2) = 2(x+2)^3 - 3(x+2)^2 - 6(x+2) + 6$: Überall $x$ durch $(x + 2)$ ersetzen, nicht nur beim ersten Term.
  - $f_1(-x) = 2(-x)^3 - 3(-x)^2 - 6(-x) + 6 = -2x^3 - 3x^2 + 6x + 6$.
  - $2 f_1(x) = 4x^3 - 6x^2 - 12x + 12$: Jeder Term wird verdoppelt.
]

#rezept[Mehrere Transformationen nacheinander][
  Für $g(x) = d dot f(c(x + a)) + b$ in dieser Reihenfolge vorgehen: erst in $x$-Richtung verschieben ($a$), dann in $x$-Richtung stauchen ($c$, bezogen auf die verschobene Achse), dann in $y$-Richtung strecken ($d$), zuletzt nach oben verschieben ($b$). Achtung: $f(2x + 4) = f(2(x + 2))$ ist um $2$ nach links verschoben, nicht um $4$!
]

== Injektiv, surjektiv, bijektiv

#idee[Diese drei Wörter beantworten die Frage: Kann man eine Funktion rückgängig machen? Dazu muss jeder Output von genau einem Input kommen. «Injektiv» kümmert sich um «höchstens einer», «surjektiv» um «mindestens einer».]

#intu[*Der Kinosaal.* Die Besucher sind $D$, die Sitzplätze $W$, und $f$ ordnet jedem Besucher seinen Platz zu.
- *Injektiv:* Nie sitzen zwei Besucher auf demselben Platz.
- *Surjektiv:* Kein Platz bleibt leer.
- *Bijektiv:* ausverkauft, und jeder sitzt allein. Nur dann kann man umgekehrt von jedem Platz eindeutig auf seinen Besucher schliessen; das ist die Umkehrfunktion.]

=== Surjektiv

#grid(columns: (1fr, 4.2cm), column-gutter: 12pt, align: horizon,
  defn[Surjektiv][$f: D -> W$ heisst *surjektiv*, wenn jedes Element von $W$ *mindestens einmal* getroffen wird:
  $ forall y in W space exists x in D: quad f(x) = y. $],
  image("figs/a01_m_surj.svg", width: 100%))

#bsp[Surjektivität hängt von der Zielmenge ab][
  #grid(columns: (1fr, 5.4cm), column-gutter: 12pt, align: horizon,
  [
    - $f: RR -> RR$, $f(x) = x$ ist surjektiv: Zu jedem $y$ ist $x = y$ ein Urbild.
    - $g: RR -> RR$, $g(x) = x^2$ ist *nicht* surjektiv: $y = -1.3$ wird nie erreicht, weil $x^2 >= 0$.
    - Aber $g: RR -> RR_0^+$, $g(x) = x^2$ _ist_ surjektiv. Gleiche Formel, andere Zielmenge!
  ],
  image("figs/a01_g_surj.svg", width: 100%))
]

=== Injektiv

#grid(columns: (1fr, 4.2cm), column-gutter: 12pt, align: horizon,
  defn[Injektiv][$f$ heisst *injektiv*, wenn jedes Element von $W$ *höchstens einmal* getroffen wird. Verschiedene Inputs geben verschiedene Outputs:
  $ x_1 != x_2 => f(x_1) != f(x_2). $
  Gleichwertig (und zum Beweisen praktischer): $f(x_1) = f(x_2) => x_1 = x_2$.],
  image("figs/a01_m_inj.svg", width: 100%))

#merke[*Horizontaler-Linien-Test:* $f$ ist injektiv genau dann, wenn jede waagrechte Gerade den Graphen höchstens einmal schneidet. Und: *Jede streng monotone Funktion ist injektiv.* Das ist meist der schnellste Nachweis: Ableitung $> 0$ (oder $< 0$) auf dem ganzen Intervall.]

#bsp[Injektiv oder nicht?][
  #grid(columns: (1fr, 5.4cm), column-gutter: 12pt, align: horizon,
  [
    - $f(x) = x^3$ ist injektiv: Die grüne Linie schneidet den blauen Graphen nur einmal. Beweis: $x_1^3 = x_2^3 => x_1 = x_2$ (dritte Wurzel ist eindeutig).
    - $g(x) = x^2$ auf $RR$ ist nicht injektiv: $g(-sqrt(2)) = g(sqrt(2)) = 2$, zwei rote Punkte auf derselben Höhe.
  ],
  image("figs/a01_g_inj.svg", width: 100%))
]

=== Bijektiv

#grid(columns: (1fr, 4.2cm), column-gutter: 12pt, align: horizon,
  defn[Bijektiv][$f$ heisst *bijektiv*, wenn jedes Element von $W$ *genau einmal* getroffen wird, also wenn $f$ injektiv _und_ surjektiv ist.],
  image("figs/a01_m_bij.svg", width: 100%))

#satz[Bijektiv heisst umkehrbar][$f: D -> W$ besitzt genau dann eine Umkehrfunktion $f^(-1): W -> D$, wenn $f$ bijektiv ist. Durch Einschränken von $D$ (macht injektiv) und Wahl von $W$ als Bild (macht surjektiv) kann man jede Funktion bijektiv machen.]

#bsp[Bijektiv durch Einschränken][
  - $f: RR_0^+ -> RR_0^+$, $f(x) = x^2$ ist bijektiv. Auf $x >= 0$ ist $x^2$ streng wachsend (injektiv), und jedes $y >= 0$ hat das Urbild $sqrt(y)$ (surjektiv). Umkehrfunktion: $f^(-1)(y) = sqrt(y)$.
  - $g: RR_0^+ -> RR_0^+$, $g(x) = sin x$ ist weder injektiv (z. B. $sin 0 = sin pi$) noch surjektiv (Werte $> 1$ und negative Werte fehlen bzw. liegen ausserhalb der Zielmenge).
]

=== Umkehrfunktionen

#defn[Umkehrfunktion][Ist $f: D -> W$ bijektiv, so ist $f^(-1): W -> D$ die Funktion, die jedem $y$ sein eindeutiges Urbild zuordnet:
$ f^(-1)(f(x)) = x quad (forall x in D), wide f(f^(-1)(y)) = y quad (forall y in W). $]

#merke[*Geometrisch* ist der Graph von $f^(-1)$ das Spiegelbild des Graphen von $f$ an der Winkelhalbierenden $y = x$. Liegt $(a, b)$ auf $f$, dann liegt $(b, a)$ auf $f^(-1)$. Definitions- und Wertebereich tauschen die Rollen.]

#fehler[$f^(-1)(x)$ bedeutet die Umkehrfunktion, *nicht* $1\/f(x)$. Insbesondere ist $sin^(-1) x = arcsin x$, nicht $1\/sin x$.]

#alltag[Jedes Messgerät benutzt eine Umkehrfunktion. Ein Temperatursensor liefert eine Spannung $U = f(T)$; angezeigt werden soll aber $T = f^(-1)(U)$. Das geht nur, wenn $f$ im Messbereich streng monoton ist, sonst gehörten zu einer Spannung zwei Temperaturen. Auch Verschlüsselung muss bijektiv sein, sonst kann man nicht eindeutig entschlüsseln. Passwörter speichert man dagegen absichtlich mit einer Funktion, die man praktisch nicht umkehren kann (Hashfunktion).]

#rezept[Umkehrfunktion bestimmen][
  + *Bijektivität sicherstellen:* nötigenfalls $D$ einschränken (auf ein Intervall, auf dem $f$ streng monoton ist) und $W$ als Bild wählen.
  + *Gleichung aufstellen:* $y = f(x)$.
  + *Nach $x$ auflösen:* $x = g(y)$. Bei mehreren Lösungen (z. B. $plus.minus$) diejenige wählen, die in $D$ liegt.
  + *Variablen tauschen:* $f^(-1)(x) = g(x)$.
]

#bsp[Ganzrationale Funktion $f(x) = x^3 - 1$][
  #grid(columns: (1fr, 5.6cm), column-gutter: 12pt, align: horizon,
  [
    *Bijektiv?* Injektiv: $f'(x) = 3x^2 >= 0$ und nur in einem Punkt $0$, also streng wachsend. Surjektiv: $f(x) -> plus.minus oo$ für $x -> plus.minus oo$, und $f$ ist stetig, also wird nach dem Zwischenwertsatz jedes $y in RR$ erreicht. Also $f: RR -> RR$ bijektiv.

    *Auflösen:* $y = x^3 - 1 <=> x^3 = y + 1 <=> x = root(3, y + 1)$.

    *Tauschen:* $f^(-1)(x) = root(3, x + 1)$.

    Probe: $f(f^(-1)(x)) = (root(3, x+1))^3 - 1 = x$. #sym.checkmark
  ],
  image("figs/a01_umkehr1.svg", width: 100%))
]

#bsp[Sinus und Arkussinus][
  #grid(columns: (1fr, 5.6cm), column-gutter: 12pt, align: horizon,
  [
    *Problem:* $sin x$ ist auf $RR$ periodisch, also nicht injektiv.

    *Lösung:* Einschränken auf $[-pi\/2, pi\/2]$. Dort ist $sin$ streng wachsend und nimmt alle Werte in $[-1, 1]$ an:
    $ f: [-pi/2, pi/2] -> [-1, 1], quad f(x) = sin x $
    ist bijektiv. Die Umkehrfunktion heisst *Arkussinus*:
    $ f^(-1) = arcsin: [-1, 1] -> [-pi/2, pi/2]. $
    Genauso: $arccos: [-1, 1] -> [0, pi]$ und $arctan: RR -> (-pi\/2, pi\/2)$.
  ],
  image("figs/a01_umkehr2.svg", width: 100%))
]

#fehler[$arcsin(sin x) = x$ gilt nur für $x in [-pi\/2, pi\/2]$! Beispiel: $arcsin(sin pi) = arcsin 0 = 0 != pi$. Dagegen gilt $sin(arcsin y) = y$ für alle $y in [-1, 1]$.]

== Asymptoten

#idee[Eine Asymptote ist eine einfache Kurve (meist eine Gerade), an die sich der Graph immer enger anschmiegt. Sie zeigt das Verhalten «weit draussen» oder in der Nähe einer Polstelle. Beim Skizzieren sind Asymptoten das Gerüst, in das man den Graphen hineinzeichnet.]

#defn[Asymptote][$g(x)$ heisst *Asymptote* von $f(x)$ für $x -> plus.minus oo$, wenn
$ lim_(x -> plus.minus oo) (f(x) - g(x)) = 0. $
Eine *vertikale Asymptote* $x = a$ liegt vor, wenn $f(x) -> plus.minus oo$ für $x -> a^+$ oder $x -> a^-$.]

#rezept[Asymptoten einer rationalen Funktion $f = p\/q$][
  + *Vertikal:* Nullstellen des Nenners, die sich nicht mit dem Zähler wegkürzen.
  + *Grad Zähler < Grad Nenner:* waagrechte Asymptote $y = 0$.
  + *Grad Zähler = Grad Nenner:* waagrechte Asymptote $y = a_n \/ b_n$ (Verhältnis der Leitkoeffizienten).
  + *Grad Zähler > Grad Nenner:* Polynomdivision $f(x) = Q(x) + R(x)\/q(x)$ mit $deg R < deg q$. Der Rest geht gegen $0$, also ist $Q(x)$ die Asymptote: eine schiefe Gerade, wenn der Zählergrad um $1$ grösser ist, eine Parabel bei $2$ usw.
]

#bsp[Vertikal und waagrecht: $f(x) = 1\/(x - 1)$][
  Nenner null bei $x = 1$, Zähler dort $1 != 0$: vertikale Asymptote $x = 1$. Zählergrad $0$ < Nennergrad $1$: waagrechte Asymptote $y = 0$, denn $lim_(x -> plus.minus oo) 1\/(x-1) = 0$.
]

#bsp[Gleicher Grad: $f(x) = (4x^2 + 3)\/(2x^2 - 1)$][
  $ lim_(x -> plus.minus oo) (4x^2 + 3)/(2x^2 - 1) = lim_(x -> plus.minus oo) (4 + 3\/x^2)/(2 - 1\/x^2) = 4/2 = 2. $
  Waagrechte Asymptote $y = 2$. Vertikale Asymptoten bei $2x^2 - 1 = 0$, also $x = plus.minus 1\/sqrt(2)$.
]

#bsp[Zählergrad grösser: $f(x) = x^2\/(x + 1)$][
  *Polynomdivision* Schritt für Schritt:
  - $x^2 : x = x$. Zurückmultiplizieren: $x(x + 1) = x^2 + x$. Abziehen: $x^2 - (x^2 + x) = -x$.
  - $-x : x = -1$. Zurückmultiplizieren: $-1 dot (x + 1) = -x - 1$. Abziehen: $-x - (-x - 1) = 1$. Rest $1$.
  $ x^2/(x + 1) = x - 1 + 1/(x + 1). $
  Der Rest $1\/(x+1)$ geht für $x -> plus.minus oo$ gegen $0$. Also ist $g(x) = x - 1$ eine *schiefe Asymptote*. Dazu kommt die vertikale Asymptote $x = -1$.
  #align(center, image("figs/a01_asymptote.svg", width: 60%))
  Das Vorzeichen des Rests sagt sogar, von welcher Seite sich der Graph anschmiegt: Für $x -> +oo$ ist $1\/(x+1) > 0$, der Graph liegt _über_ der Asymptote; für $x -> -oo$ darunter.
]

#alltag[
  - *Fallschirmspringer:* Die Geschwindigkeit nähert sich der Endgeschwindigkeit (etwa 200 km/h ohne Schirm), bei der der Luftwiderstand das Gewicht aufhebt. Waagrechte Asymptote.
  - *Kaffee:* Seine Temperatur nähert sich der Raumtemperatur, erreicht sie aber nie ganz.
  - *Stückkosten:* Kostet eine Produktion $F$ Franken Fixkosten plus $c$ pro Stück, sind die Kosten pro Stück $F\/n + c$. Für grosse Stückzahlen nähern sie sich $c$, darunter kommt man nie.
]

#merke[Auch nicht-rationale Funktionen haben Asymptoten: $e^x$ hat $y = 0$ für $x -> -oo$, $arctan x$ hat $y = plus.minus pi\/2$, $ln x$ hat die vertikale Asymptote $x = 0$. Allgemein findet man eine schiefe Asymptote $y = m x + b$ über $m = lim f(x)\/x$ und $b = lim (f(x) - m x)$.]

#aufgaben()

#aufg[Umkehrfunktion][
  Zeige, dass $f: RR -> (0, oo)$, $f(x) = e^(2x + 1)$ bijektiv ist, und bestimme $f^(-1)$.
][
  *Injektiv:* $f'(x) = 2 e^(2x+1) > 0$, also streng wachsend. *Surjektiv:* Zu jedem $y > 0$ löst $x = (ln y - 1)\/2$ die Gleichung $f(x) = y$. Also bijektiv.

  *Umkehrfunktion:* $y = e^(2x+1) <=> ln y = 2x + 1 <=> x = (ln y - 1)\/2$. Tauschen: $f^(-1)(x) = (ln x - 1)\/2$ für $x > 0$.
]

#aufg[Asymptoten][
  Bestimme alle Asymptoten von $f(x) = (2x^2 - 3x + 1)\/(x - 2)$.
][
  *Vertikal:* Nenner null bei $x = 2$; Zähler dort $8 - 6 + 1 = 3 != 0$. Also $x = 2$.

  *Schief:* Zählergrad $2$ > Nennergrad $1$, Polynomdivision:
  $(2x^2 - 3x + 1) : (x - 2) = 2x + 1$ Rest $3$, denn $(2x + 1)(x - 2) = 2x^2 - 3x - 2$ und $2x^2 - 3x + 1 - (2x^2 - 3x - 2) = 3$.
  $ f(x) = 2x + 1 + 3/(x - 2). $
  Schiefe Asymptote $y = 2x + 1$.
]

#kurz[
  - Zwischenwertsatz: stetig auf $[a, b]$ und Vorzeichenwechsel $=>$ Nullstelle. Extremwertsatz: stetig auf $[a, b]$ $=>$ Maximum und Minimum existieren.
  - Transformationen: innen (am $x$) wirkt umgekehrt, aussen direkt.
  - Bijektiv = injektiv + surjektiv = umkehrbar. Umkehrfunktion: nach $x$ auflösen, Variablen tauschen; Graph an $y = x$ spiegeln.
  - $D(f compose h) = {x in D(h) | h(x) in D(f)}$.
  - Asymptoten rationaler Funktionen: Nennernullstellen (vertikal), Gradvergleich, Polynomdivision (schief).
]
