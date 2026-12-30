#import "lib.typ": *

= Flächen, Bogenlängen und Potenzreihen

#woche(11, [III.6–8, VIII.1–2 · Skript III.30–44, VIII.3–8])[Zuerst die ersten Anwendungen des Integrals: Flächen (auch in Parameter- und Polarform) und Bogenlängen. Dann zurück zu den Reihen: Wann konvergiert eine unendliche Summe, und für welche $x$ konvergiert eine Potenzreihe?]

== Anwendungen der Integralrechnung

#idee[Alle Anwendungen folgen demselben Muster: Zerlege das Objekt in kleine Stücke, schreibe den Beitrag $dif A$, $dif s$, $dif V$ eines Stücks auf, und integriere. Wer dieses Muster versteht, muss die Formeln nicht auswendig lernen.]

=== Flächen

#formel[Fläche zwischen Kurve und $x$-Achse][
  $ A = integral_(x_1)^(x_2) f(x) dif x = integral_(t_1)^(t_2) y(t) dot(x)(t) dif t $
  (Parameterform: $y$ ist die Höhe, $dif x = dot(x) dif t$ die Breite des Streifens.)
]

#formel[Fläche zwischen Kurve und $y$-Achse][
  $ A = integral_(y_1)^(y_2) x dif y = integral_(t_1)^(t_2) x(t) dot(y)(t) dif t = integral_(x_1)^(x_2) x f'(x) dif x $
  (Waagrechte Streifen der Länge $x$ und der Dicke $dif y = dot(y) dif t = f'(x) dif x$.)
]

#fgs(("a04_param_x", "a04_param_y"), [Links senkrechte Streifen $y dif x$ bis zur $x$-Achse, rechts waagrechte Streifen $x dif y$ bis zur $y$-Achse.])

#formel[Fläche zwischen zwei Kurven][
  $ A = integral_a^b (g(x) - f(x)) dif x quad "mit" g >= f "auf" [a, b] $
  Die Grenzen sind meist die Schnittpunkte. Wechseln $f$ und $g$ die Rolle, muss man aufteilen.
]

#alltag[
  - Die Fläche eines Grundstücks, das an einen Bach grenzt, misst ein Geometer mit genau dieser Formel: Bachufer als Funktion, Integral bis zur geraden Grundstücksgrenze.
  - Die *Arbeit eines Motors* pro Takt ist die Fläche, die die Kurve im Druck-Volumen-Diagramm einschliesst. Je grösser die Fläche, desto mehr Arbeit.
]

#bsp[Zwischen Gerade und Parabel][
  #grid(columns: (1fr, 5.6cm), column-gutter: 12pt, align: horizon,
  [
    Fläche zwischen $f(x) = x^2$ und $g(x) = x + 2$.

    *Schnittpunkte:* $x^2 = x + 2 <=> x^2 - x - 2 = 0 <=> x = -1$ oder $x = 2$.

    *Wer liegt oben?* Bei $x = 0$: $g = 2 > f = 0$.
    $ A = integral_(-1)^2 (x + 2 - x^2) dif x = [x^2/2 + 2x - x^3/3]_(-1)^2 $
    $ = (2 + 4 - 8/3) - (1/2 - 2 + 1/3) = 10/3 + 7/6 = 9/2. $
  ],
  image("figs/a04_zwischen.svg", width: 100%))
]

#bsp[Ellipse und $y$-Achse][
  #grid(columns: (1fr, 5.0cm), column-gutter: 12pt, align: horizon,
  [
    Ellipse $x(t) = a cos t$, $y(t) = b sin t$. Gesucht ist die Fläche zwischen dem Bogen für $t in [0, pi\/3]$ und der $y$-Achse.

    $x(t) dot(y)(t) = a cos t dot b cos t = a b cos^2 t$, also
    $ A = a b integral_0^(pi\/3) cos^2 t dif t. $
  ],
  image("figs/a04_ellipse_y.svg", width: 100%))
  Mit $cos^2 t = (1 + cos 2t)\/2$:
  $ A = (a b)/2 [t + (sin 2t)/2]_0^(pi\/3) = (a b)/2 (pi/3 + sqrt(3)/4) = a b (4 pi + 3 sqrt(3))/24. $
  Kontrolle: Für $t in [0, pi\/2]$ käme $a b pi\/4$ heraus, ein Viertel der Ellipsenfläche $pi a b$. Unser Wert $approx 0.74 a b$ ist etwas kleiner als $pi\/4 approx 0.785$, das passt.
]

#bsp[Fläche unter einem Zykloidenbogen][
  Ein Rad mit Radius $1$ rollt auf der $x$-Achse. Ein Punkt am Rand beschreibt die Zykloide $x(t) = t - sin t$, $y(t) = 1 - cos t$; ein Bogen gehört zu einer Umdrehung, $t in [0, 2 pi]$. Mit der Parameterform $A = integral y dot(x) dif t$ und $dot(x) = 1 - cos t$:
  $ A = integral_0^(2 pi) (1 - cos t)^2 dif t = integral_0^(2 pi) (1 - 2 cos t + cos^2 t) dif t = 2 pi - 0 + pi = 3 pi. $
  Dabei ist $integral_0^(2 pi) cos^2 t dif t = pi$, weil $cos^2$ über eine Periode im Mittel $1\/2$ ist.
  #align(center, image("figs/a04_zykloide.svg", width: 82%))
  Die Fläche unter einem Bogen ist genau *dreimal die Fläche des rollenden Rades* (Roberval, um 1634). Die Formel funktioniert hier ohne Aufteilen, weil $x(t)$ monoton wächst ($dot(x) = 1 - cos t >= 0$): Jeder Streifen $y dif x$ wird genau einmal und mit positivem Vorzeichen gezählt. Läuft eine Kurve stellenweise nach links ($dot(x) < 0$), zählen die Streifen dort negativ.
]

#formel[Sektorfläche][
  Fläche, die der Ortsvektor beim Durchlaufen der Kurve überstreicht (vom Ursprung aus):
  $ A = 1/2 integral_(t_1)^(t_2) (x dot(y) - dot(x) y) dif t = 1/2 integral_(phi_1)^(phi_2) r(phi)^2 dif phi. $
]

#grid(columns: (1fr, 4.4cm), column-gutter: 12pt, align: horizon,
  warum[Sektorformel][Ein schmaler Sektor mit Winkel $dif phi$ ist fast ein Dreieck mit zwei Seiten der Länge $r$ und dem Winkel $dif phi$ dazwischen. Seine Fläche ist $1/2 r dot r dif phi = 1/2 r^2 dif phi$. Für einen Kreis ($r = R$) und den vollen Winkel $2 pi$ ergibt das $pi R^2$. #sym.checkmark],
  image("figs/a04_sektor.svg", width: 100%))

#bsp[Sektorfläche der archimedischen Spirale][
  #grid(columns: (1fr, 6.0cm), column-gutter: 12pt, align: horizon,
  [
    $r(phi) = 1 + phi$, gesucht ist der Sektor zwischen $phi_1 = pi\/6$ und $phi_2 = 5 pi\/6$.
    $ A = 1/2 integral_(pi\/6)^(5pi\/6) (1 + phi)^2 dif phi = 1/2 [(1 + phi)^3/3]_(pi\/6)^(5pi\/6). $
    Die Stammfunktion $(1+phi)^3\/3$ (lineare Substitution) spart das Ausmultiplizieren.
  ],
  image("figs/a04_spirale.svg", width: 100%))
  Ausgerechnet (oder über $(phi^2 + 2phi + 1)$ wie in der Vorlage):
  $ A = 1/2 [(125 pi^3 - pi^3)/(3 dot 216) + (25 pi^2 - pi^2)/36 + (5pi - pi)/6] = (31 pi^3)/324 + pi^2/3 + pi/3 approx 7.30. $
]

#merke[*Vorzeichen.* Ohne Betrag liefert die Sektorformel eine Fläche mit Vorzeichen: In Polarkoordinaten ist $x dot(y) - y dot(x) = r^2 dot(phi)$. Dreht der Ortsvektor im Gegenuhrzeigersinn ($dot(phi) > 0$), ist der Beitrag positiv, im Uhrzeigersinn negativ. Deshalb steht in der Formel für geschlossene Kurven unten der Betrag.]

#formel[Fläche zwischen zwei Polarkurven][Liegt für $phi in [phi_1, phi_2]$ die Kurve $r_1(phi)$ innen und $r_2(phi)$ aussen, so ist die Fläche dazwischen
$ A = 1/2 integral_(phi_1)^(phi_2) (r_2(phi)^2 - r_1(phi)^2) dif phi. $
Bei zwei aufeinanderfolgenden Windungen derselben Spirale ist $r_2(phi) = r(phi + 2 pi)$.]

#bsp[Zwischen zwei Windungen der Spirale $r = e^phi$][
  #grid(columns: (1fr, 5.0cm), column-gutter: 12pt, align: horizon,
  [
    Gesucht ist die Fläche im ersten Quadranten zwischen der ersten Windung ($0 <= phi <= pi\/2$) und der zweiten ($2 pi <= phi <= 5 pi\/2$). Äussere minus innere Windung, beide über denselben Winkelbereich:
    $ A &= 1/2 integral_0^(pi\/2) (e^(2(phi + 2 pi)) - e^(2 phi)) dif phi \
      &= 1/2 (e^(4 pi) - 1) integral_0^(pi\/2) e^(2 phi) dif phi \
      &= 1/4 (e^(4 pi) - 1)(e^pi - 1). $
  ],
  image("figs/a04_windungen.svg", width: 100%))
  Ausmultipliziert ist das die Form aus der Übung, $A = 1/4 (e^(5 pi) - e^(4 pi) - e^pi + 1) approx 1.59 dot 10^6$. Die Zahl ist riesig, weil $r$ bei jeder Umdrehung um den Faktor $e^(2 pi) approx 535$ wächst. Die Abbildung zeigt deshalb das Prinzip an der flacheren Spirale $r = e^(phi\/5)$; massstäblich wäre die innere Windung nicht zu sehen.
]

#formel[Fläche einer geschlossenen Kurve][Ist $vr(t_1) = vr(t_2)$ (die Kurve schliesst sich), so ist die eingeschlossene Fläche
$ A = |integral_(t_1)^(t_2) x dot(y) dif t| = |integral_(t_1)^(t_2) y dot(x) dif t| = 1/2 |integral_(t_1)^(t_2) (x dot(y) - y dot(x)) dif t|. $
Beispiel Ellipse: $integral_0^(2pi) a cos t dot b cos t dif t = pi a b$.]

#bsp[Ellipse, deren Rand durch den Ursprung geht][
  #grid(columns: (1fr, 5.2cm), column-gutter: 12pt, align: horizon,
  [
    $x = 2 cos t$, $y = 1 + sin t$, $t in [0, 2 pi]$: eine Ellipse mit Mittelpunkt $(0, 1)$ und Halbachsen $2$ und $1$. Der Ursprung liegt _auf_ dem Rand (bei $t = 3 pi\/2$).

    $dot(x) = -2 sin t$, $dot(y) = cos t$, also
    $ x dot(y) - y dot(x) = 2 cos^2 t + 2 (1 + sin t) sin t = 2 + 2 sin t. $
  ],
  image("figs/a04_ellipse_sektor.svg", width: 100%))
  $ A = 1/2 integral_0^(2 pi) (2 + 2 sin t) dif t = 1/2 [2 t - 2 cos t]_0^(2 pi) = 2 pi. $
  Kontrolle: Ellipsenfläche $pi a b = pi dot 2 dot 1 = 2 pi$ #sym.checkmark
]

#warum[Bei geschlossenen Kurven ist die Lage des Ursprungs egal][
  Verschiebt man den Ursprung um $(c_1, c_2)$, so wird aus $x dot(y) - y dot(x)$ der Ausdruck $(x - c_1) dot(y) - (y - c_2) dot(x)$. Der Unterschied $-c_1 dot(y) + c_2 dot(x)$ hat das Integral $-c_1 (y(t_2) - y(t_1)) + c_2 (x(t_2) - x(t_1))$, und das ist null, weil die Kurve dort endet, wo sie angefangen hat. Anschaulich: Was der Ortsvektor ausserhalb der Kurve überstreicht, überstreicht er später in umgekehrter Richtung wieder, und die beiden Beiträge heben sich auf. Darum darf der Ursprung innen, aussen oder wie hier auf dem Rand liegen. Bei einem _offenen_ Kurvenstück gilt das nicht: Dort hängt die Sektorfläche vom Ursprung ab.
]

=== Bogenlänge

#grid(columns: (1fr, 4.6cm), column-gutter: 12pt, align: horizon,
  [
    Ein kurzes Kurvenstück ist fast gerade. Nach Pythagoras ist seine Länge
    $ dif s = sqrt((dif x)^2 + (dif y)^2) = sqrt(dot(x)^2 + dot(y)^2) dif t. $
    Alle Stücke aufaddiert:
  ],
  image("figs/a04_bogen.svg", width: 100%))

#formel[Bogenlänge][
  $ L = integral_(t_1)^(t_2) |dot(vr)(t)| dif t = integral_(t_1)^(t_2) sqrt(dot(x)^2 + dot(y)^2) dif t = integral_(x_1)^(x_2) sqrt(1 + f'(x)^2) dif x = integral_(phi_1)^(phi_2) sqrt(r^2 + dot(r)^2) dif phi $
  In Worten: Geschwindigkeit (Betrag) mal Zeit.
]

#bsp[Zwei Kontrollen][
  - *Kreisumfang:* $vr(t) = (R cos t, R sin t)$, $|dot(vr)| = sqrt(R^2 sin^2 t + R^2 cos^2 t) = R$, also $L = integral_0^(2pi) R dif t = 2 pi R$. #sym.checkmark
  - *Strecke:* $y = 3\/4 thin x$ für $0 <= x <= 4$. $sqrt(1 + f'^2) = sqrt(1 + 9\/16) = 5\/4$, also $L = 5\/4 dot 4 = 5$: die Hypotenuse des Dreiecks mit den Katheten $4$ und $3$. #sym.checkmark
  Solche Kontrollen an Kurven mit bekannter Länge sind die schnellste Art, eine Formel oder eine Rechnung zu prüfen.
]

#bsp[Länge eines Zykloidenbogens][
  $x = t - sin t$, $y = 1 - cos t$, $t in [0, 2 pi]$ wie oben. $dot(x) = 1 - cos t$, $dot(y) = sin t$:
  $ dot(x)^2 + dot(y)^2 = 1 - 2 cos t + cos^2 t + sin^2 t = 2 - 2 cos t = 4 sin^2 (t/2), $
  mit der Halbwinkelformel $1 - cos t = 2 sin^2 (t\/2)$. Also $sqrt(dot(x)^2 + dot(y)^2) = 2 |sin(t\/2)|$. Für $t in [0, 2 pi]$ liegt $t\/2$ in $[0, pi]$, dort ist $sin(t\/2) >= 0$, und der Betrag fällt weg. Mit $u = t\/2$, $dif t = 2 dif u$:
  $ L = integral_0^(2 pi) 2 sin(t/2) dif t = integral_0^pi 4 sin u dif u = [-4 cos u]_0^pi = 8. $
  Ein Bogen ist genau *vier Raddurchmesser* lang (Wren, 1658), mehr als der Weg $2 pi approx 6.28$, den die Nabe in derselben Zeit zurücklegt. Der Randpunkt ist mal schneller, mal langsamer als die Nabe (oben doppelt so schnell, unten steht er still), im Mittel aber schneller.
]

#fehler[Den Betrag unter der Wurzel vergessen: $sqrt(4 sin^2 u) = 2 |sin u|$, nicht $2 sin u$. Über zwei Zykloidenbögen ($t in [0, 4 pi]$) gäbe $integral 2 sin(t\/2) dif t$ null statt $16$. Immer prüfen, welches Vorzeichen der Ausdruck auf dem Intervall hat, und notfalls aufteilen.]

#bsp[Bogenlänge einer logarithmischen Spirale][
  #grid(columns: (1fr, 5.6cm), column-gutter: 12pt, align: horizon,
  [
    $r(phi) = e^(0.5 phi)$, $phi in [0, 1]$.

    $dot(r) = 0.5 e^(0.5 phi)$, also
    $ r^2 + dot(r)^2 = e^phi + 0.25 e^phi = 5/4 e^phi, $
    $ sqrt(r^2 + dot(r)^2) = sqrt(5)/2 e^(phi\/2). $
  ],
  image("figs/a04_logspirale.svg", width: 100%))
  $ L = sqrt(5)/2 integral_0^1 e^(phi\/2) dif phi = sqrt(5)/2 [2 e^(phi\/2)]_0^1 = sqrt(5) (e^(1\/2) - 1) approx 1.45. $
  Allgemein gilt für $r = e^(c phi)$: $sqrt(r^2 + dot(r)^2) = sqrt(1 + c^2) thin r$, also $L = sqrt(1 + c^2)\/c dot (r(phi_2) - r(phi_1))$. Die Bogenlänge ist proportional zum Zuwachs des Radius. Für $r = e^phi$ und $phi in [0, pi\/2]$ ergibt das $L = sqrt(2) (e^(pi\/2) - 1) approx 5.39$.
]

#alltag[Wie viel Kabel braucht eine Stromleitung zwischen zwei Masten, die 300 m auseinanderstehen und deren Kabel durchhängt? Die Bogenlänge der Kettenlinie $y = a cosh(x\/a)$; dank $1 + sinh^2 = cosh^2$ lässt sich das Integral exakt lösen. Auch ein Velocomputer misst eine Bogenlänge: Er zählt Radumdrehungen und multipliziert mit dem Umfang, egal wie kurvig der Weg ist.]

#merke[Bogenlängen führen oft auf schwierige Integrale, weil die Wurzel stört. Aufgaben sind deshalb meist so gebaut, dass unter der Wurzel ein vollständiges Quadrat entsteht, z. B. $1 + sinh^2 = cosh^2$ oder $(a + b)^2$. Wenn sich die Wurzel nicht auflöst, nochmals rechnen!]

== Konvergenz von Reihen

#idee[Bevor man Potenzreihen versteht, muss man wissen, wann eine unendliche Summe von Zahlen überhaupt einen Wert hat. Die Vorlage behandelt das nur kurz. Hier kommen die Kriterien, mit denen man in Prüfungen Konvergenz nachweist.]

=== Wiederholung

Eine Reihe $sum_(k=0)^oo a_k$ *konvergiert* gegen $S$, wenn die Folge der Partialsummen $s_n = a_0 + a_1 + dots + a_n$ gegen $S$ konvergiert (Kapitel 1). Sonst *divergiert* sie.

#bsp[Die Begriffe auseinanderhalten: $1 + 1/2 + 1/4 + dots$][
  #table(columns: (auto, 1fr), stroke: none, inset: (x: 5pt, y: 3.5pt),
    table.hline(stroke: 0.6pt),
    [*Folge* (der Glieder)], [$(a_k) = (1, 1/2, 1/4, 1/8, dots)$, also $a_k = (1/2)^k$],
    [*Folgenglied*], [eine einzelne Zahl daraus, z. B. $a_2 = 1\/4$],
    [*Partialsumme*], [eine endliche Summe, z. B. $s_2 = 1 + 1/2 + 1/4 = 7/4$],
    [*Partialsummenfolge*], [$(s_n) = (1, 3/2, 7/4, 15/8, dots)$; mit der Summenformel $s_n = 2 - (1/2)^n$],
    [*Reihe*], [$sum_(k=0)^oo (1/2)^k$: das ist (streng genommen) die Partialsummenfolge],
    [*Reihenwert*], [ihr Grenzwert $lim s_n = 2$, falls er existiert],
    table.hline(stroke: 0.6pt),
  )
  Die Glieder gehen gegen $0$, die Partialsummen gegen $2$. Wer in einer Aufgabe «die Reihe konvergiert gegen $0$» schreibt, hat Folge und Reihe verwechselt.
]

#satz[Nullfolgenkriterium (notwendige Bedingung)][Konvergiert $sum a_k$, so ist $(a_k)$ eine Nullfolge: $lim_(k -> oo) a_k = 0$.

Umgekehrt formuliert, und so benutzt man es: *Ist $a_k$ keine Nullfolge, so divergiert die Reihe.*]

#fehler[Die Umkehrung ist *falsch*: $a_k -> 0$ heisst noch nicht, dass die Reihe konvergiert. Das klassische Gegenbeispiel ist die *harmonische Reihe*
$ sum_(k=1)^oo 1/k = 1 + 1/2 + 1/3 + 1/4 + dots = oo. $
Die Glieder gehen gegen $0$, aber zu langsam.]

#warum[Die harmonische Reihe divergiert][
  Man fasst Gruppen zusammen, die sich jeweils nach unten durch $1\/2$ abschätzen lassen:
  $ 1 + 1/2 + underbrace((1/3 + 1/4), >= 2 dot 1/4 = 1/2) + underbrace((1/5 + dots + 1/8), >= 4 dot 1/8 = 1/2) + underbrace((1/9 + dots + 1/16), >= 8 dot 1/16 = 1/2) + dots $
  Man bekommt unendlich viele Gruppen, die jede mindestens $1\/2$ beitragen. Die Summe wächst also über jede Grenze, wenn auch sehr langsam: Für $s_n > 10$ braucht man über 12 000 Glieder.
]

#fg("a05_harmonisch", [Partialsummen der harmonischen Reihe (rot) und von $sum 1\/k^2$ (grün). Die Glieder beider Reihen gehen gegen $0$, aber nur die zweite Reihe hat einen endlichen Wert.], w: 64%)

#alltag[*Der Bücherstapel.* Wie weit kann ein Stapel gleicher Bücher (Länge 1) über eine Tischkante hinausragen, ohne zu kippen? Mit $n$ Büchern im besten Fall $1/2 (1 + 1/2 + 1/3 + dots + 1/n)$, also die halbe harmonische Reihe. Schon mit 4 Büchern ist das mehr als eine Buchlänge: Das oberste Buch schwebt ganz über dem Abgrund. Und weil die harmonische Reihe divergiert, ginge mit genug Büchern jeder Überhang, nur braucht man für 3 Buchlängen schon 227 Bücher.]

=== Geometrische Reihe

#satz[Geometrische Reihe][
  Endlich (für $x != 1$) und unendlich:
  $ sum_(k=0)^n x^k = (1 - x^(n+1))/(1 - x), wide sum_(k=0)^oo x^k = 1 + x + x^2 + x^3 + dots = 1/(1 - x) quad "für" |x| < 1. $
  Für $|x| >= 1$ divergiert sie (die Glieder gehen nicht gegen $0$). Mit einem Vorfaktor: $sum_(k=0)^oo a_0 q^k = a_0\/(1 - q)$ für $|q| < 1$, also «erstes Glied durch $1 - q$».
]

#fg("a05_geom", [Die Partialsummen $s_n = 1 + x + dots + x^n$ (gestrichelt) nähern sich $1\/(1-x)$ nur im grünen Bereich $|x| < 1$. Ausserhalb laufen sie davon, obwohl $1\/(1-x)$ dort ganz harmlos ist (z. B. bei $x = -1.5$).], w: 60%)

Das ist die wichtigste Reihe überhaupt. Sie zeigt schon die Grundidee dieses Kapitels: Die Funktion $1\/(1 - x)$ lässt sich als «unendliches Polynom» schreiben, aber nur in einem bestimmten Bereich. Die Vergleichskriterien unten führen viele Reihen auf diese zurück.

=== Konvergenzkriterien

#satz[Vergleichskriterium][Gilt $0 <= a_k <= b_k$ für alle grossen $k$:
- $sum b_k$ konvergiert $=>$ $sum a_k$ konvergiert (*Majorante*).
- $sum a_k$ divergiert $=>$ $sum b_k$ divergiert (*Minorante*).
Wichtige Vergleichsreihen: $sum 1\/k^p$ konvergiert genau für $p > 1$; geometrische Reihen $sum q^k$ für $|q| < 1$.]

#satz[Quotientenkriterium][Existiert $L = lim_(k -> oo) |a_(k+1) \/ a_k|$, dann gilt:
$ L < 1 => "absolut konvergent", wide L > 1 => "divergent", wide L = 1 => "keine Aussage". $]

#satz[Wurzelkriterium][Existiert $L = lim_(k -> oo) root(k, |a_k|)$, dann gilt dasselbe: $L < 1$ konvergent, $L > 1$ divergent, $L = 1$ keine Aussage.]

#intu[Beide Kriterien fragen: Verhält sich die Reihe für grosse $k$ wie eine geometrische Reihe mit Quotient $L$? Wenn ja, entscheidet $L$ wie bei der geometrischen Reihe. Bei $L = 1$ (z. B. bei $1\/k$ und $1\/k^2$) wachsen oder fallen die Glieder langsamer als jede geometrische Folge, und die Kriterien sind blind.]

#satz[Leibniz-Kriterium für alternierende Reihen][Ist $(b_k)$ eine *monoton fallende Nullfolge*, so konvergiert
$ sum_(k=0)^oo (-1)^k b_k = b_0 - b_1 + b_2 - b_3 + dots $
Der Fehler beim Abbrechen nach dem $n$-ten Glied ist höchstens so gross wie das erste weggelassene Glied: $|S - s_n| <= b_(n+1)$.]

#fg("a05_leibniz", [Die alternierende harmonische Reihe $1 - 1\/2 + 1\/3 - dots$. Die Partialsummen springen abwechselnd über und unter den Grenzwert $ln 2$, und die Sprünge werden immer kleiner.], w: 62%)

#defn[Absolute Konvergenz][$sum a_k$ heisst *absolut konvergent*, wenn $sum |a_k|$ konvergiert. Absolut konvergent $=>$ konvergent. Die alternierende harmonische Reihe ist konvergent, aber nicht absolut konvergent (*bedingt konvergent*).]

#rezept[Welches Kriterium wann?][
  + *Nullfolge?* Geht $a_k$ nicht gegen $0$, ist man fertig: divergent.
  + *Bekannte Reihe?* Geometrisch, $sum 1\/k^p$, Teleskopsumme.
  + *Fakultäten oder $c^k$ im Glied?* Quotientenkriterium (Fakultäten kürzen sich schön).
  + *Alles hoch $k$*, z. B. $(dots)^k$? Wurzelkriterium.
  + *Wechselndes Vorzeichen $(-1)^k$?* Leibniz.
  + *Bruch aus Potenzen von $k$?* Vergleich mit $sum 1\/k^p$, wobei $p$ = Nennergrad minus Zählergrad.
]

#bsp[Konvergenz prüfen][
  - $display(sum k/(2k + 1))$: Glieder $-> 1\/2 != 0$. Divergent.
  - $display(sum (2^k)/k!)$: Quotient $display((2^(k+1) \/ (k+1)!)/(2^k \/ k!) = 2/(k + 1) -> 0 < 1)$. Konvergent (sogar gegen $e^2 - 1$ bzw. $e^2$ ab $k = 0$).
  - $display(sum ((k)/(2k + 1))^k)$: Wurzel $k\/(2k+1) -> 1\/2 < 1$. Konvergent.
  - $display(sum (-1)^k/sqrt(k))$: $1\/sqrt(k)$ fällt monoton gegen $0$. Konvergent nach Leibniz (aber nicht absolut, da $sum 1\/sqrt(k)$ mit $p = 1\/2$ divergiert).
  - $display(sum (k + 1)/(k^3 + 2))$: verhält sich wie $k\/k^3 = 1\/k^2$; genauer $(k+1)\/(k^3+2) <= 2k\/k^3 = 2\/k^2$. Konvergent.
]

=== Die Kriterien richtig anwenden

Die Sätze sind kurz, die Schwierigkeit liegt im Rechnen. Zwei Techniken braucht man immer wieder.

*1. Beim Quotientenkriterium Fakultäten und Potenzen abbauen:*
$ (k + 1)! = (k + 1) dot k!, wide 2^(k+1) = 2 dot 2^k, wide (1 + 1/k)^k -> e. $

#bsp[Quotientenkriterium mit Fakultäten][
  Konvergiert $display(sum_(k=1)^oo k!/k^k)$?

  $ a_(k+1)/a_k &= ((k + 1)!)/(k + 1)^(k+1) dot k^k/k! && quad | "Kehrbruch malnehmen" \
    &= ((k + 1) dot k!)/((k + 1)^k (k + 1)) dot k^k/k! && quad | "abbauen" \
    &= k^k/(k + 1)^k && quad | "kürzen" \
    &= 1/(1 + 1\/k)^k -> 1/e $
  $1\/e approx 0.37 < 1$, also konvergent.
]

*2. Beim Vergleichskriterium eine passende Reihe bauen.* Zuerst *raten*: Nur die höchsten Potenzen ansehen. Dann die Vermutung mit einer Ungleichung *beweisen*:

#table(columns: (1fr, 1fr, 1fr), stroke: none, inset: (x: 5pt, y: 6pt), align: (left, left, left),
  table.hline(stroke: 0.7pt),
  [*Vermutung*], [*zu zeigen*], [*Bruch ... machen*],
  table.hline(stroke: 0.4pt),
  [konvergent], [$a_k <= b_k$], [*grösser:* Zähler vergrössern, Nenner verkleinern],
  [divergent], [$a_k >= b_k$], [*kleiner:* Zähler verkleinern, Nenner vergrössern],
  table.hline(stroke: 0.7pt),
)

#bsp[Konvergenz mit Majorante][
  Konvergiert $display(sum_(k=1)^oo (3k + 2)/(k^3 - k + 5))$?

  *Vermutung:* $k\/k^3 = 1\/k^2$, also konvergent.

  *Zähler vergrössern:* $3k + 2 <= 3k + 2k = 5k$.

  *Nenner verkleinern:* $k^3 - k + 5 >= k^3\/2$, denn $k^3\/2 - k + 5 > 0$ für alle $k >= 1$.

  Zusammen $a_k <= (5k)/(k^3\/2) = 10/k^2$. Weil $sum 10\/k^2$ konvergiert, konvergiert auch unsere Reihe.
]

#bsp[Divergenz mit Minorante][
  Konvergiert $display(sum_(k=2)^oo (k - 1)/(k^2 + 3))$?

  *Vermutung:* $k\/k^2 = 1\/k$, also divergent.

  *Zähler verkleinern:* $k - 1 >= k\/2$ für $k >= 2$.

  *Nenner vergrössern:* $k^2 + 3 <= 4 k^2$.

  Zusammen $a_k >= (k\/2)/(4 k^2) = 1/(8k)$. Weil $sum 1\/(8k)$ divergiert, divergiert auch unsere Reihe.
]

== Potenzreihen

#defn[Potenzreihe][
  $ sum_(k=0)^oo a_k (x - x_0)^k = a_0 + a_1 (x - x_0) + a_2 (x - x_0)^2 + a_3 (x - x_0)^3 + dots $
  $x_0$ heisst *Entwicklungspunkt*, die $a_k$ sind die *Koeffizienten*. Für jedes feste $x$ ist das eine gewöhnliche Reihe von Zahlen, die konvergieren kann oder nicht.
]

#idee[Polynome sind die einfachsten Funktionen: Man kann sie mit den Grundrechenarten auswerten, ableiten und integrieren. Die Idee der Potenzreihe ist, kompliziertere Funktionen durch Polynome immer höheren Grades anzunähern. Im Grenzfall «Grad unendlich» wird die Näherung exakt, zumindest in der Nähe von $x_0$.]

#bsp[Die Kosinusreihe][
  $ cos x = sum_(k=0)^oo (-1)^k x^(2k)/(2k)! = 1 - x^2/2! + x^4/4! - x^6/6! + dots $
  Bricht man nach dem Glied mit $x^n$ ab, erhält man das Polynom $P_n$. Schon $P_2 = 1 - x^2\/2$ stimmt in der Nähe von $0$ gut mit $cos x$ überein. Je höher der Grad, desto grösser der Bereich, in dem man keinen Unterschied sieht:
  #align(center, image("figs/a05_cos.svg", width: 82%))
  $P_(10) = 1 - x^2/2! + x^4/4! - x^6/6! + x^8/8! - x^(10)/10!$ ist bis etwa $|x| = 4$ kaum vom Kosinus zu unterscheiden.
]

=== Konvergenzradius

#satz[Konvergenzradius][Zu jeder Potenzreihe gibt es ein $rho in [0, oo]$, den *Konvergenzradius*, mit:
- für $|x - x_0| < rho$ konvergiert die Reihe (absolut),
- für $|x - x_0| > rho$ divergiert sie,
- für $|x - x_0| = rho$ (die beiden Randpunkte) ist keine allgemeine Aussage möglich.]

#fg("a05_intervall", [Das Konvergenzintervall ist symmetrisch um $x_0$. An den Randpunkten muss man einzeln prüfen.], w: 70%)

#formel[Berechnung des Konvergenzradius][
  $ rho = lim_(k -> oo) |a_k / a_(k+1)| wide "oder" wide rho = 1/(lim_(k -> oo) root(k, |a_k|)) $
  (falls die Grenzwerte existieren; $1\/0 = oo$, $1\/oo = 0$). Achtung: Beim Quotienten steht $a_k$ *oben*, umgekehrt als beim Quotientenkriterium.
]

#warum[Konvergenzradius aus dem Quotientenkriterium][Wende das Quotientenkriterium auf die Glieder $a_k (x - x_0)^k$ an: $display(|(a_(k+1)(x - x_0)^(k+1))/(a_k (x - x_0)^k)| -> |x - x_0| dot lim |a_(k+1)/a_k|)$. Konvergenz für Werte $< 1$, also $|x - x_0| < lim |a_k \/ a_(k+1)|$.]

#intu[Man kann sich vorstellen, dass eine Potenzreihe um $x_0$ «nach aussen schaut», bis sie auf ein Hindernis stösst: eine Stelle, an der die Funktion unendlich wird oder nicht definiert ist. Weiter als bis zu diesem Hindernis kann sie nicht sehen, und zwar in alle Richtungen gleich weit. Deshalb ist der Konvergenzbereich symmetrisch um $x_0$, auch wenn die Funktion auf der einen Seite völlig harmlos wäre.]

#bsp[Konvergenzradius][
  $display(sum_(k=0)^oo 3^k/(k + 1) x^k)$, also $a_k = 3^k\/(k+1)$, $x_0 = 0$.
  $ |a_k/a_(k+1)| = 3^k/(k + 1) dot (k + 2)/3^(k+1) = (k + 2)/(3(k + 1)) -> 1/3. $
  Also $rho = 1\/3$: konvergent für $|x| < 1\/3$, divergent für $|x| > 1\/3$.

  *Randpunkte* (die Vorlage lässt sie weg, in Prüfungen werden sie oft gefragt):
  - $x = 1\/3$: $display(sum 3^k/(k+1) dot 1/3^k = sum 1/(k + 1))$, die harmonische Reihe. Divergent.
  - $x = -1\/3$: $display(sum (-1)^k/(k + 1))$, alternierend mit fallender Nullfolge. Konvergent nach Leibniz.
  Konvergenzbereich: $[-1\/3, 1\/3)$.
]

#bsp[Zentrum $x_0 = 1$, beide Randpunkte divergent][
  $display(sum_(n=0)^oo ((x - 1)/2)^n = sum_(n=0)^oo 1/2^n (x - 1)^n)$, also $x_0 = 1$ und $a_n = 2^(-n)$.
  $ rho = lim_(n -> oo) |a_n/a_(n+1)| = lim_(n -> oo) 2^(n+1)/2^n = 2, wide |x - 1| < 2 <=> -1 < x < 3. $
  Schneller sieht man es so: Es ist eine geometrische Reihe mit $q = (x - 1)\/2$, sie konvergiert genau für $|q| < 1$. Im Innern ist ihr Wert $1\/(1 - q) = 2\/(3 - x)$; der Pol bei $x = 3$ liegt im Abstand $2$ vom Zentrum.

  *Randpunkte.* $x = -1$ gibt $q = -1$, also $1 - 1 + 1 - dots$: Die Partialsummen springen zwischen $1$ und $0$, die Glieder sind keine Nullfolge, divergent. $x = 3$ gibt $q = 1$, also $1 + 1 + 1 + dots$: Die Partialsummen wachsen über jede Grenze, divergent. Konvergenzbereich $(-1, 3)$.
  #fgs(("a05_rand_m1", "a05_rand_p3"), [Partialsummen an den beiden Randpunkten: links beschränkt, aber ohne Grenzwert; rechts unbeschränkt. Zwei verschiedene Arten zu divergieren.])
]

#fehler[Bei Reihen, in denen nur jede zweite Potenz vorkommt (z. B. $sum x^(2k) \/ 4^k$), ist $a_(k+1)$ in der Formel nicht der nächste vorhandene Koeffizient. Am sichersten wendet man dann das Quotientenkriterium direkt auf die ganzen Glieder an: $|x^(2k+2)\/4^(k+1) dot 4^k\/x^(2k)| = |x|^2\/4 < 1 <=> |x| < 2$.]

#rezept[Konvergenzbereich vollständig bestimmen][
  + Die Reihe in die Form $sum a_k (x - x_0)^k$ bringen und $x_0$ ablesen.
  + Konvergenzradius $rho$ berechnen.
  + Offenes Intervall $(x_0 - rho, x_0 + rho)$ notieren.
  + *Beide Randpunkte einzeln* in die ursprüngliche Reihe einsetzen. Es entsteht eine Zahlenreihe, die man mit den Kriterien oben prüft.
  + Konvergente Randpunkte mit eckiger Klammer dazunehmen.
]

#bsp[Mit einem Faktor vor dem $x$][
  Gesucht ist der Konvergenzbereich von $display(sum_(k=1)^oo (2x - 3)^k/(k dot 5^k))$.

  *Schritt 1.* Vor dem $x$ darf keine Zahl stehen, also $2$ ausklammern: $2x - 3 = 2 (x - 3\/2)$. Damit
  $ sum_(k=1)^oo 2^k/(k dot 5^k) (x - 3/2)^k, wide x_0 = 3/2, wide a_k = 2^k/(k dot 5^k). $
  *Schritt 2.*
  $ |a_k/a_(k+1)| = 2^k/(k 5^k) dot ((k + 1) 5^(k+1))/2^(k+1) = 5/2 dot (k + 1)/k -> 5/2. $
  *Schritt 3.* $3/2 - 5/2 = -1$ und $3/2 + 5/2 = 4$, also sicher konvergent in $(-1, 4)$.

  *Schritt 4.*
  - $x = 4$: $2x - 3 = 5$, die Reihe wird $sum 5^k\/(k 5^k) = sum 1\/k$. Divergent.
  - $x = -1$: $2x - 3 = -5$, die Reihe wird $sum (-1)^k\/k$. Konvergent nach Leibniz.
  *Ergebnis:* Konvergenzbereich $[-1, 4)$.
]

#satz[Rechnen mit Potenzreihen][Innerhalb des Konvergenzradius darf man Potenzreihen gliedweise ableiten und integrieren. Der Konvergenzradius bleibt dabei gleich:
$ dif/(dif x) sum a_k x^k = sum k a_k x^(k-1), wide integral_0^x sum a_k t^k dif t = sum a_k/(k+1) x^(k+1). $]

#satz[Summe und Produkt von Potenzreihen][Im gemeinsamen Konvergenzbereich gilt
$ sum a_k x^k + sum b_k x^k = sum (a_k + b_k) x^k quad "(gliedweise)," $
$ (sum_(k=0)^oo a_k x^k)(sum_(k=0)^oo b_k x^k) = sum_(n=0)^oo c_n x^n quad "mit" quad c_n = sum_(k=0)^n a_k b_(n-k) = a_0 b_n + a_1 b_(n-1) + dots + a_n b_0 $
(*Cauchy-Produkt*).]

#intu[Das Produkt ist nichts anderes als Ausmultiplizieren zweier (unendlich langer) Polynome: Zu $x^n$ trägt _jedes_ Paar von Gliedern bei, deren Exponenten sich zu $n$ addieren. Glied $k$ mit Glied $k$ zu multiplizieren, wie bei der Summe, ist falsch:
$ e^x sin x = (sum_(n=0)^oo x^n/n!)(sum_(n=0)^oo (-1)^n x^(2n+1)/(2n+1)!) != sum_(n=0)^oo x^n/n! dot (-1)^n x^(2n+1)/(2n+1)!. $
Richtig: $(1 + x + x^2/2 + x^3/6 + dots)(x - x^3/6 + dots) = x + x^2 + (1/2 - 1/6) x^3 + dots = x + x^2 + x^3/3 + dots$]

#bsp[Neue Reihen aus der geometrischen Reihe][
  - Ableiten von $sum x^k = 1\/(1 - x)$ gibt $display(sum_(k=1)^oo k x^(k-1) = 1/(1-x)^2)$.
  - $x -> -x$: $display(1/(1 + x) = sum (-1)^k x^k)$. Integrieren: $display(ln(1 + x) = sum_(k=1)^oo (-1)^(k+1) x^k/k)$.
  - $x -> -x^2$: $display(1/(1 + x^2) = sum (-1)^k x^(2k))$. Integrieren: $display(arctan x = sum_(k=0)^oo (-1)^k x^(2k+1)/(2k+1))$.
  Alle mit $rho = 1$. Mit $x = 1$ (Randpunkt, Leibniz) folgt daraus sogar $1 - 1\/3 + 1\/5 - dots = pi\/4$.
]

#bsp[Einsetzen, ausklammern, Index verschieben][
  - *Einsetzen:* $q = -2 x^2$ in die geometrische Reihe:
    $ 1/(1 + 2 x^2) = sum_(n=0)^oo (-2 x^2)^n = sum_(n=0)^oo (-2)^n x^(2n) = 1 - 2 x^2 + 4 x^4 - dots $
    Gültig für $|q| = 2 x^2 < 1$, also $|x| < 1\/sqrt(2)$.
  - *Ausklammern:* Damit die $1$ vorne steht, zieht man die Konstante heraus:
    $ 1/(5 - x) = 1/5 dot 1/(1 - x\/5) = 1/5 sum_(n=0)^oo (x/5)^n = sum_(n=0)^oo x^n/5^(n+1), quad "gültig für" |x/5| < 1 "," "also" |x| < 5. $
  - *Multiplizieren und Index verschieben:* $display(x^2/(5 - x) = sum_(n=0)^oo x^(n+2)/5^(n+1))$. Will man die Potenz als $x^k$ schreiben, setzt man $k = n + 2$; dann ist $n = k - 2$, und der Start $n = 0$ wird zu $k = 2$:
    $ x^2/(5 - x) = sum_(k=2)^oo x^k/5^(k-1) = x^2/5 + x^3/25 + dots $
    Der Faktor $x^2$ ändert den Konvergenzradius nicht: wieder $|x| < 5$.
]

#merke[*Indexverschiebung kontrollieren:* Das erste Glied muss in beiden Schreibweisen gleich sein (hier $x^2\/5$ für $n = 0$ bzw. $k = 2$). Wer die untere Grenze nicht mitverschiebt, zählt Glieder doppelt oder lässt welche weg.]

#aufgaben()

#aufg[Flächen in Polarkoordinaten (Serie 11, Aufgabe 1)][
  Berechne den Flächeninhalt, den die folgenden Polarkurven im Bereich $0 <= phi <= 2 pi$ einschliessen (bzw. mit dem Ursprung überstreichen): (a) $r = sqrt(phi)$, (b) $r = 1\/(1 + phi)$, (c) $r = |sin phi|$, (d) $r = 2 a (1 + cos phi)$ mit $a > 0$.
  #align(center, image("figs/a04_polar4.svg", width: 100%))
  #text(size: 8.5pt)[(Die vier Skizzen sind nicht im gleichen Massstab.)]
][
  Überall $A = 1/2 integral_0^(2 pi) r^2 dif phi$. Bei (a) und (b) schliesst sich die Kurve nicht; gemeint ist die Fläche zwischen Kurve und Ursprung, wie oben bei der Sektorfläche.

  (a) $r^2 = phi$: $A = 1/2 integral_0^(2 pi) phi dif phi = 1/2 dot (2 pi)^2/2 = pi^2 approx 9.87$.

  (b) $r^2 = (1 + phi)^(-2)$: $A = 1/2 [-(1 + phi)^(-1)]_0^(2 pi) = 1/2 (1 - 1/(1 + 2 pi)) = pi/(1 + 2 pi) approx 0.43$.

  (c) $r^2 = sin^2 phi = (1 - cos 2 phi)\/2$: $A = 1/2 dot pi = pi\/2$. Kontrolle: Die Kurve besteht aus zwei Kreisen mit Durchmesser $1$, zusammen $2 dot pi\/4 = pi\/2$ #sym.checkmark

  (d) $r^2 = 4 a^2 (1 + 2 cos phi + cos^2 phi)$. Über eine Periode ist $integral cos phi = 0$ und $integral cos^2 phi = pi$:
  $ A = 2 a^2 (2 pi + 0 + pi) = 6 pi a^2. $
  Die Herzkurve (Kardioide) hat also sechsmal die Fläche eines Kreises mit Radius $a$.
]

#aufg(fig: "a04_kleeblatt", fw: 4.6cm)[Das Kleeblatt (Serie 11, Aufgabe 2)][
  Gegeben ist $r(phi) = a |cos(2 phi)|$ mit $a > 0$. Gesucht sind die Gesamtfläche und die Breite $b$ des rechten Blattes (Abstand zwischen höchstem und tiefstem Punkt).
][
  *Fläche.* Das rechte Blatt beginnt und endet im Ursprung, also bei $cos 2 phi = 0$: $phi = plus.minus pi\/4$. Mit der Symmetrie zur $x$-Achse und $cos^2 2 phi = (1 + cos 4 phi)\/2$:
  $ A_"Blatt" = 1/2 integral_(-pi\/4)^(pi\/4) a^2 cos^2 2 phi dif phi = a^2 integral_0^(pi\/4) (1 + cos 4 phi)/2 dif phi = a^2 [phi/2 + (sin 4 phi)/8]_0^(pi\/4) = (pi a^2)/8. $
  Vier gleiche Blätter: $A = pi a^2 \/ 2$, genau die Hälfte des umschriebenen Kreises mit Radius $a$.

  *Breite.* Höhe eines Punktes: $y(phi) = r sin phi = a cos(2 phi) sin phi$ für $0 <= phi <= pi\/4$. Mit $s = sin phi$ und $cos 2 phi = 1 - 2 s^2$ wird daraus $y = a (s - 2 s^3)$. Da $s$ mit $phi$ monoton wächst, genügt $dif y \/ dif s = a (1 - 6 s^2) = 0$, also $s = 1\/sqrt(6)$ ($phi approx 24.1°$):
  $ y_max = a (1/sqrt(6) - 2/(6 sqrt(6))) = (2 a)/(3 sqrt(6)) = (sqrt(6))/9 a, wide b = 2 y_max = (2 sqrt(6))/9 a approx 0.544 a. $
]

#aufg(fig: "a04_serie11_3", fw: 4.0cm)[Bogenlänge bis zur ersten vertikalen Tangente (Serie 11, Aufgabe 3)][
  Die Kurve $K$ ist gegeben durch
  $ t |-> (x(t), y(t)) = (integral_1^t (cos u)/u dif u, thin integral_1^t (sin u)/u dif u), quad t in [1, 4 pi). $
  Wie lang ist $K$ vom Koordinatenursprung bis zum ersten Punkt mit vertikaler Tangente?
][
  *Start.* Bei $t = 1$ sind beide Integrale null: Die Kurve beginnt im Ursprung.

  *Ableitungen.* Die Integrale lassen sich nicht elementar auswerten, das ist aber auch nicht nötig. Nach dem Hauptsatz ist
  $ dot(x)(t) = (cos t)/t, quad dot(y)(t) = (sin t)/t, quad sqrt(dot(x)^2 + dot(y)^2) = sqrt((cos^2 t + sin^2 t)/t^2) = 1/t. $

  *Ende.* Vertikale Tangente heisst $dot(x) = 0$ und $dot(y) != 0$. Das erste $t > 1$ mit $cos t = 0$ ist $t = pi\/2$, und dort ist $dot(y) = 2\/pi != 0$.

  *Länge.*
  $ L = integral_1^(pi\/2) 1/t dif t = ln(pi/2) approx 0.452. $
  Geometrisch: Der Tangentenvektor $(cos t, sin t)\/t$ zeigt unter dem Winkel $t$; die Tangente dreht also gleichmässig mit dem Parameter, während die Schnelligkeit wie $1\/t$ abnimmt. Deshalb wickelt sich die Kurve zu einer immer engeren Spirale auf.
]

#aufg(fig: "a04_vierflaechen", fw: 4.2cm)[Vier gleiche Teilflächen (Serie 11, Aufgabe 4)][
  Welche Fläche schliesst die Kurve $sqrt(|x|) + sqrt(|y|) = 1$ ein?
][
  Die Kurve ist symmetrisch zu beiden Achsen; es genügt der erste Quadrant, dort fallen die Beträge weg: $sqrt(y) = 1 - sqrt(x)$, also $y = (1 - sqrt(x))^2$ für $0 <= x <= 1$.
  $ A/4 = integral_0^1 (1 - 2 sqrt(x) + x) dif x = 1 - 4/3 + 1/2 = 1/6, wide A = 2/3. $
  Kontrolle: Die Kurve liegt im Quadrat $|x| + |y| <= 1$ mit der Fläche $2$, denn $|x| + |y| <= (sqrt(|x|) + sqrt(|y|))^2 = 1$. Und $2\/3 < 2$ #sym.checkmark (Jedes der vier Stücke ist übrigens ein Parabelbogen.)
]

#aufg[Konvergenz von Reihen][
  Konvergent oder divergent? (a) $display(sum_(k=1)^oo k^2/2^k)$, (b) $display(sum_(k=1)^oo (k!)/k^k)$, (c) $display(sum_(k=2)^oo (-1)^k/(ln k))$, (d) $display(sum_(k=1)^oo 1/sqrt(k^2 + 1))$.
][
  (a) Quotient: $display(((k+1)^2\/2^(k+1))/(k^2\/2^k) = 1/2 ((k+1)/k)^2 -> 1/2 < 1)$. Konvergent.

  (b) Quotient: $display(((k+1)! \/ (k+1)^(k+1))/(k! \/ k^k) = (k+1) k^k/(k+1)^(k+1) = (k/(k+1))^k = 1/(1 + 1\/k)^k -> 1/e < 1)$. Konvergent.

  (c) $1\/ln k$ ist eine monoton fallende Nullfolge. Konvergent nach Leibniz.

  (d) $1\/sqrt(k^2 + 1) >= 1\/sqrt(2k^2) = 1/(sqrt(2) k)$ für $k >= 1$. Minorante ist (ein Vielfaches der) harmonische(n) Reihe: divergent.
]

#aufg[Konvergenzbereich][
  Bestimme den Konvergenzbereich (mit Randpunkten) von $display(sum_(k=1)^oo (x - 2)^k/(k dot 5^k))$.
][
  $a_k = 1\/(k 5^k)$: $|a_k \/ a_(k+1)| = ((k+1) 5^(k+1))/(k 5^k) -> 5$. Also $rho = 5$, Konvergenz für $|x - 2| < 5 <=> -3 < x < 7$.
  - $x = 7$: $sum 5^k\/(k 5^k) = sum 1\/k$. Divergent.
  - $x = -3$: $sum (-5)^k\/(k 5^k) = sum (-1)^k\/k$. Konvergent (Leibniz).
  Konvergenzbereich $[-3, 7)$.
]

#aufg[Konvergenzradius (Serie 11, Aufgabe 5)][
  Bestimme den Konvergenzradius von (a) $display(sum_(n=1)^oo (x/n)^n)$, (b) $display(sum_(n=0)^oo n^2/(2 n^3 - 1) x^n)$ und (c) $display(sum_(n=0)^oo x^(2n)/2^n)$.
][
  (a) Wurzelkriterium direkt auf die Glieder: $root(n, |(x\/n)^n|) = |x|\/n -> 0 < 1$, für _jedes_ $x$. Die Reihe konvergiert überall: $rho = oo$. (Die Nenner $n^n$ wachsen schneller als jede Potenz $|x|^n$.)

  (b) Quotientenformel mit $a_n = n^2\/(2 n^3 - 1)$:
  $ |a_n/a_(n+1)| = n^2/(2 n^3 - 1) dot (2 (n + 1)^3 - 1)/(n + 1)^2 -> 1, $
  denn in Zähler und Nenner dominiert jeweils $2 n^5$. Also $rho = 1$. Die Randpunkte (nicht gefragt, aber typische Zusatzfrage): Bei $x = 1$ verhalten sich die Glieder wie $1\/(2n)$, Vergleich mit der harmonischen Reihe, divergent. Bei $x = -1$ alterniert die Reihe, $n^2\/(2n^3 - 1)$ fällt ab $n = 1$ monoton gegen $0$, konvergent nach Leibniz. Konvergenzbereich $[-1, 1)$.

  (c) Als eine einzige Potenz geschrieben: $x^(2n)\/2^n = (x^2\/2)^n$. Das ist eine geometrische Reihe mit $q = x^2\/2$, konvergent genau für $x^2\/2 < 1$, also $|x| < sqrt(2)$: $rho = sqrt(2)$. An den Rändern $x = plus.minus sqrt(2)$ ist $q = 1$, divergent. Im Innern ist der Wert $2\/(2 - x^2)$.

  Vorsicht bei (c) mit der Formel $rho = lim |a_k\/a_(k+1)|$: Als Potenzreihe in $x$ hat die Reihe nur gerade Potenzen, jeder zweite Koeffizient ist $0$, und der Quotient existiert nicht. Deshalb arbeitet man mit $q$ oder mit den ganzen Gliedern (siehe «Typische Fehler» beim Konvergenzradius).
]

#kurz[
  - Flächen: Parameterform $integral y dot(x) dif t$; Sektor $1/2 integral (x dot(y) - y dot(x)) dif t = 1/2 integral r^2 dif phi$.
  - Bogenlänge $integral sqrt(dot(x)^2 + dot(y)^2) dif t = integral sqrt(1 + f'^2) dif x = integral sqrt(r^2 + r'^2) dif phi$.
  - Nullfolge ist notwendig, nicht hinreichend: $sum 1\/k$ divergiert, $sum 1\/k^p$ konvergiert für $p > 1$.
  - Kriterien: Vergleich, Quotient, Wurzel, Leibniz. Bei $L = 1$ keine Aussage.
  - Potenzreihe: Konvergenzradius $rho = lim |a_k \/ a_(k+1)|$; Randpunkte einzeln prüfen.
]
