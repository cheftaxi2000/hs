#import "lib.typ": *

= Fehlerrechnung, Extremwerte und komplexe Zahlen

#woche(5, [II.2–4, A · Skript II.17–34, PolyBook])[Zwei Themen in einer Woche. Zuerst Anwendungen der Ableitung: Differentiale und Fehlerrechnung, Mittelwertsatz, Bernoulli–de l'Hôpital und Extremalaufgaben. Dann der Start in die komplexen Zahlen: Was ist $i$, und wie rechnet man kartesisch?]

== Differentiale, Mittelwertsatz und l'Hôpital

=== Fehlerrechnung

#idee[Jede Messung ist ungenau. Berechnest du aus einer gemessenen Grösse $x$ eine andere Grösse $f(x)$, erbt das Ergebnis diese Ungenauigkeit. Die Fehlerrechnung beantwortet die Frage: *Wie weit kann das Ergebnis danebenliegen?*]

Zuerst mit blossen Zahlen. Die Seite eines Quadrats wird mit $x = (10.0 plus.minus 0.1)$ cm gemessen. Der wahre Wert liegt also irgendwo zwischen $9.9$ cm und $10.1$ cm. Die Fläche $f(x) = x^2$ liegt dann zwischen
$ f(9.9) = 98.01, wide f(10.0) = 100, wide f(10.1) = 102.01 quad ("in cm"^2). $
Ein Fehler von $0.1$ cm in der Seite wird zu einem Fehler von etwa $2 "cm"^2$ in der Fläche. Alles Weitere ist Systematik für genau diese Überlegung.

==== Die Begriffe

#table(columns: (auto, 1fr, auto), stroke: none, inset: (x: 5pt, y: 6pt), align: (left, left, right),
  table.hline(stroke: 0.7pt),
  [*Zeichen*], [*Bedeutung*], [*beim Quadrat*],
  table.hline(stroke: 0.4pt),
  [$x_0$], [*Messwert:* die Zahl, die das Gerät anzeigt.], [$10.0$],
  [$Delta x$], [*Messfehler:* Der wahre Wert ist $x_0 + Delta x$. Man kennt nur eine Schranke $|Delta x| <= delta$ und schreibt $x = x_0 plus.minus delta$.], [$delta = 0.1$],
  [$Delta f$], [*Absoluter Fehler, exakt:* $Delta f = f(x_0 + Delta x) - f(x_0)$. Um so viel ändert sich das Ergebnis wirklich. Gleiche Einheit wie $f$.], [$2.01$],
  [$display((Delta f)/(f(x_0)))$], [*Relativer Fehler:* der Fehler im Verhältnis zum Ergebnis. Ohne Einheit, meist in Prozent.], [$2.01 %$],
  [$dif f$], [*Differential* (linearisierter Fehler): $dif f = f'(x_0) dif x$ mit $dif x = Delta x$. Eine Näherung für $Delta f$.], [$2$],
  [$display((dif f)/(f(x_0)))$], [*Relativer Fehler, linearisiert.*], [$2 %$],
  table.hline(stroke: 0.7pt),
)

#merke[$Delta$ heisst: *exakte* Änderung, abgelesen auf der Kurve. $dif$ heisst: Änderung *auf der Tangente*. Für die gemessene Grösse ist beides dasselbe ($dif x = Delta x$), für das Ergebnis nicht ($dif f approx Delta f$).]

#fg("w05_differential", [Der exakte Fehler $Delta f$ folgt der Kurve (blau), das Differential $dif f$ folgt der Tangente (rot). Je kleiner $Delta x$, desto kleiner ist die Lücke dazwischen. Hier ist $Delta x$ stark übertrieben.], w: 74%)

Es gibt zwei Wege, den Fehler zu berechnen. In Prüfungen und Serien muss man beide können.

==== Weg 1: exakt, ohne Linearisierung

#rezept[Exakte Fehlerrechnung][
  + *Funktion aufstellen:* $y = f(x)$, wobei $x$ das Gemessene ist und $y$ das Gesuchte. Oft muss man dafür zuerst eine Gleichung nach $y$ auflösen (Beispiel weiter unten).
  + *Ergebnis* $f(x_0)$ ausrechnen.
  + *Grösster und kleinster Wert:* $f(x_0 - delta)$ und $f(x_0 + delta)$ berechnen. Ist $f$ auf dem Intervall monoton, sind das die Extremwerte. Ist $f$ *fallend* ($f' < 0$), gehört der grösste Wert zum *kleinsten* $x$.
  + *Absoluter Fehler:* $f(x_0 + Delta x) - f(x_0)$ hinschreiben und umformen, bis $Delta x$ als Faktor dasteht.
  + *Relativer Fehler:* durch $f(x_0)$ teilen und kürzen.
]

Für Schritt 4 gibt es je nach Funktion einen Kniff:

#table(columns: (auto, auto, 1fr), stroke: none, inset: (x: 6pt, y: 6.5pt), align: (left, left, left),
  table.hline(stroke: 0.7pt),
  [*$f(x)$*], [*Kniff*], [*$Delta f = f(x_0 + Delta x) - f(x_0)$*],
  table.hline(stroke: 0.4pt),
  [$c\/x$], [Hauptnenner], [$display(-(c thin Delta x)/(x_0 (x_0 + Delta x)))$],
  [$x^2$], [ausmultiplizieren], [$2 x_0 thin Delta x + (Delta x)^2$],
  [$sqrt(x)$], [mit $sqrt(x_0 + Delta x) + sqrt(x_0)$ erweitern], [$display((Delta x)/(sqrt(x_0 + Delta x) + sqrt(x_0)))$],
  [$e^(k x)$], [$e^(a + b) = e^a e^b$, ausklammern], [$e^(k x_0) (e^(k Delta x) - 1)$],
  [$ln x$], [$ln a - ln b = ln(a\/b)$], [$ln(1 + (Delta x)\/x_0)$],
  table.hline(stroke: 0.7pt),
)

==== Nähern mit $x_0 + Delta x approx x_0$: aber wo?

In Aufgaben steht oft: «Folgern Sie aus $x_0 + Delta x approx x_0$, dass $Delta f$ ungefähr proportional zu … ist.» Weil $Delta x$ klein gegen $x_0$ ist, ändert es wenig, wenn man es zu $x_0$ *addiert*. Das gilt aber nur in einem Faktor oder Nenner, *nicht* in einer Differenz, in der sich $x_0$ weghebt:
$ Delta f &= -(c thin Delta x)/(x_0 (x_0 + Delta x)) approx -(c thin Delta x)/x_0^2 && quad "richtig" \
  Delta f &= c/(x_0 + Delta x) - c/x_0 approx c/x_0 - c/x_0 = 0 && quad "nutzlos" $

#merke[Immer *erst umformen, dann nähern.* Das $Delta x$ im Zähler bleibt stehen, denn es ist der Fehler selbst.]

#defn[Proportional][$y$ ist proportional zu $u$, wenn $y = C dot u$ gilt und $C$ nicht von $u$ abhängt: Doppeltes $u$ gibt doppeltes $y$. Aus $Delta f approx -c thin Delta x\/x_0^2$ liest man ab: $Delta f$ ist proportional zu $Delta x$ (bei festem $x_0$) und proportional zu $1\/x_0^2$ (bei festem $Delta x$). Ein doppelt so grosses $x_0$ gibt also nur ein Viertel des Fehlers.]

==== Weg 2: linearisiert, mit dem Differential

In der Nähe von $x_0$ sieht eine differenzierbare Funktion fast wie ihre Tangente aus (Kapitel 4):
$ f(x_0 + Delta x) approx f(x_0) + f'(x_0) thin Delta x quad ==> quad Delta f approx dif f = f'(x_0) dif x. $

#rezept[Linearisierte Fehlerrechnung][
  + $f'(x)$ bestimmen.
  + An der Stelle $x_0$ auswerten.
  + Absoluter Fehler $dif f = f'(x_0) dif x$, relativer Fehler $dif f\/f(x_0)$.
  + Grösstmöglicher Fehler: $|dif f| <= |f'(x_0)| dot delta$. Das Vorzeichen von $f'$ sagt nur, in welche Richtung das Ergebnis ausweicht.
]

#formel[Die häufigsten Fälle ($c$, $k$, $n$ konstant)][
  #table(columns: (1fr, 1fr, 1fr), stroke: none, inset: (x: 5pt, y: 6pt), align: center + horizon,
    [*$f(x)$*], [*$f'(x)$*], [*relativer Fehler $dif f\/f$*],
    table.hline(stroke: 0.4pt),
    [$c x^n$], [$n c x^(n-1)$], [$n thin display((dif x)/x)$],
    [$display(c/x)$], [$display(-c/x^2)$], [$-display((dif x)/x)$],
    [$c sqrt(x)$], [$display(c/(2 sqrt(x)))$], [$display(1/2 (dif x)/x)$],
    [$c e^(k x)$], [$k c e^(k x)$], [$k thin dif x$],
    [$c ln x$], [$display(c/x)$], [$display((dif x)/(x ln x))$],
    [$c sin x$], [$c cos x$], [$display((cos x)/(sin x) dif x)$],
  )
]

#merke[Für Potenzen $f = c x^n$ ist $dif f\/f = n dot dif x\/x$: *Der relative Fehler wird mit dem Exponenten multipliziert.* Die Konstante $c$ kürzt sich weg. Bei Winkelfunktionen müssen $x$ und $dif x$ im Bogenmass stehen.]

#bsp[Zylindervolumen][
  $V = pi r^2 h$ mit bekannter Höhe $h$, der Radius ist auf $1 %$ genau gemessen. $V'(r) = 2 pi r h$, also
  $ (dif V)/V = (2 pi r h thin dif r)/(pi r^2 h) = 2 (dif r)/r = 2 dot 1 % = 2 %. $
]

#alltag[*Pizza.* Eine Pizza mit 33 cm statt 30 cm Durchmesser hat 10 % mehr Durchmesser, aber etwa 20 % mehr Pizza (exakt 21 %), denn die Fläche geht mit $d^2$. Ebenso in der Technik: Misst man den Durchmesser einer Welle mit 1 % Fehler, ist ihre berechnete Querschnittsfläche um 2 % unsicher, und ihr Widerstand gegen Verdrehen (geht mit $d^4$) sogar um 4 %.]

==== Ein vollständiges Beispiel

#bsp[Geschwindigkeit aus einer Zeitmessung][
  Ein Läufer legt genau $100$ m zurück. Gestoppt werden $t_0 = 12.5$ s, der Messfehler ist höchstens $0.1$ s. Untersuche den Fehler der mittleren Geschwindigkeit, linearisiert und exakt.

  *(a) Funktion und Messwert.* $display(v(t) = 100/t)$ (in m/s), also $v(12.5) = 8.000$.

  *(b) Grösster und kleinster Wert.* $v'(t) = -100\/t^2 < 0$, die Funktion fällt. Das grösste $v$ gehört also zur kleinsten Zeit:
  $ v_max &= v(12.4) = 100/12.4 = 8.065 \
    v_min &= v(12.6) = 100/12.6 = 7.937 $

  *(c) Linearisiert.*
  $ v'(t) &= -100/t^2 \
    v'(12.5) &= -100/156.25 = -0.64 \
    dif v &= v'(12.5) dif t = -0.64 dot (plus.minus 0.1) = minus.plus 0.064 \
    (dif v)/v &= (minus.plus 0.064)/8 = minus.plus 0.8 % $
  Allgemein, ohne Zahlen: $display((dif v)/v = (-100\/t^2 dot dif t)/(100\/t) = -(dif t)/t).$

  #block(breakable: false, width: 100%)[
  *(d) Absoluter Fehler exakt.*
  $ Delta v &= 100/(t_0 + Delta t) - 100/t_0 \
    &= (100 t_0 - 100 (t_0 + Delta t))/(t_0 (t_0 + Delta t)) \
    &= -(100 thin Delta t)/(t_0 (t_0 + Delta t)) $
  Für $Delta t = +0.1$ ist $Delta v = -0.0635$, für $Delta t = -0.1$ ist $Delta v = +0.0645$.

  Mit $t_0 + Delta t approx t_0$ folgt $Delta v approx -100 thin Delta t\/t_0^2$: ungefähr proportional zu $Delta t$ und zu $1\/t_0^2$.
  ]

  *(e) Relativer Fehler exakt.* Durch $v(t_0) = 100\/t_0$ teilen, also mit $t_0\/100$ multiplizieren:
  $ (Delta v)/v &= -(100 thin Delta t)/(t_0 (t_0 + Delta t)) dot t_0/100 \
    &= -(Delta t)/(t_0 + Delta t) \
    &approx -(Delta t)/t_0 $
  Exakt sind das $-0.794 %$ bzw. $+0.806 %$, genähert $minus.plus 0.8 %$. Der relative Fehler von $v$ ist also ungefähr so gross wie der relative Messfehler der Zeit.

  *(f) Vergleich.*
  #table(columns: (1fr, 1fr, 1fr, 1fr), stroke: none, inset: (x: 4pt, y: 4pt), align: center,
    [$Delta t$], [exakt $Delta v$], [linear $dif v$], [Unterschied],
    table.hline(stroke: 0.4pt),
    [$+0.1$], [$-0.0635$], [$-0.064$], [$0.0005$],
    [$-0.1$], [$+0.0645$], [$+0.064$], [$0.0005$],
  )
  Genau die linearisierten Formeln aus (c) entstehen, wenn man in (d) und (e) $t_0 + Delta t approx t_0$ setzt. Beide Wege stimmen also überein, *solange $Delta t$ klein gegen $t_0$ ist*. Linearisiert rechnet man viel schneller: eine Ableitung statt Bruchrechnung.
]

#warum[Weshalb der Unterschied so klein ist][
  Nach Taylor (Kapitel 12) ist $Delta f = f'(x_0) Delta x + 1/2 f''(x_0) (Delta x)^2 + dots$. Das Differential behält nur den ersten Summanden. Der weggelassene Rest geht mit $(Delta x)^2$: Ein zehnmal kleinerer Messfehler macht ihn hundertmal kleiner. Beim Quadrat mit $x_0 = 10$:
  #table(columns: (1fr, 1fr, 1fr, 1fr), stroke: none, inset: (x: 4pt, y: 4pt), align: center,
    [$Delta x$], [$Delta f$ (exakt)], [$dif f$ (linear)], [Unterschied],
    table.hline(stroke: 0.4pt),
    [$1$], [$21$], [$20$], [$1$],
    [$0.1$], [$2.01$], [$2$], [$0.01$],
    [$0.01$], [$0.2001$], [$0.2$], [$0.0001$],
  )
]

==== Zuerst nach der gesuchten Grösse auflösen

Oft steht die Funktion nicht fertig da. Man hat ein Gesetz, misst eine Grösse darin und sucht einen Parameter. Dann löst man zuerst nach dem Parameter auf und fasst ihn als Funktion des Messwerts auf.

#bsp[Entladekonstante eines Kondensators][
  Die Spannung ist $U(t) = 12 thin e^(-k t)$ (in Volt). Gemessen wird der Zeitpunkt $t_1$, zu dem die Spannung auf $3$ V gefallen ist. Gesucht ist $k$ als Funktion von $t_1$.
  $ 12 thin e^(-k t_1) &= 3 && quad | : 12 \
    e^(-k t_1) &= 1/4 && quad | ln \
    -k t_1 &= ln(1/4) = -ln 4 && quad | : (-t_1) \
    k(t_1) &= (ln 4)/t_1 $
  $ln 4$ ist einfach eine Zahl, $k$ hat also die Form $c\/t_1$. Ab hier läuft alles wie beim Läufer, zum Beispiel $k'(t_1) = -ln 4\/t_1^2$.
]

#formel[Logarithmusregeln, die man dafür braucht][
  $ ln(a b) = ln a + ln b, wide ln(1/a) = -ln a, wide ln(a^n) = n ln a, wide e^(ln a) = a $
]

==== Mehrere Messgrössen

Hängt das Ergebnis von mehreren Messungen ab, addieren sich die Beiträge. Für ein Potenzprodukt $f = C x^a y^b$ folgt durch Ableiten von $ln f = ln C + a ln x + b ln y$:
$ (dif f)/f = a (dif x)/x + b (dif y)/y. $
Im schlimmsten Fall zeigen alle Fehler in dieselbe Richtung, also addiert man die *Beträge*. Bei einer Summe oder Differenz $f = x plus.minus y$ addieren sich dagegen die absoluten Fehler: $|Delta f| <= delta_x + delta_y$.

#bsp[Dichte eines Zylinders][
  $display(rho = m/(pi r^2 h))$ mit $m = (250 plus.minus 1)$ g, $r = (2.00 plus.minus 0.02)$ cm, $h = (7.00 plus.minus 0.10)$ cm.
  $ rho = 250/(pi dot 4 dot 7) = 2.842 space "g/cm"^3 $
  Exponenten: $m$ hat $1$, $r$ hat $-2$, $h$ hat $-1$. Also
  $ lr(| (dif rho)/rho |) &<= 1/250 + 2 dot 0.02/2.00 + 0.10/7.00 \
    &= 0.4 % + 2.0 % + 1.4 % = 3.8 % $
  $ |dif rho| <= 0.038 dot 2.842 = 0.11 quad => quad rho = (2.84 plus.minus 0.11) space "g/cm"^3. $
  Den grössten Anteil liefert der Radius: Dort lohnt sich genaueres Messen.
]

#fehler[
  - Die Ableitung von $c\/t$ ist $-c\/t^2$. Funktion und Ableitung nicht verwechseln: Das Quadrat im Nenner steht nur in der Ableitung.
  - Bei fallenden Funktionen Maximum und Minimum vertauscht.
  - Zu früh genähert: $x_0 + Delta x approx x_0$ in einer Differenz ergibt $0$.
  - Beim relativen Fehler durch $x_0$ statt durch $f(x_0)$ geteilt.
  - Randwerte falsch eingesetzt: erst $x_0 - delta$ und $x_0 + delta$ hinschreiben (oben $12.4$ und $12.6$), dann rechnen. Kontrolle: Beide Ergebnisse müssen nahe bei $f(x_0)$ liegen.
]

#merke[*Runden:* den Fehler auf ein bis zwei gültige Ziffern angeben, das Ergebnis auf dieselbe Stelle, zum Beispiel $(2.84 plus.minus 0.11) space "g/cm"^3$. Zwischenergebnisse genauer lassen.]

=== Mittelwertsatz

#satz[Mittelwertsatz][Ist $f$ stetig auf $[a, b]$ und differenzierbar auf $(a, b)$, dann gibt es mindestens ein $x_0 in (a, b)$ mit
$ f'(x_0) = (f(b) - f(a))/(b - a). $]

#fg("a02_mws", [Irgendwo zwischen $a$ und $b$ ist die Tangente (grün) parallel zur Sekante (rot).], w: 55%)

#intu[Fährst du in einer Stunde 100 km, dann zeigt der Tacho irgendwann während der Fahrt genau 100 km/h. Die Durchschnittsgeschwindigkeit wird mindestens einmal als Momentangeschwindigkeit erreicht.]

#alltag[*Abschnittskontrolle (Section Control).* In der Schweiz und in Österreich messen Kameras die Zeit, die ein Auto für eine mehrere Kilometer lange Strecke braucht. Wer 10 km in 5 Minuten fährt, hat einen Durchschnitt von 120 km/h. Gemessen wurde die momentane Geschwindigkeit nie, aber nach dem Mittelwertsatz war das Auto mindestens in einem Moment genau 120 km/h schnell. Die Busse ist also mathematisch begründet.]

#bsp[Mittelwertsatz für $f(x) = x^2$ auf $[1, 4]$][
  #grid(columns: (1fr, 5.6cm), column-gutter: 12pt, align: horizon,
  [
    Sekantensteigung: $display((f(4) - f(1))/(4 - 1) = (16 - 1)/3 = 5)$.

    Gesucht $x_0$ mit $f'(x_0) = 2 x_0 = 5$, also $x_0 = 2.5 in (1, 4)$.

    Die Tangente in $x_0 = 2.5$ ist parallel zur Sekante durch $(1, 1)$ und $(4, 16)$.
  ],
  image("figs/a02_mws_bsp.svg", width: 100%))
]

#satz[Folgerungen][
  + *Satz von Rolle:* Ist zusätzlich $f(a) = f(b)$, gibt es ein $x_0$ mit $f'(x_0) = 0$.
  + Ist $f' = 0$ auf einem Intervall, so ist $f$ dort konstant.
  + Ist $f' > 0$ auf einem Intervall, so ist $f$ dort streng wachsend ($f' < 0$: streng fallend).
  + *Abschätzung:* $|f(b) - f(a)| <= max|f'| dot |b - a|$.
]

#bsp[Abschätzung mit dem Mittelwertsatz][
  Zeige $|sin a - sin b| <= |a - b|$. Nach dem Mittelwertsatz ist $sin a - sin b = cos(x_0)(a - b)$ für ein $x_0$ zwischen $a$ und $b$, und $|cos x_0| <= 1$.
]

=== Bernoulli–de l'Hôpital

#satz[Regel von Bernoulli–de l'Hôpital][Liefert $f(x)\/g(x)$ für $x -> a$ die Form $0\/0$ oder $plus.minus oo \/ plus.minus oo$, und sind $f, g$ in der Nähe von $a$ differenzierbar mit $g' != 0$, dann gilt
$ lim_(x -> a) f(x)/g(x) = lim_(x -> a) (f'(x))/(g'(x)), $
sofern der rechte Grenzwert existiert. Das gilt auch für $a = plus.minus oo$ und für einseitige Grenzwerte.]

#intu[Bei $0\/0$ sind Zähler und Nenner beide fast null. Wer gewinnt, hängt davon ab, wer schneller gegen null geht, und das messen die Ableitungen. In der Nähe von $a$ ist $f(x) approx f'(a)(x - a)$ und $g(x) approx g'(a)(x - a)$; der Faktor $(x - a)$ kürzt sich.]

#fehler[
  - *Nur bei $0\/0$ oder $oo\/oo$!* Beispiel: $lim_(x -> 0) (x + 1)\/(x + 2) = 1\/2$ durch Einsetzen. Mit (falschem) l'Hôpital käme $1\/1 = 1$.
  - Zähler und Nenner *getrennt* ableiten, nicht mit der Quotientenregel.
  - Vor jeder erneuten Anwendung prüfen, ob immer noch $0\/0$ oder $oo\/oo$ vorliegt.
]

#bsp[B.H. 1][
  $ lim_(x -> 0) (3x)/(sin x) quad (0/0) quad =^"B.H." lim_(x -> 0) 3/(cos x) = 3. $
]

#bsp[B.H. 2: zweimal anwenden][
  $ lim_(x -> 0) (e^x - 1 - x)/x^2 quad (0/0) quad =^"B.H." lim_(x -> 0) (e^x - 1)/(2x) quad (0/0) quad =^"B.H." lim_(x -> 0) e^x/2 = 1/2. $
]

#rezept[Andere unbestimmte Formen auf $0\/0$ oder $oo\/oo$ bringen][
  #table(columns: (auto, 1fr), stroke: none, inset: (x: 5pt, y: 3.5pt),
    [$0 dot oo$], [Als Bruch schreiben: $f dot g = f\/(1\/g)$. Den «einfacheren» Faktor in den Nenner.],
    [$oo - oo$], [Auf einen gemeinsamen Nenner bringen oder ausklammern.],
    [$1^oo, 0^0, oo^0$], [$f^g = e^(g ln f)$. Den Grenzwert des Exponenten $g ln f$ berechnen (das ist $0 dot oo$), am Schluss $e^("Ergebnis")$.],
  )
]

#bsp[$0 dot oo$: $lim_(x -> 0^+) x ln x$][
  $ lim_(x -> 0^+) x ln x = lim_(x -> 0^+) (ln x)/(1\/x) quad (-oo/oo) quad =^"B.H." lim_(x -> 0^+) (1\/x)/(-1\/x^2) = lim_(x -> 0^+) (-x) = 0. $
  Den Logarithmus lässt man im Zähler: Seine Ableitung $1\/x$ ist einfach.
]

#bsp[$oo - oo$: $lim_(x -> 0) (1/(sin x) - 1/x)$][
  Gemeinsamer Nenner: $display(1/(sin x) - 1/x = (x - sin x)/(x sin x))$, Form $0\/0$.
  $ =^"B.H." lim_(x -> 0) (1 - cos x)/(sin x + x cos x) quad (0/0) quad =^"B.H." lim_(x -> 0) (sin x)/(2 cos x - x sin x) = 0/2 = 0. $
]

#bsp[$0^0$: $lim_(x -> 0^+) x^x$][
  $x^x = e^(x ln x)$, und eben haben wir $x ln x -> 0$ gezeigt. Also $x^x -> e^0 = 1$.
]

== Extremalaufgaben

#idee[Gesucht ist der grösste oder kleinste Wert einer Funktion auf einem Intervall. Kandidaten gibt es nur an drei Sorten von Stellen. Man berechnet die Funktionswerte an allen Kandidaten und vergleicht.]

#rezept[Globale Extrema auf $[a, b]$][
  + *Randpunkte:* $f(a)$ und $f(b)$ berechnen.
  + *Kritische Punkte:* alle $x in (a, b)$ mit $f'(x) = 0$.
  + *Singuläre Punkte:* Stellen, an denen $f'$ nicht existiert (Knicke, z. B. bei Beträgen).
  + *Vergleichen:* Der grösste Wert ist das globale Maximum, der kleinste das globale Minimum.
  Ist das Intervall offen oder unbeschränkt, ersetzt man die Randwerte durch Grenzwerte. Dann kann es sein, dass kein Maximum existiert.
]

#bsp[Extremalaufgabe $f(x) = x^3 - x$ auf $[-1/2, 1]$][
  #grid(columns: (1fr, 5.8cm), column-gutter: 12pt, align: horizon,
  [
    *Randwerte:* $f(-1/2) = -1/8 + 1/2 = 3/8$, $quad f(1) = 0$.

    *Kritische Punkte:* $f'(x) = 3x^2 - 1 = 0 <=> x = plus.minus 1\/sqrt(3)$. Nur $x = 1\/sqrt(3) approx 0.577$ liegt im Intervall ($-0.577 < -0.5$ nicht).
    $ f(1/sqrt(3)) = 1/(3 sqrt(3)) - 1/sqrt(3) = -2/(3 sqrt(3)) = -(2 sqrt(3))/9 approx -0.385. $
    *Vergleich:* Max. $3\/8$ bei $x = -1\/2$ (am Rand!), Min. $-2 sqrt(3)\/9$ bei $x = 1\/sqrt(3)$.
  ],
  image("figs/a02_extrem.svg", width: 100%))
  Das Maximum liegt am Rand, wo $f' != 0$ ist. Wer nur $f' = 0$ löst, findet es nicht.
]

#bsp[Optimierung: Die sparsamste Dose][
  Eine zylindrische Dose soll $V = 1$ Liter fassen. Welche Masse hat sie, wenn möglichst wenig Blech gebraucht wird?

  *Zielfunktion:* Oberfläche $A = 2 pi r^2 + 2 pi r h$ (Deckel, Boden, Mantel).

  *Nebenbedingung:* $V = pi r^2 h = 1$, also $h = 1\/(pi r^2)$. Einsetzen eliminiert $h$:
  $ A(r) = 2 pi r^2 + 2/r, quad r > 0. $
  *Ableiten:* $A'(r) = 4 pi r - 2\/r^2 = 0 <=> r^3 = 1\/(2 pi) <=> r = (2 pi)^(-1\/3) approx 0.54 "dm"$.

  *Ist es ein Minimum?* $A''(r) = 4 pi + 4\/r^3 > 0$. Ausserdem $A -> oo$ für $r -> 0$ und $r -> oo$, also ist es das globale Minimum.

  *Ergebnis:* $h = 1\/(pi r^2) = 2 r$. Die optimale Dose ist so hoch wie breit.
]

#alltag[
  - Echte Konservendosen sind oft höher als breit, weil Deckel und Boden aus dickerem Blech sind und gefalzt werden; das ändert die Zielfunktion. Die Methode bleibt dieselbe.
  - *Bienenwaben* sind sechseckig, weil Sechsecke unter allen Zerlegungen der Ebene in gleich grosse Zellen den kleinsten Umfang haben: am wenigsten Wachs für den meisten Platz.
  - *Licht* nimmt zwischen zwei Punkten den zeitlich kürzesten Weg (Fermat). Minimiert man die Laufzeit mit der Ableitung, folgt das Brechungsgesetz. Ein Rettungsschwimmer, der am Strand schneller rennt als er schwimmt, sollte genau so «gebrochen» zum Ertrinkenden laufen.
]

#rezept[Textaufgabe zur Optimierung][
  + Skizze, Variablen benennen.
  + Zielfunktion aufschreiben (was soll minimal/maximal sein?).
  + Nebenbedingung(en) nutzen, um alle Variablen bis auf eine zu eliminieren.
  + Definitionsbereich der verbleibenden Variablen bestimmen.
  + Globale Extrema mit dem Rezept oben bestimmen. Ränder nicht vergessen!
]

== Komplexe Zahlen

#idee[Die Gleichung $x^2 = -1$ hat keine reelle Lösung, denn Quadrate sind nie negativ. Man führt deshalb eine neue Zahl $i$ ein, die genau diese Gleichung löst, und rechnet mit ihr wie gewohnt. Das Überraschende: Diese eine neue Zahl genügt. Mit ihr hat _jede_ Polynomgleichung eine Lösung.]

#defn[Komplexe Zahl][Eine komplexe Zahl hat die Form
$ z = x + i y, wide x, y in RR, wide i^2 = -1. $
- *Realteil:* $Re(z) = x$
- *Imaginärteil:* $Im(z) = y$ (eine reelle Zahl, _ohne_ das $i$!)
Die Menge aller komplexen Zahlen heisst $CC$. Zwei komplexe Zahlen sind gleich, wenn Real- _und_ Imaginärteil übereinstimmen.]

#intu[Eine komplexe Zahl ist ein Punkt in der Ebene, der *Gaussschen Zahlenebene*: $x$ nach rechts, $y$ nach oben. Die reellen Zahlen sind die waagrechte Achse. $i$ liegt eine Einheit über der $0$. Man kann $z$ auch als Pfeil vom Ursprung zum Punkt $(x, y)$ sehen.]

#alltag[Komplexe Zahlen sind kein Gedankenspiel, sondern Werkzeug: In der *Elektrotechnik* (wo man $j$ statt $i$ schreibt) rechnet man Wechselstromkreise mit komplexen Widerständen; eine Spule hat den Widerstand $j omega L$, ein Kondensator $1\/(j omega C)$. Ohne sie bräuchte man Differentialgleichungen, mit ihnen reicht das Ohmsche Gesetz. *Signalverarbeitung* (Handy, WLAN, MP3, JPEG), *Regelungstechnik* (Autopilot, Tempomat) und die *Quantenmechanik* sind ohne komplexe Zahlen nicht denkbar.]

=== Konjugiert komplexe Zahl

#grid(columns: (1fr, 4.6cm), column-gutter: 12pt, align: horizon,
  defn[Konjugation][Die *konjugiert komplexe Zahl* $overline(z)$ entsteht durch Spiegelung an der reellen Achse:
  $ z = x + i y quad -> quad overline(z) = x - i y $
  Das Vorzeichen des Imaginärteils kehrt sich um. (In Polarform kehrt sich der Winkel um: $overline(r e^(i phi)) = r e^(-i phi)$, Kapitel 6.)],
  image("figs/a03_konj.svg", width: 100%))

#formel[Eigenschaften][
  #table(columns: (1fr, 1fr, 1fr), stroke: none, inset: (x: 4pt, y: 4pt),
    [$z overline(z) = |z|^2 = x^2 + y^2$], [$overline(z + w) = overline(z) + overline(w)$], [$overline(z w) = overline(z) dot overline(w)$],
    [$overline(z \/ w) = overline(z) \/ overline(w)$], [$overline(overline(z)) = z$], [$z + overline(z) = 2 Re(z), quad z - overline(z) = 2i Im(z)$],
  )
  Und: $z$ ist reell $<=>$ $z = overline(z)$.
]

#merke[$z overline(z) = |z|^2$ ist _immer reell und nicht negativ_. Das ist der Grund, warum man beim Dividieren mit dem Konjugierten des Nenners erweitert: Der Nenner wird dadurch reell.]

== Rechenarten

=== Addition und Subtraktion

#grid(columns: (1fr, 5.2cm), column-gutter: 12pt, align: horizon,
  [
    Man addiert Real- und Imaginärteil getrennt:
    $ z_1 plus.minus z_2 = (x_1 plus.minus x_2) + i (y_1 plus.minus y_2). $
    Geometrisch ist das die *Vektoraddition*: Pfeile aneinanderhängen (Parallelogramm). Die Polarform hilft hier nicht, also immer kartesisch rechnen.

    #bsp[Addition][
      $z_1 = 3 + i$, $z_2 = 1 + 2i$:
      $ z_1 + z_2 = 4 + 3i, quad z_1 - z_2 = 2 - i. $
    ]
  ],
  image("figs/a03_add.svg", width: 100%))

=== Multiplikation

#formel[Multiplikation (kartesisch)][
  $ (x_1 + i y_1)(x_2 + i y_2) = (x_1 x_2 - y_1 y_2) + i(x_1 y_2 + x_2 y_1) $
  Ausmultiplizieren wie bei reellen Zahlen und $i^2 = -1$ benutzen. In Polarform geht es oft schneller (Kapitel 6).
]

#bsp[Kartesisch][
  $(3 + i)(1 + 2 i) = 3 + 6i + i + 2i^2 = 3 + 7i - 2 = 1 + 7i$. Einfach ausmultiplizieren und $i^2 = -1$ benutzen.
]

=== Division

#formel[Division (kartesisch)][
  $ z_1/z_2 = (z_1 overline(z_2))/(z_2 overline(z_2)) = (z_1 overline(z_2))/(|z_2|^2) $
  Mit dem Konjugierten des Nenners erweitern: Der Nenner wird reell. In Polarform: Beträge dividieren, Winkel subtrahieren (Kapitel 6).
]

#bsp[Kartesisch][
  $ (3 + i)/(1 + 2 i) = ((3 + i)(1 - 2 i))/((1 + 2 i)(1 - 2 i)) = (3 - 6i + i - 2i^2)/(1 + 4) = (5 - 5i)/5 = 1 - i. $
]

#merke[$1\/i = -i$, denn $i dot (-i) = -i^2 = 1$. Und allgemein $1\/z = overline(z)\/|z|^2$; für $|z| = 1$ ist also $1\/z = overline(z)$.]

== Wo man das im Alltag und im Beruf braucht

#alltag[*Optimieren mit der Ableitung: die Getränkedose.* Gesucht ist ein Zylinder mit festem Volumen $V$ und möglichst wenig Blech. Mit $O = 2 pi r^2 + 2 V\/r$ liefert $O' = 0$ den Radius $r = root(3, V\/(2 pi))$ und die Höhe $h = 2 r$. Für $V = 330$ cm³ ist das $r approx 3.7$ cm und $h approx 7.5$ cm. Echte Dosen sind schlanker ($r approx 3.3$ cm, $h approx 11.5$ cm), weil sie in der Hand liegen, sich stapeln lassen und besser aussehen sollen. Die Rechnung ist trotzdem der Massstab: Sie zeigt, was der Hersteller für ein bestimmtes Aussehen «bezahlt». Dieselbe Methode senkt Kosten in jedem Betrieb: Verpackungen, Tanks, Leitungsquerschnitte, Lagerhaltung.]

#alltag[*Fraktale aus $z^2 + c$.* Wiederholt man $z_(n+1) = z_n^2 + c$ in der komplexen Ebene und färbt jeden Punkt $c$ danach, ob die Folge beschränkt bleibt, erhält man die Mandelbrot-Menge, eine der berühmtesten Figuren der Mathematik. Dieselbe Regel, die man mit zwei Zeilen Code programmiert, erzeugt unendlich viele Details. Die Technik der Iteration komplexer Funktionen wird auch für Computergrafik (Landschaften, Wolken) und für die Untersuchung chaotischer Systeme genutzt.]

#aufgaben()

#aufg[Grenzwerte mit l'Hôpital][
  Berechne (a) $display(lim_(x -> 0) (x - sin x)/x^3)$, (b) $display(lim_(x -> oo) x (e^(1\/x) - 1))$, (c) $display(lim_(x -> 0^+) (1 + x)^(1\/x))$.
][
  (a) Dreimal $0\/0$:
  $ lim (1 - cos x)/(3x^2) = lim (sin x)/(6x) = lim (cos x)/6 = 1/6. $
  (b) Form $oo dot 0$. Mit $u = 1\/x -> 0^+$: $display(lim_(u -> 0^+) (e^u - 1)/u =^"B.H." lim e^u/1 = 1)$.

  (c) Form $1^oo$. Exponent: $display((ln(1 + x))/x =^"B.H." 1/(1 + x) -> 1)$. Also Grenzwert $e^1 = e$.
]

#aufg[Tiefe eines Brunnens][
  Ein Stein fällt $t = (2.00 plus.minus 0.05)$ s lang, die Tiefe ist $h(t) = 4.905 thin t^2$ (in m). (a) Berechne $h$ sowie den grössten und kleinsten möglichen Wert. (b) Berechne $dif h$ und $dif h\/h$. (c) Berechne $Delta h$ und $Delta h\/h$ exakt und vergleiche.
][
  (a) $h(2.00) = 19.62$. $h$ wächst mit $t$, also $h_min = h(1.95) = 18.65$ und $h_max = h(2.05) = 20.61$.

  (b) $h'(t) = 9.81 thin t$, also
  $ dif h = 9.81 dot 2.00 dot (plus.minus 0.05) = plus.minus 0.98 space "m" $
  $ (dif h)/h = 2 (dif t)/t = 2 dot (plus.minus 2.5 %) = plus.minus 5 %. $

  (c) Ausmultiplizieren:
  $ Delta h &= 4.905 ((t + Delta t)^2 - t^2) \
    &= 4.905 (2 t thin Delta t + (Delta t)^2) $
  $ (Delta h)/h = 2 (Delta t)/t + ((Delta t)/t)^2 $
  Für $Delta t = plus.minus 0.05$: $Delta h = +0.99$ bzw. $-0.97$, relativ $+5.06 %$ bzw. $-4.94 %$. Der Unterschied zur Näherung ist gerade der quadratische Term.
]

#aufg[Zerfallskonstante aus der Halbwertszeit][
  Ein Stoff zerfällt nach $N(t) = N_0 e^(-lambda t)$. Die Halbwertszeit wird mit $T = (8.0 plus.minus 0.2)$ Tagen gemessen. (a) Bestimme $lambda(T)$ und den Messwert. (b) Grösster und kleinster Wert? (c) Linearisierter absoluter und relativer Fehler. (d) Dasselbe exakt.
][
  (a) Aus $N(T) = N_0\/2$ folgt $e^(-lambda T) = 1\/2$, also $-lambda T = -ln 2$ und
  $ lambda(T) = (ln 2)/T, wide lambda(8.0) = 0.0866 space "pro Tag". $
  (b) $lambda$ fällt mit $T$: $lambda_max = lambda(7.8) = 0.0889$, $lambda_min = lambda(8.2) = 0.0845$.

  (c) $lambda'(T) = -ln 2\/T^2$, also
  $ dif lambda = -(ln 2)/64 dot (plus.minus 0.2) = minus.plus 0.0022, wide (dif lambda)/lambda = -(dif T)/T = minus.plus 2.5 %. $
  (d) Hauptnenner:
  $ Delta lambda &= (ln 2)/(T + Delta T) - (ln 2)/T \
    &= -(ln 2 thin Delta T)/(T (T + Delta T)) $
  $ (Delta lambda)/lambda = -(Delta T)/(T + Delta T) $
  Für $Delta T = +0.2$: $Delta lambda = -0.0021$ (also $-2.4 %$). Für $Delta T = -0.2$: $Delta lambda = +0.0022$ (also $+2.6 %$).
]

#aufg[Extremwertaufgabe][
  Aus einem rechteckigen Blech $16 times 10$ cm werden an den Ecken Quadrate der Seitenlänge $x$ ausgeschnitten und die Ränder hochgebogen. Für welches $x$ wird das Volumen der offenen Schachtel maximal?
][
  $V(x) = x (16 - 2x)(10 - 2x) = 4x^3 - 52x^2 + 160x$, sinnvoll für $0 <= x <= 5$.

  $V'(x) = 12x^2 - 104x + 160 = 4(3x^2 - 26x + 40) = 0 <=> x = (26 plus.minus sqrt(676 - 480))/6 = (26 plus.minus 14)/6$, also $x = 2$ oder $x = 20\/3$. Nur $x = 2$ liegt im Intervall.

  Vergleich: $V(0) = V(5) = 0$, $V(2) = 2 dot 12 dot 6 = 144$. Maximum bei $x = 2$ cm mit $144 "cm"^3$.
]

#aufg[Kartesisch rechnen][
  Berechne (a) $display((2 + i)/(1 - i))$, (b) $(1 + 2i)^2 (1 - i)$, (c) $i^(2026)$. (d) Bestimme $z = x + i y$ mit $2 z + overline(z) = 3 - i$.
][
  (a) Mit dem Konjugierten $1 + i$ erweitern:
  $ (2 + i)/(1 - i) = ((2 + i)(1 + i))/((1 - i)(1 + i)) = (2 + 2i + i + i^2)/2 = (1 + 3i)/2 = 1/2 + 3/2 i. $
  (b) Zuerst das Quadrat, dann das Produkt:
  $ (1 + 2i)^2 = 1 + 4i + 4 i^2 = -3 + 4i $
  $ (-3 + 4i)(1 - i) = -3 + 3i + 4i - 4 i^2 = 1 + 7i. $
  (c) Die Potenzen von $i$ wiederholen sich mit Periode 4: $i, -1, -i, 1$. Wegen $2026 = 4 dot 506 + 2$ ist $i^(2026) = i^2 = -1$.

  (d) Einsetzen und Real- und Imaginärteil vergleichen:
  $ 2(x + i y) + (x - i y) = 3x + i y = 3 - i $
  $ 3x = 3 quad => quad x = 1, wide y = -1 quad => quad z = 1 - i. $
]

#kurz[
  - Fehler exakt: $Delta f = f(x_0 + Delta x) - f(x_0)$, erst umformen, dann allenfalls $x_0 + Delta x approx x_0$. Extremwerte monotoner Funktionen an den Rändern $x_0 plus.minus delta$.
  - Fehler linearisiert: $dif f = f'(x_0) dif x$. Relativer Fehler $dif f\/f$; bei $x^n$ ist er $n$-mal der relative Fehler von $x$.
  - Mittelwertsatz: Irgendwo ist die Tangente parallel zur Sekante. $f' = 0$ auf einem Intervall $=>$ $f$ konstant.
  - l'Hôpital nur bei $0\/0$ und $oo\/oo$; andere Formen erst umformen ($0 dot oo$ als Bruch, $1^oo$ mit $e^(g ln f)$).
  - Globale Extrema: Ränder, $f' = 0$, Stellen ohne Ableitung, vergleichen.
  - $z = x + i y$, $i^2 = -1$. Addieren komponentenweise, multiplizieren durch Ausmultiplizieren, dividieren durch Erweitern mit $overline(z_2)$. $z overline(z) = |z|^2$.
]
