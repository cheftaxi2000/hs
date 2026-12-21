#import "lib.typ": *

= Die Ableitung

#woche(4, [II.1–2 · Skript II.3–17])[Vom Differenzenquotienten (mittlere Steigung) zum Differentialquotienten (momentane Steigung). Mit Produkt-, Quotienten- und Kettenregel leitet man jede zusammengesetzte Funktion ab, und die Tangente ist die beste lineare Näherung.]

== Die Ableitung

#idee[Die Steigung einer Geraden ist «Höhenunterschied durch Längenunterschied». Eine Kurve hat aber in jedem Punkt eine andere Steigung. Die Idee: Man nimmt zwei Punkte auf der Kurve, berechnet die Steigung der Verbindungsgeraden (Sekante) und lässt dann den zweiten Punkt auf den ersten zulaufen. Die Sekante wird dabei zur Tangente, und ihre Steigung ist die *Ableitung*.]

#defn[Differenzen- und Differentialquotient][
  *Differenzenquotient* (Steigung der Sekante):
  $ (Delta f)/(Delta x) = (f(x_0 + Delta x) - f(x_0))/(Delta x). $
  *Differentialquotient* (Steigung der Tangente, Ableitung):
  $ f'(x_0) = (dif f)/(dif x)(x_0) = lim_(Delta x -> 0) (f(x_0 + Delta x) - f(x_0))/(Delta x). $
  Existiert dieser Grenzwert, heisst $f$ *differenzierbar* in $x_0$.
]

#fg("a02_sekante", [Lässt man $Delta x$ gegen $0$ gehen, drehen sich die Sekanten (rot) in die Tangente (grün). Die Steigung der Tangente ist $f'(x_0)$.], w: 60%)

#intu[Drei Arten, $f'(x_0)$ zu lesen:
- *Geometrisch:* die Steigung der Tangente im Punkt $(x_0, f(x_0))$.
- *Physikalisch:* die momentane Änderungsrate. Ist $s(t)$ der Ort, dann ist $s'(t)$ die Momentangeschwindigkeit.
- *Als Näherung:* In der Nähe von $x_0$ ist $f(x_0 + h) approx f(x_0) + f'(x_0) h$. Ein kleiner Schritt $h$ im Input ändert den Output um etwa $f'(x_0)$-mal so viel.]

#alltag[
  - Der *Tacho* zeigt die Ableitung des zurückgelegten Weges nach der Zeit, die Durchschnittsgeschwindigkeit dagegen einen Differenzenquotienten.
  - Ein Strassenschild «12 % Steigung» gibt $f'$ an: 12 m Höhe auf 100 m horizontale Strecke.
  - *Beschleunigung* ist die Ableitung der Geschwindigkeit, *Leistung* die Ableitung der Energie, *Strom* die Ableitung der Ladung.
  - In der Wirtschaft heisst die Ableitung «Grenz-»: Grenzkosten sind die Kosten des nächsten produzierten Stücks.
]

#bsp[Ableitung aus der Definition: $f(x) = x^2$][
  $ (f(x + h) - f(x))/h = ((x + h)^2 - x^2)/h = (2 x h + h^2)/h = 2x + h quad stretch(->)_(h -> 0) quad 2x. $
  Also $(x^2)' = 2x$. Der entscheidende Schritt: Erst kürzen, _dann_ $h -> 0$ setzen. Direktes Einsetzen gäbe $0\/0$.
]

#satz[Differenzierbar und stetig][
  - Jede differenzierbare Funktion ist stetig.
  - Nicht jede stetige Funktion ist differenzierbar.
]

#grid(columns: (1fr, 4.6cm), column-gutter: 12pt, align: horizon,
  [*Gegenbeispiel* $f(x) = |x|$ bei $x_0 = 0$. Der Differenzenquotient ist $|h|\/h$: von rechts $+1$, von links $-1$. Die einseitigen Grenzwerte sind verschieden, die Ableitung existiert nicht. Anschaulich: Am Knick gibt es keine eindeutige Tangente. Stetig ist $|x|$ trotzdem, man kann den Graphen ohne Absetzen zeichnen.],
  image("figs/a02_betrag.svg", width: 100%))

=== Ableitungsregeln

#formel[Die Regeln][
  #table(columns: (auto, 1fr), stroke: none, inset: (x: 5pt, y: 4.5pt),
    [*Potenzregel*], [$(a x^r)' = a r x^(r-1)$ für jedes reelle $r$],
    [*Summenregel*], [$(g + h)' = g' + h'$],
    [*Produktregel*], [$(g h)' = g' h + g h'$],
    [*Quotientenregel*], [$display((g/h)' = (g' h - g h')/h^2)$ #h(1em) Merkspruch: «NAZ minus ZAN durch N-Quadrat»],
    [*Kettenregel*], [$(g(h(x)))' = g'(h(x)) dot h'(x)$ #h(1em) «äussere Ableitung mal innere Ableitung»],
    [*Umkehrfunktion*], [$display((f^(-1))'(x) = 1/(f'(f^(-1)(x))))$],
  )
]

#warum[Produktregel als Rechteck][
  Stell dir $g dot h$ als Fläche eines Rechtecks mit Seiten $g$ und $h$ vor. Wachsen die Seiten um $Delta g$ und $Delta h$, kommen zwei Streifen dazu, $Delta g dot h$ und $g dot Delta h$, und ein winziges Eckstück $Delta g dot Delta h$. Teilt man durch $Delta x$ und lässt $Delta x -> 0$ gehen, verschwindet das Eckstück (es ist «doppelt klein»), und es bleibt $g' h + g h'$.
]

#intu[*Kettenregel als Zahnräder.* Dreht sich Rad A dreimal so schnell wie Rad B, und B doppelt so schnell wie Rad C, dann dreht sich A sechsmal so schnell wie C. Änderungsraten in einer Kette multiplizieren sich. Genau das sagt $(dif f)/(dif x) = (dif f)/(dif u) dot (dif u)/(dif x)$: Wie stark reagiert $f$ auf $u$, mal wie stark reagiert $u$ auf $x$.]

#rezept[Kettenregel sicher anwenden][
  + Erkenne die *äussere* Funktion $g$ (was zuletzt gerechnet wird) und die *innere* $h$ (was in $g$ eingesetzt wird).
  + Leite $g$ ab und setze $h(x)$ unverändert ein.
  + Multipliziere mit $h'(x)$.
  + Bei mehrfacher Verschachtelung von aussen nach innen weitermachen: $(f(g(h(x))))' = f'(dots) dot g'(dots) dot h'(x)$.
]

#bsp[Kettenregel][
  $f(x) = (3x^2 + 5)^3$. Aussen $g(u) = u^3$, $g'(u) = 3u^2$. Innen $h(x) = 3x^2 + 5$, $h'(x) = 6x$.
  $ f'(x) = 3(3x^2 + 5)^2 dot 6x = 18 x (3x^2 + 5)^2. $
  Weitere Beispiele: $(sin(x^2))' = cos(x^2) dot 2x$, $quad (e^(-x^2\/2))' = -x e^(-x^2\/2)$, $quad (sqrt(1 + cos x))' = (-sin x)\/(2 sqrt(1 + cos x))$.
]

#warum[Ableitung der Umkehrfunktion][
  Es gilt $f(f^(-1)(x)) = x$. Leitet man beide Seiten nach $x$ ab (links mit der Kettenregel), folgt $f'(f^(-1)(x)) dot (f^(-1))'(x) = 1$. Auflösen gibt die Formel. Geometrisch: Spiegelt man an $y = x$, vertauschen sich $Delta x$ und $Delta y$, die Steigung wird zum Kehrwert.
]

#bsp[Umkehrfunktion][
  $f(x) = x^2 + 2$ für $x >= 0$, also $f^(-1)(x) = sqrt(x - 2)$ und $f'(x) = 2x$:
  $ (f^(-1))'(x) = 1/(f'(f^(-1)(x))) = 1/(2 sqrt(x - 2)). $
  Probe durch direktes Ableiten von $sqrt(x - 2)$: dasselbe. Wirklich nützlich ist die Formel, wenn man $f^(-1)$ nicht direkt ableiten kann, wie beim Arkussinus:
]

#bsp[Herleitung von $(arcsin x)'$][
  Mit $f = sin$, $f' = cos$: $(arcsin x)' = 1\/cos(arcsin x)$. Wegen $cos^2 + sin^2 = 1$ und $cos >= 0$ auf $[-pi\/2, pi\/2]$ ist $cos(arcsin x) = sqrt(1 - sin^2(arcsin x)) = sqrt(1 - x^2)$. Also
  $ (arcsin x)' = 1/sqrt(1 - x^2). $
  Genauso erhält man $(arctan x)' = 1\/(1 + x^2)$ und $(ln x)' = 1\/e^(ln x) = 1\/x$.
]

#formel[Ableitungen, die man kennen muss][
  #table(columns: (1fr, 1fr, 1fr), stroke: none, inset: (x: 4pt, y: 4.5pt),
    [$(sin x)' = cos x$], [$(cos x)' = -sin x$], [$(tan x)' = 1/(cos^2 x) = 1 + tan^2 x$],
    [$(cot x)' = -1/(sin^2 x)$], [$(arcsin x)' = 1/sqrt(1 - x^2)$], [$(arccos x)' = -1/sqrt(1 - x^2)$],
    [$(arctan x)' = 1/(1 + x^2)$], [$(sinh x)' = cosh x$], [$(cosh x)' = sinh x$],
    [$(e^x)' = e^x$], [$(a^x)' = a^x ln a$], [$(ln |x|)' = 1/x$],
    [$(log_a x)' = 1/(x ln a)$], [$(sin^2 x)' = sin 2x$], [$(cos^2 x)' = -sin 2x$],
    [$(e^(g(x)))' = e^(g(x)) g'(x)$], [$(ln g(x))' = (g'(x))/(g(x))$], [$(sqrt(x))' = 1/(2 sqrt(x))$],
  )
]

#trick[Logarithmisch ableiten][Bei Funktionen der Form $f(x)^(g(x))$, wo $x$ in Basis _und_ Exponent steht, hilft weder Potenz- noch Exponentialregel. Man schreibt $f^g = e^(g ln f)$ und leitet mit der Kettenregel ab.]

#bsp[$(x^x)'$][
  $x^x = e^(x ln x)$. Kettenregel und Produktregel:
  $ (x^x)' = e^(x ln x) dot (ln x + x dot 1/x) = x^x (ln x + 1). $
  Häufiger Fehler: $(x^x)' = x dot x^(x-1)$ (Potenzregel, falsch, weil der Exponent nicht konstant ist) oder $x^x ln x$ (Exponentialregel, falsch, weil die Basis nicht konstant ist). Die richtige Antwort ist genau die Summe beider falschen.
]

=== Linearisieren und Tangente

#formel[Tangente / Linearisierung in $x_0$][
  $ t(x) = f(x_0) + f'(x_0)(x - x_0) $
  Die Tangente geht durch den Punkt $(x_0, f(x_0))$ und hat die Steigung $f'(x_0)$. In der Nähe von $x_0$ ist $f(x) approx t(x)$.
]

#bsp[Linearisierung von $f(x) = 1\/sqrt(1 + x)$ bei $x_0 = 0$][
  #grid(columns: (1fr, 5.6cm), column-gutter: 12pt, align: horizon,
  [
    $f(0) = 1$. Ableitung mit Kettenregel: $f(x) = (1 + x)^(-1\/2)$, also $f'(x) = -1/2 (1 + x)^(-3\/2)$ und $f'(0) = -1\/2$.
    $ t(x) = 1 - x/2. $
    *Anwendung:* $1\/sqrt(1.1) approx t(0.1) = 0.95$. Der exakte Wert ist $0.9535 dots$, der Fehler ist also kleiner als $0.4 %$.
  ],
  image("figs/a02_tangente.svg", width: 100%))
]

#merke[Die Linearisierung ist das Taylorpolynom 1. Grades (Kapitel 12). Wichtige Näherungen für kleine $x$: $sin x approx x$, $cos x approx 1$, $e^x approx 1 + x$, $ln(1 + x) approx x$, $(1 + x)^r approx 1 + r x$.]

#alltag[
  - *Pendeluhr.* Für kleine Auslenkungen ist $sin phi approx phi$; nur deshalb hat ein Pendel die einfache Periode $T = 2 pi sqrt(L\/g)$, unabhängig von der Auslenkung. Bei grossen Ausschlägen geht die Uhr falsch.
  - *Kopfrechnen.* $sqrt(101) approx 10 + 1\/(2 dot 10) = 10.05$ (exakt: $10.0499$). Die Tangente von $sqrt(x)$ bei $x_0 = 100$.
  - Fast jede Formel aus der Physik, die «linear» ist (Hooke, Ohm, Wärmeausdehnung), ist in Wahrheit eine Linearisierung, die nur für kleine Änderungen gilt.
]

== Wo man das im Alltag und im Beruf braucht

#alltag[*Steigung, Gefälle und die Strasse.* Auf einem Strassenschild steht «$10 %$»: Das ist $f' = 0.10$, also $10$ m Höhenunterschied auf $100$ m horizontal. Die Rampen der Alpenpässe, die Neigung einer Rollstuhlrampe (maximal $6 %$) und der Anstieg im Fahrradcomputer sind alles Ableitungen. Die zweite Ableitung ist die Krümmung. Darum werden Autobahnkurven als Klothoiden gebaut, deren Krümmung linear mit der Länge wächst: Der Fahrer dreht das Lenkrad gleichmässig, und die Querbeschleunigung baut sich ruckfrei auf.]

#alltag[*Linearisieren: die Kleinwinkelnäherung.* Für kleine Winkel gilt $sin x approx x$: Bei $x = 0.1$ ($5.7 degree$) ist $sin x = 0.0998$, also nur $0.2 %$ Abweichung. Dank dieser Näherung ist die Pendelbewegung eine einfache Schwingung mit Periode $T = 2 pi sqrt(l\/g)$, unabhängig von der Auslenkung. Das macht Pendeluhren möglich: Ein Pendel von $1$ m Länge schwingt in etwa $2$ s hin und zurück. Ingenieure ersetzen so ständig komplizierte Funktionen durch ihre Tangente, um schnell und mit Bleistift abzuschätzen, bevor sie die Simulation starten.]

#photo(("a_pendel",), [Pendeluhr: Dank der Kleinwinkelnäherung ist die Schwingdauer fast unabhängig von der Auslenkung. #credit[Christoph Braun, CC0, Wikimedia Commons]], ht: 6.5cm)

#aufgaben()

#aufg[Ableiten][
  Leite ab: (a) $f(x) = x^2 e^(-3x)$, (b) $g(x) = ln(sqrt(1 + x^2))$, (c) $h(x) = arctan(1\/x)$, (d) $k(x) = (sin x)^x$ für $0 < x < pi$.
][
  (a) Produkt- und Kettenregel: $f'(x) = 2x e^(-3x) + x^2 dot (-3) e^(-3x) = x(2 - 3x) e^(-3x)$.

  (b) Erst vereinfachen: $g(x) = 1/2 ln(1 + x^2)$, also $g'(x) = 1/2 dot (2x)/(1 + x^2) = x/(1 + x^2)$.

  (c) $h'(x) = 1/(1 + 1\/x^2) dot (-1/x^2) = -1/(x^2 + 1)$. Interessant: Das ist $-(arctan x)'$. Tatsächlich ist $arctan(1\/x) = pi\/2 - arctan x$ für $x > 0$.

  (d) $k = e^(x ln sin x)$, also $k'(x) = (sin x)^x (ln sin x + x (cos x)/(sin x)) = (sin x)^x (ln sin x + x cot x)$.
]

#aufg[Tangente][
  Bestimme die Tangente an $f(x) = x ln x$ im Punkt $x_0 = e$.
][
  $f(e) = e$. $f'(x) = ln x + 1$, also $f'(e) = 2$.
  $ t(x) = e + 2(x - e) = 2x - e. $
]

#kurz[
  - $f'(x_0) = lim_(h -> 0) (f(x_0 + h) - f(x_0))\/h$: Steigung der Tangente, momentane Änderungsrate.
  - Produkt-, Quotienten-, Kettenregel; $(f^(-1))'(y) = 1\/f'(f^(-1)(y))$; bei $f^g$ immer $e^(g ln f)$.
  - Tangente = lineare Ersatzfunktion: $t(x) = f(x_0) + f'(x_0)(x - x_0)$.
]
