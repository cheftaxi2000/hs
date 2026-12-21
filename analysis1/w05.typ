#import "lib.typ": *

= Fehlerrechnung, Extremwerte und komplexe Zahlen

#woche(5, [II.2–4, A · Skript II.17–34, PolyBook])[Zwei Themen in einer Woche. Zuerst Anwendungen der Ableitung: Differentiale und Fehlerrechnung, Mittelwertsatz, Bernoulli–de l'Hôpital und Extremalaufgaben. Dann der Start in die komplexen Zahlen: Was ist $i$, und wie rechnet man kartesisch?]

== Differentiale, Mittelwertsatz und l'Hôpital

=== Fehlerrechnung

#idee[Misst man eine Grösse $x$ mit einem kleinen Fehler $dif x$, wie gross ist dann der Fehler einer daraus berechneten Grösse $f(x)$? Antwort mit der Linearisierung: Der Fehler wird mit der Steigung $f'(x)$ multipliziert.]

#formel[Fehlerfortpflanzung][
  $ "absoluter Fehler:" quad dif f = f'(x) dif x, wide "relativer Fehler:" quad (dif f)/f = (f'(x))/(f(x)) dif x. $
]

#merke[Für Potenzen $f = c x^n$ ist $(dif f)\/f = n dot (dif x)\/x$: *Der relative Fehler wird mit dem Exponenten multipliziert.* Ein Fehler von 1 % im Radius gibt 2 % Fehler in der Kreisfläche und 3 % im Kugelvolumen.]

#bsp[Zylindervolumen][
  $V = pi r^2 h$ mit $h = 1$, Radius mit 1 % Fehler gemessen. $V'(r) = 2 pi r$, also
  $ (dif V)/V = (2 pi r dif r)/(pi r^2) = 2 (dif r)/r = 2 dot 1 % = 2 %. $
]

#alltag[*Pizza.* Eine Pizza mit 33 cm statt 30 cm Durchmesser hat 10 % mehr Durchmesser, aber etwa 20 % mehr Pizza (exakt 21 %), denn die Fläche geht mit $d^2$. Ebenso in der Technik: Misst man den Durchmesser einer Welle mit 1 % Fehler, ist ihre berechnete Querschnittsfläche um 2 % unsicher, und ihr Widerstand gegen Verdrehen (geht mit $d^4$) sogar um 4 %.]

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
  - Differential $dif f = f' dif x$. Relativer Fehler einer Potenz $x^n$: $n$-mal der relative Fehler von $x$.
  - Mittelwertsatz: Irgendwo ist die Tangente parallel zur Sekante. $f' = 0$ auf einem Intervall $=>$ $f$ konstant.
  - l'Hôpital nur bei $0\/0$ und $oo\/oo$; andere Formen erst umformen ($0 dot oo$ als Bruch, $1^oo$ mit $e^(g ln f)$).
  - Globale Extrema: Ränder, $f' = 0$, Stellen ohne Ableitung, vergleichen.
  - $z = x + i y$, $i^2 = -1$. Addieren komponentenweise, multiplizieren durch Ausmultiplizieren, dividieren durch Erweitern mit $overline(z_2)$. $z overline(z) = |z|^2$.
]
