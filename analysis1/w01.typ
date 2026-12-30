#import "lib.typ": *

= Folgen, Reihen und Grenzwerte

#woche(1, [I.1 · Skript I.3–12])[Hier legen wir die Sprache fest, mit der die ganze Analysis arbeitet: Folgen und ihre Grenzwerte. Fast alles in den späteren Kapiteln (Ableitung, Integral, Potenzreihen) ist am Ende ein Grenzwert.]

== Folgen und Reihen

#idee[Eine Folge ist eine unendliche Liste von Zahlen $a_1, a_2, a_3, dots$ Die wichtigste Frage zu einer Folge ist: _Wohin läuft sie?_ Kommen die Glieder einer festen Zahl beliebig nahe, oder wachsen sie über alle Grenzen, oder springen sie hin und her? Eine Reihe ist die Folge der aufaddierten Glieder. Bei ihr fragt man: Ergibt die unendliche Summe eine endliche Zahl?]

=== Folgen

#defn[Folge][Eine *Folge* ist eine Abbildung $NN -> RR$, $n |-> a_n$. Sie ordnet jeder natürlichen Zahl $n$ eine reelle Zahl $a_n$ zu, das *$n$-te Glied*. Man schreibt $(a_n)_(n in NN)$ oder kurz $(a_n)$.]

Eine Folge kann auf zwei Arten angegeben werden:
- *explizit:* eine Formel für $a_n$, in die man $n$ direkt einsetzt, z. B. $a_n = 2n + 1$;
- *rekursiv:* ein Startwert und eine Vorschrift, wie man aus einem (oder mehreren) Vorgängern das nächste Glied berechnet, z. B. $a_1 = 3$, $a_(n+1) = a_n + 2$.

#bsp[Explizit und rekursiv][
  Explizit $a_n = 2n + 1$ und rekursiv $a_1 = 3$, $a_(n+1) = a_n + 2$ beschreiben dieselbe Folge:
  $ a_1 = 3, quad a_2 = 5, quad a_3 = 7, quad a_4 = 9, quad dots $
  Die explizite Form ist praktischer, wenn man ein weit entferntes Glied braucht ($a_(1000) = 2001$ sofort). Die rekursive Form zeigt besser, _wie_ die Folge entsteht (immer $+2$). Für $a_(1000)$ müsste man rekursiv 999 Schritte gehen.
]

=== Reihen

#defn[Reihe, Partialsumme][Die *$n$-te Partialsumme* einer Folge $(a_k)$ ist die Summe der ersten $n$ Glieder:
$ s_n = sum_(k=1)^n a_k = a_1 + a_2 + dots + a_n. $
Die Folge $(s_n)$ der Partialsummen heisst *Reihe*. Existiert $lim_(n -> oo) s_n = S$, so schreibt man $sum_(k=1)^oo a_k = S$ und nennt die Reihe *konvergent*.]

#intu[Eine «unendliche Summe» kann man nicht ausrechnen, indem man unendlich lange addiert. Man addiert deshalb immer nur endlich viele Glieder, schaut, wohin diese Zwischensummen laufen, und _definiert_ den Wert der Reihe als diesen Grenzwert.]

#bsp[Die Reihe $sum 1\/2^k$][
  #grid(columns: (1fr, 4.2cm), column-gutter: 12pt, align: horizon,
  [
    Zur Folge $a_k = 1 \/ 2^k$ gehört die Reihe
    $ sum_(k=1)^oo 1/2^k = 1/2 + 1/4 + 1/8 + dots $
    Die Partialsummen sind
    $ s_1 = 1/2, quad s_2 = 3/4, quad s_3 = 7/8, quad dots, quad s_n = 1 - 1/2^n. $
    Es fehlt immer genau $1\/2^n$ bis zur $1$, und dieser Rest geht gegen $0$. Also ist $sum_(k=1)^oo 1\/2^k = 1$.

    Das Bild rechts zeigt es: Ein Quadrat mit Fläche $1$ wird immer wieder halbiert. Die Stücke $1\/2, 1\/4, 1\/8, dots$ füllen das ganze Quadrat aus.
  ],
  image("figs/a01_geomquadrat.svg", width: 100%))
]

#alltag[*Achilles und die Schildkröte.* Der griechische Philosoph Zenon behauptete, Achilles könne eine Schildkröte mit Vorsprung nie einholen: Bis er an ihrem Startpunkt ist, ist sie schon ein Stück weiter, bis er dort ist, wieder ein Stück, und so unendlich oft. Die Auflösung ist eine konvergente Reihe. Läuft Achilles zehnmal so schnell und hat die Schildkröte 10 m Vorsprung, braucht er für die unendlich vielen Teilstrecken $10 + 1 + 0.1 + dots = 10\/(1 - 0.1) approx 11.1$ m. Unendlich viele Schritte, aber eine endliche Strecke und eine endliche Zeit.]

=== Monotonie und Beschränktheit

#defn[Monotonie einer Folge][
  #table(columns: (auto, auto, auto), stroke: none, inset: (x: 6pt, y: 3pt),
    [monoton wachsend], [$a_(n+1) >= a_n$], [für alle $n$],
    [streng monoton wachsend], [$a_(n+1) > a_n$], [für alle $n$],
    [monoton fallend], [$a_(n+1) <= a_n$], [für alle $n$],
    [streng monoton fallend], [$a_(n+1) < a_n$], [für alle $n$])
]

#rezept[Monotonie nachweisen][
  + Differenz bilden: $a_(n+1) - a_n$. Ist sie für alle $n$ $>= 0$, wächst die Folge.
  + Bei positiven Gliedern mit Produkten oder Potenzen ist der Quotient oft einfacher: $a_(n+1) \/ a_n >= 1$ heisst wachsend.
  + Bei expliziter Formel $a_n = f(n)$: Ist die Funktion $f$ auf $[1, oo)$ monoton (Ableitung!), so ist es auch die Folge.
]

#defn[Beschränktheit][Eine Folge heisst *nach oben beschränkt*, wenn es eine Zahl $M$ gibt mit $a_n <= M$ für alle $n$. Sie heisst *nach unten beschränkt*, wenn es ein $m$ gibt mit $a_n >= m$ für alle $n$. Ist sie beides, heisst sie *beschränkt*: $|a_n| <= C$ für alle $n$.]

=== Konvergenz und Grenzwert

Was heisst «$a_n$ kommt $L$ beliebig nahe» genau? Die Vorlage schreibt nur $lim_(n -> oo) a_n = L$. Die genaue Definition ist kurz, und wer sie einmal als Bild verstanden hat, versteht alle späteren Grenzwerte.

#defn[Grenzwert einer Folge][Die Folge $(a_n)$ *konvergiert* gegen $L$, wenn es zu jeder noch so kleinen Toleranz $epsilon > 0$ eine Stelle $N$ gibt, ab der alle Glieder näher als $epsilon$ bei $L$ liegen:
$ forall epsilon > 0 quad exists N quad forall n >= N: quad |a_n - L| < epsilon. $
Man schreibt $lim_(n -> oo) a_n = L$ oder $a_n -> L$. Eine Folge ohne Grenzwert heisst *divergent*. Eine Folge mit Grenzwert $0$ heisst *Nullfolge*.]

#fg("a01_epsilon", [Der $epsilon$-Schlauch. Wie schmal man den grünen Streifen um $L$ auch wählt, ab einer Stelle $N$ liegen alle weiteren Glieder darin (rot). Davor (blau) darf die Folge machen, was sie will.], w: 88%)

#intu[Stell dir ein Spiel vor. Dein Gegner nennt eine Toleranz $epsilon$, etwa $0.001$. Du musst eine Stelle $N$ angeben, ab der _alle_ Glieder in den Streifen $(L - epsilon, L + epsilon)$ fallen. Konvergenz heisst: Du gewinnst dieses Spiel für jedes $epsilon$, das der Gegner nennt. Je kleiner $epsilon$, desto grösser wird in der Regel dein $N$.]

#alltag[Die $epsilon$-Definition ist genau das, was in jeder technischen Zeichnung steht: «Bohrung $10 plus.minus 0.01$ mm». Der Kunde gibt die Toleranz $epsilon$ vor, und die Fertigung muss zeigen, dass sie ab einem bestimmten Punkt (nach dem Einfahren der Maschine, also ab $N$) jedes Teil innerhalb dieser Toleranz liefert. Ein Prozess «konvergiert», wenn er jede noch so enge Toleranz irgendwann einhalten kann.]

#bsp[Nachweis mit $epsilon$: $a_n = 1\/n -> 0$][
  Gegeben sei $epsilon > 0$. Wir wollen $|1\/n - 0| = 1\/n < epsilon$. Das gilt genau dann, wenn $n > 1\/epsilon$. Wähle also $N$ als eine natürliche Zahl grösser als $1 \/ epsilon$. Für $epsilon = 0.001$ ist das $N = 1001$. Damit ist $1\/n -> 0$ bewiesen.
]

#rezept[Konvergenz mit $epsilon$ beweisen][
  + Den Grenzwert $L$ vermuten.
  + $|a_n - L|$ hinschreiben und so weit wie möglich vereinfachen.
  + Die Ungleichung $|a_n - L| < epsilon$ *nach $n$ auflösen*.
  + Antworten: «Wähle $N$ grösser als diese Schranke.»
]

#bsp[$a_n = (3n + 1)/(n + 2) -> 3$][
  $ |a_n - 3| &= lr(| (3n + 1 - 3 (n + 2))/(n + 2) |) && quad | "Hauptnenner" \
    &= lr(| (-5)/(n + 2) |) = 5/(n + 2) $
  Jetzt nach $n$ auflösen:
  $ 5/(n + 2) < epsilon quad <=> quad n + 2 > 5/epsilon quad <=> quad n > 5/epsilon - 2. $
  Zum Beispiel für $epsilon = 0.01$: $n > 498$, also $N = 499$. Weil man so zu *jedem* $epsilon$ ein $N$ findet, ist $a_n -> 3$ bewiesen.
]

Wenn die Glieder über jede Schranke wachsen ($forall M space exists N space forall n >= N: a_n > M$), schreibt man $lim a_n = oo$ und sagt, die Folge *divergiert bestimmt* gegen $oo$. Das ist trotzdem Divergenz: $oo$ ist keine Zahl.

==== Wie hängen Konvergenz, Beschränktheit und Monotonie zusammen?

#satz[Zusammenhänge][
  + *Konvergent $=>$ beschränkt.* Ab $N$ liegen alle Glieder im Streifen um $L$; davor gibt es nur endlich viele, und die haben ein grösstes und ein kleinstes.
  + *Monoton und beschränkt $=>$ konvergent.* Eine wachsende Folge, die nie über $M$ kommt, muss sich irgendwo «stauen».
  + *Unbeschränkt $=>$ divergent.* Das ist einfach die Umkehrung von 1.
]

#merke[Die Umkehrungen sind *falsch*. Diese zwei Beispiele solltest du für die Prüfung parat haben:
- Konvergent, aber nicht monoton: $a_n = (-1)^n \/ n$ springt hin und her und geht trotzdem gegen $0$.
- Beschränkt, aber divergent: $a_n = (-1)^n$ bleibt zwischen $-1$ und $1$, springt aber für immer zwischen beiden Werten.]

#fgs(("a01_folge_alt", "a01_folge_pm1"), [Links konvergent, aber nicht monoton. Rechts beschränkt, aber divergent.])

=== Grenzwerte von Folgen berechnen

#satz[Rechenregeln für Grenzwerte][Existieren $lim a_n = A$ und $lim b_n = B$ (als endliche Zahlen), dann gilt
$ lim (a_n plus.minus b_n) = A plus.minus B, quad lim (c dot a_n) = c dot A, quad lim (a_n dot b_n) = A dot B, quad lim a_n / b_n = A / B quad (B != 0). $
Ausserdem darf man den Grenzwert in stetige Funktionen hineinziehen: $lim sqrt(a_n) = sqrt(A)$, $lim e^(a_n) = e^A$ usw.]

#fehler[Die Regeln gelten nur, wenn beide Grenzwerte _endlich_ existieren. Bei den *unbestimmten Formen*
$ oo - oo, quad 0 dot oo, quad oo / oo, quad 0 / 0, quad 1^oo, quad 0^0, quad oo^0 $
kann alles herauskommen. Beispiel: $n - n = 0 -> 0$, aber $n^2 - n -> oo$, obwohl beide Male «$oo - oo$» dasteht. Bei einer unbestimmten Form muss man immer erst umformen.]

#trick[Brüche: durch die höchste Potenz teilen][
  Bei Brüchen aus Polynomen in $n$ teilt man Zähler und Nenner durch die *höchste Potenz des Nenners*. Danach gehen alle Terme der Form $c\/n^k$ gegen $0$, und es bleibt ein bestimmter Ausdruck stehen.
]

#intu[Warum das funktioniert: Für grosse $n$ ist in $7n^3 + 5$ der Summand $5$ völlig bedeutungslos, der Ausdruck ist praktisch $7n^3$. Nur der _führende Term_ zählt. Das Teilen ist die saubere Art, das hinzuschreiben.]

#bsp[Bruch kürzen 1: Zählergrad kleiner][
  $ lim_(n -> oo) (7n^2 + 5)/(2n^3) = lim_(n -> oo) (7/n + 5/n^3)/2 = (0 + 0)/2 = 0. $
  Wir haben durch $n^3$ geteilt (höchste Potenz im Nenner). Faustregel: Ist der Zählergrad kleiner als der Nennergrad, ist der Grenzwert $0$.
]

#bsp[Bruch kürzen 2: gleicher Grad][
  $ lim_(n -> oo) (7n^3 + 5)/(2n^3) = lim_(n -> oo) (7 + 5/n^3)/2 = 7/2. $
  Bei gleichem Grad ist der Grenzwert das Verhältnis der Leitkoeffizienten. Ist der Zählergrad grösser, divergiert der Bruch gegen $plus.minus oo$.
]

#trick[Wurzeln: mit der 3. binomischen Formel erweitern][
  Bei Differenzen mit Wurzeln (Form $oo - oo$ oder $0 dot oo$) erweitert man mit der «Gegen-Summe», damit $(a - b)(a + b) = a^2 - b^2$ die Wurzel verschwinden lässt.
]

#bsp[Wurzeln erweitern][
  Gesucht ist $lim_(n -> oo) n (sqrt(1 + 1/n) - 1)$. Einsetzen gibt $oo dot 0$, also unbestimmt. Erweitern mit $sqrt(1 + 1\/n) + 1$:
  $ n (sqrt(1 + 1/n) - 1) dot (sqrt(1 + 1/n) + 1)/(sqrt(1 + 1/n) + 1) = n ((1 + 1/n) - 1)/(sqrt(1 + 1/n) + 1) = (n dot 1/n)/(sqrt(1 + 1/n) + 1) = 1/(sqrt(1 + 1/n) + 1). $
  Jetzt ist alles bestimmt: Für $n -> oo$ geht der Nenner gegen $sqrt(1) + 1 = 2$. Der Grenzwert ist $1\/2$.
]

#satz[Einschliessungskriterium (Sandwich)][Gilt $b_n <= a_n <= c_n$ für alle $n$ ab einer Stelle, und haben $(b_n)$ und $(c_n)$ denselben Grenzwert $L$, dann gilt auch $a_n -> L$.]

#bsp[Sandwich mit Sinus][
  $a_n = sin(n) \/ n$. Der Sinus springt unregelmässig, aber er bleibt zwischen $-1$ und $1$:
  $ -1/n <= sin(n)/n <= 1/n. $
  Beide Schranken gehen gegen $0$, also auch $sin(n)\/n -> 0$. Merke: *beschränkt mal Nullfolge ist Nullfolge.*
]

#formel[Standardgrenzwerte von Folgen][
  #table(columns: (1fr, 1fr), stroke: none, inset: (x: 4pt, y: 4pt),
    [$display(lim_(n -> oo) 1/n^alpha = 0) quad (alpha > 0)$], [$display(lim_(n -> oo) q^n = 0) quad (|q| < 1)$],
    [$display(lim_(n -> oo) root(n, n) = 1)$], [$display(lim_(n -> oo) root(n, a) = 1) quad (a > 0)$],
    [$display(lim_(n -> oo) (1 + 1/n)^n = e)$], [$display(lim_(n -> oo) (1 + x/n)^n = e^x)$],
    [$display(lim_(n -> oo) n^k / q^n = 0) quad (q > 1)$], [$display(lim_(n -> oo) q^n / n! = 0)$],
  )
  Die letzte Zeile ist eine Rangliste des Wachstums: $ln n << n^k << q^n << n! << n^n$.
]

=== Rekursiv definierte Folgen

Bei $a_(n+1) = g(a_n)$ kann man nicht einfach «$n -> oo$ einsetzen». Man geht in zwei Schritten vor, und *die Reihenfolge ist wichtig*.

#rezept[Grenzwert einer rekursiven Folge][
  + *Zuerst Konvergenz zeigen:* beschränkt (mit vollständiger Induktion) und monoton. Dann existiert der Grenzwert $a$.
  + *Dann $a$ berechnen:* Mit $a_n -> a$ geht auch $a_(n+1) -> a$. Also in der Rekursion beide durch $a$ ersetzen und $a = g(a)$ lösen.
  + Unmögliche Lösungen ausschliessen (zum Beispiel negative Werte bei lauter positiven Gliedern).
]

#bsp[$a_1 = 1$, $a_(n+1) = sqrt(2 + a_n)$][
  Die ersten Glieder $1$, $1.732$, $1.932$, $1.983$, $1.996$ lassen den Grenzwert $2$ vermuten.

  *Beschränkt ($a_n < 2$), mit Induktion:* $a_1 = 1 < 2$. Gilt $a_n < 2$, so ist $a_(n+1) = sqrt(2 + a_n) < sqrt(4) = 2$.

  *Monoton wachsend:* Alle Glieder sind positiv, also darf man die Quadrate vergleichen:
  $ a_(n+1)^2 - a_n^2 = 2 + a_n - a_n^2 = (2 - a_n)(1 + a_n) > 0. $
  *Grenzwert:* Wachsend und beschränkt, also konvergent. Aus $a = sqrt(2 + a)$ folgt $a^2 - a - 2 = 0$ mit den Lösungen $2$ und $-1$. Weil alle Glieder positiv sind, ist $a = 2$.
]

#fehler[Schritt 2 ohne Schritt 1 kann völlig falsch sein. Für $a_(n+1) = 2 a_n$ mit $a_1 = 1$ liefert $a = 2a$ den «Grenzwert» $0$, aber die Folge $1, 2, 4, 8, dots$ divergiert.]

=== Arithmetische Folgen und Reihen

#defn[Arithmetische Folge][Die Differenz benachbarter Glieder ist konstant, $a_(n+1) - a_n = d$. Explizit: $a_n = a_1 + (n-1) d$.]

#satz[Arithmetische Reihe][
  $ s_n = sum_(k=1)^n (a_1 + (k-1) d) = n dot (a_1 + a_n)/2, wide "speziell" quad sum_(k=1)^n k = 1 + 2 + dots + n = (n(n+1))/2. $
]

#warum[Der Trick des jungen Gauss][Schreibe die Summe einmal vorwärts und einmal rückwärts untereinander:
$ s_n &= a_1 &+ a_2 &+ dots &+ a_n \
  s_n &= a_n &+ a_(n-1) &+ dots &+ a_1 $
Jede Spalte ergibt dasselbe, nämlich $a_1 + a_n$ (geht man oben einen Schritt nach rechts, kommt $d$ dazu, unten geht $d$ weg). Es gibt $n$ Spalten, also $2 s_n = n (a_1 + a_n)$. In Worten: *Anzahl Glieder mal Mittelwert von erstem und letztem Glied.*]

#bsp[Umformung einer arithmetischen Reihe][
  Gesucht ist $sum_(k=2)^5 3k$. Die Schwierigkeit: Die Summe beginnt bei $k = 2$, die Formel braucht aber erstes Glied, letztes Glied und Anzahl.
  - Erstes Glied: $a_1 = 3 dot 2 = 6$. Letztes Glied: $3 dot 5 = 15$.
  - Anzahl Glieder: $k = 2, 3, 4, 5$, also $n = 5 - 2 + 1 = 4$. (Häufiger Fehler: $5 - 2 = 3$.)
  - Differenz $d = 3$.
  $ sum_(k=2)^5 3k = 4 dot (6 + 15)/2 = 42. $
  Kontrolle: $6 + 9 + 12 + 15 = 42$. #h(1fr)
]

#alltag[Arithmetische Folgen sind alles, was jeden Tag (Monat, Stockwerk) um denselben Betrag wächst: ein Sparplan mit fixem Betrag ohne Zins, die Höhe der Stufen einer Treppe, ein Stapel Rohre oder Baumstämme, bei dem jede Lage ein Stück weniger hat. Wie viele Stämme liegen in einem Stapel mit 12 unten und 1 oben? $12 dot (12 + 1)\/2 = 78$.]

=== Geometrische Folgen und Reihen

#defn[Geometrische Folge][Der Quotient benachbarter Glieder ist konstant, $a_(n+1) = q dot a_n$. Explizit $a_n = a_1 q^(n-1)$ (oder $a_n = a_0 q^n$, wenn man bei $n = 0$ zu zählen beginnt).]

#satz[Geometrische Reihe][
  $ s_n = sum_(k=1)^n a_1 q^(k-1) = a_1 (1 - q^n)/(1 - q) quad (q != 1), wide sum_(k=1)^oo a_1 q^(k-1) = a_1/(1 - q) quad "für" |q| < 1. $
  Für $|q| >= 1$ divergiert die unendliche Reihe (ausser $a_1 = 0$).
]

#warum[Multiplizieren und abziehen][
  $ s_n &= a_1 + a_1 q + a_1 q^2 + dots + a_1 q^(n-1) \
  q s_n &= quad quad a_1 q + a_1 q^2 + dots + a_1 q^(n-1) + a_1 q^n $
  Zieht man die zweite Zeile von der ersten ab, fällt fast alles weg: $(1 - q) s_n = a_1 - a_1 q^n$. Teilen durch $1 - q$ gibt die Formel. Für $|q| < 1$ geht $q^n -> 0$, und es bleibt $a_1\/(1-q)$.
]

#merke[Formel in Worten: *erstes Glied durch (1 minus Quotient).* Bei Summen, die nicht bei $k = 1$ beginnen, nie die Indizes umrechnen, sondern einfach das erste Glied hinschreiben. Beispiel: $sum_(k=3)^oo (1/2)^k = (1\/8)/(1 - 1\/2) = 1/4$.]

#bsp[Unendliche geometrische Reihe][
  $a_n = 24 dot (1/2)^(n-1)$: die Glieder $24, 12, 6, 3, dots$ mit $q = 1\/2$.
  $ s_4 = 24 + 12 + 6 + 3 = 45, wide s_oo = 24 dot 1/(1 - 1/2) = 48. $
  Probe mit der Formel für $s_4$: $24 (1 - 1\/16)\/(1\/2) = 48 dot 15\/16 = 45$. #h(1fr)
]

#alltag[
  - *Springender Ball.* Ein Ball fällt aus 2 m Höhe und springt jedes Mal auf 60 % der vorherigen Höhe zurück. Welche Strecke legt er insgesamt zurück? Herunter 2 m, dann jeweils hinauf und wieder hinunter: $2 + 2 (1.2 + 0.72 + dots) = 2 + 2 dot 1.2\/(1 - 0.6) = 8$ m. Unendlich viele Sprünge, aber nur 8 m.
  - *Medikamentenspiegel.* Wer täglich 100 mg eines Medikaments nimmt, von dem der Körper pro Tag die Hälfte abbaut, hat nach der $n$-ten Dosis $100 (1 + 1\/2 + 1\/4 + dots + 1\/2^(n-1))$ mg im Körper. Der Spiegel steigt nicht endlos, sondern nähert sich $100\/(1 - 1\/2) = 200$ mg. Genau so legt man Dosierungen fest.
  - *Zinseszins und Leasing.* Raten, Renten und Kredite werden mit der Formel $a_1 (1 - q^n)\/(1 - q)$ berechnet; $q$ ist dort der Zinsfaktor $1 + p$.
]

#formel[Weitere nützliche Summen][
  $ sum_(k=1)^n k^2 = (n(n+1)(2n+1))/6, wide sum_(k=1)^n k^3 = ((n(n+1))/2)^2 = (sum_(k=1)^n k)^2. $
]

== Wo man das im Alltag und im Beruf braucht

#alltag[*Zinseszins, Hypothek und die Zweiundsiebziger-Regel.* Ein Konto mit Zinssatz $p$ wächst nach $n$ Jahren auf $K_n = K_0 (1 + p)^n$, eine geometrische Folge. Bei $2 %$ Zins verdoppelt sich das Geld nach etwa $72\/2 = 36$ Jahren; die «72er-Regel» ist die Näherung $ln 2 approx 0.69$. Eine Hypothek ist die dazugehörige geometrische Reihe: Wer $500 thin 000$ CHF zu $2 %$ über $25$ Jahre zurückzahlt, zahlt jedes Jahr $K q^n (q-1)\/(q^n - 1) approx 25 thin 600$ CHF mit $q = 1.02$. Jede Bank, jede Pensionskasse und jedes Leasing rechnet mit dieser Summenformel.]

#alltag[*Wie der Taschenrechner Wurzeln zieht.* Die Folge $x_(n+1) = (x_n + 2\/x_n)\/2$ mit $x_0 = 1$ liefert $1$, $1.5$, $1.41667$, $1.414216$, also schon nach drei Schritten $sqrt(2)$ auf sechs Stellen. Sie konvergiert so schnell, dass die Zahl der richtigen Stellen sich pro Schritt etwa verdoppelt. Das ist das Newton-Verfahren, und es steckt (in Varianten) in den Grafikkarten- und Taschenrechner-Routinen für Wurzel und Kehrwert. Jedes Programm, das eine Zahl «auf Genauigkeit $epsilon$ berechnen» soll, läuft nach demselben Muster: iterieren, bis sich die Folge nicht mehr nennenswert ändert.]

#photo(("a_romanesco",), [Romanesco: Jede Spitze besteht aus kleineren Spitzen derselben Form. Selbstähnlichkeit ist das Bild einer Iteration, und die Zahl der Spiralen ist oft eine Fibonacci-Zahl. #credit[Ivar Leidus, CC BY-SA 4.0, Wikimedia Commons]], ht: 5.5cm)

#aufgaben()

#aufg[Grenzwerte von Folgen][
  Berechne (a) $display(lim_(n -> oo) (3n^2 - n)/(5 n^2 + 2))$, (b) $display(lim_(n -> oo) (sqrt(n^2 + n) - n))$, (c) $display(lim_(n -> oo) (1 + 3/n)^(2n))$.
][
  (a) Durch $n^2$ teilen: $(3 - 1\/n)\/(5 + 2\/n^2) -> 3\/5$.

  (b) Form $oo - oo$, also erweitern:
  $ sqrt(n^2 + n) - n = (n^2 + n - n^2)/(sqrt(n^2 + n) + n) = n/(sqrt(n^2 + n) + n) = 1/(sqrt(1 + 1\/n) + 1) -> 1/2. $
  Im letzten Schritt haben wir durch $n$ geteilt; $sqrt(n^2 + n)\/n = sqrt(1 + 1\/n)$.

  (c) $(1 + 3\/n)^(2n) = ((1 + 3\/n)^n)^2 -> (e^3)^2 = e^6$.
]

#aufg[Geometrische Reihe][
  Berechne $display(sum_(k=2)^oo 3 dot (-2/5)^k)$.
][
  Geometrische Reihe mit $q = -2\/5$, $|q| < 1$, also konvergent. Erstes Glied ($k = 2$): $3 dot 4\/25 = 12\/25$. Formel «erstes Glied durch $(1 - q)$»:
  $ sum_(k=2)^oo 3 (-2/5)^k = (12\/25)/(1 + 2\/5) = 12/25 dot 5/7 = 12/35. $
]

#kurz[
  - Folge konvergiert gegen $L$: ab einer Stelle bleiben alle Glieder beliebig nahe bei $L$ ($epsilon$-Schlauch).
  - Konvergent $=>$ beschränkt. Monoton und beschränkt $=>$ konvergent. Die Umkehrungen gelten nicht.
  - Unbestimmte Formen ($oo - oo$, $0 dot oo$, $0\/0$, $oo\/oo$, $1^oo$, $0^0$, $oo^0$) immer erst umformen: höchste Potenz ausklammern, faktorisieren, mit 3. binomischer Formel erweitern, $f^g = e^(g ln f)$.
  - Arithmetische Reihe: Anzahl mal Mittelwert. Geometrische Reihe: erstes Glied durch $(1 - q)$, falls $|q| < 1$.
]
