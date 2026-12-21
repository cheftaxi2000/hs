#import "lib.typ": *

= Volumen, Oberflächen, Schwerpunkte und Trägheitsmomente

#woche(13, [III.8–12 · Skript III.45–63])[Das Integral als Summe kleiner Beiträge, jetzt im Raum: Scheiben und Schalen für Volumen, Bänder für Oberflächen, gewichtete Mittelwerte für Schwerpunkte und quadratisch gewichtete für Trägheitsmomente.]

== Volumen und Oberflächen

=== Vorbereitung: Fläche zur $x$-Achse und zur $y$-Achse

#grid(columns: (1fr, 5.6cm), column-gutter: 12pt, align: horizon,
  [
    Fast alle Formeln dieser Woche entstehen aus zwei Flächen. $A$ liegt zwischen Kurve und $x$-Achse, $B$ zwischen Kurve und $y$-Achse. Ist die Kurve als $y = f(x)$ oder als Parameterkurve $(x(t), y(t))$ gegeben, rechnet man so:
    #formel[Flächen zu den Achsen][
      $ A = integral_(x_1)^(x_2) f(x) dif x = integral_(t_1)^(t_2) y(t) dot(x)(t) dif t $
      $ B = integral_(y_1)^(y_2) f^(-1)(y) dif y = integral_(x_1)^(x_2) x f'(x) dif x = integral_(t_1)^(t_2) x(t) dot(y)(t) dif t $
    ]
  ],
  image("figs/w13_achsen.svg", width: 100%))

#warum[][Man ersetzt jeweils das Differential. Bei $A$ läuft man in $x$-Richtung: $dif x = dot(x)(t) dif t$. Bei $B$ läuft man in $y$-Richtung: Aus $y = f(x)$ folgt $dif y = f'(x) dif x$, und aus $y = y(t)$ folgt $dif y = dot(y)(t) dif t$. Die Höhe des Streifens ist bei $A$ der $y$-Wert, bei $B$ der $x$-Wert.]

#merke[Kontrolle: Für eine wachsende Kurve gilt $A + B = x_2 y_2 - x_1 y_1$. Die beiden Flächen ergänzen sich zum grossen Rechteck minus dem kleinen Rechteck.]


=== Volumen

#formel[Rotationskörper um die $x$-Achse (Scheibenmethode)][
  $ V = pi integral_(x_1)^(x_2) f(x)^2 dif x = pi integral_(t_1)^(t_2) y(t)^2 dot(x)(t) dif t $
]

#fg("a04_rotx", [Der Körper wird in dünne Scheiben zerschnitten. Eine Scheibe an der Stelle $x$ ist ein Zylinder mit Radius $f(x)$ und Dicke $dif x$, ihr Volumen also $pi f(x)^2 dif x$.], w: 62%)

#formel[Rotationskörper um die $y$-Achse][
  $ V = pi integral_(y_1)^(y_2) x^2 dif y = pi integral_(t_1)^(t_2) x(t)^2 dot(y)(t) dif t = pi integral_(x_1)^(x_2) x^2 f'(x) dif x quad "(Scheiben)" $
  $ V = 2 pi integral_a^b x f(x) dif x quad "(Zylinderschalen: Fläche unter " f " zwischen " a " und " b " um die " y "-Achse)" $
]

#intu[Bei der *Schalenmethode* zerlegt man in dünne Zylinderröhren statt in Scheiben. Eine Röhre im Abstand $x$ hat den Umfang $2 pi x$, die Höhe $f(x)$ und die Dicke $dif x$; aufgeschnitten und flach gelegt ist sie ein Quader mit Volumen $2 pi x f(x) dif x$.]

#alltag[Johannes Kepler kam 1613 auf die Volumenrechnung mit dünnen Scheiben, weil ihn bei seiner Hochzeit ärgerte, wie grob die Weinhändler den Inhalt von Fässern schätzten. Heute rechnen so Ingenieure das Volumen von Tanks, Flaschen und Drehteilen. Ein Füllstandsanzeiger in einem liegenden zylindrischen Tank zeigt nicht linear an, weil das Volumen bis zur Höhe $h$ ein solches Integral ist.]

#bsp[Rotationsvolumen][
  #grid(columns: (1fr, 4.4cm), column-gutter: 12pt, align: horizon,
  [
    Die Fläche wird begrenzt von der Strecke von $(0, -1)$ nach $(0, 1)$ und zwei nach rechts geöffneten Parabelbögen, die in $(0, plus.minus 1)$ die $y$-Achse berühren und sich in $(1, 0)$ treffen. Sie rotiert um die $x$-Achse.

    *Kurve bestimmen.* Der obere Bogen ist eine Parabel $x = (y - 1)^2$: Scheitel in $(0, 1)$ (dort berührt sie die $y$-Achse), und $y = 0$ gibt $x = 1$. #sym.checkmark
  ],
  image("figs/a04_rotbsp.svg", width: 100%))
  Nach $y$ auflösen: $y - 1 = plus.minus sqrt(x)$. Der obere Bogen läuft von $y = 1$ nach $y = 0$, also gilt das Minus: $f(x) = 1 - sqrt(x)$, $x in [0, 1]$. Der untere Bogen ist das Spiegelbild und liefert beim Rotieren nichts Neues.
  $ V = pi integral_0^1 (1 - sqrt(x))^2 dif x = pi integral_0^1 (1 - 2 sqrt(x) + x) dif x = pi [x - 4/3 x^(3\/2) + x^2/2]_0^1 = pi (1 - 4/3 + 1/2) = pi/6. $
]

#formel[Volumen aus der Querschnittsfläche (Prinzip von Cavalieri)][Hat der Körper an der Stelle $z$ den Querschnitt mit Fläche $F(z)$:
$ V = integral_(z_1)^(z_2) F(z) dif z. $]

#bsp[Kegel][
  #grid(columns: (1fr, 4.6cm), column-gutter: 12pt, align: horizon,
  [
    Kegel der Höhe $4$ mit Grundkreisradius $1$. Jeder waagrechte Schnitt ist ein Kreis, dessen Radius linear von $1$ (unten, $z = 0$) auf $0$ (oben, $z = 4$) abnimmt:
    $ r(z) = 1 - z/4 = (4 - z)/4, wide F(z) = pi ((4 - z)/4)^2. $
    $ V = pi/16 integral_0^4 (4 - z)^2 dif z = pi/16 [-(4 - z)^3/3]_0^4 = pi/16 dot 64/3 = (4 pi)/3. $
    Kontrolle mit der Kegelformel $V = 1/3 pi r^2 h = 1/3 pi dot 1 dot 4$. #sym.checkmark
  ],
  image("figs/a04_kegel.svg", width: 100%))
]

#bsp[Pyramide (Cavalieri)][
  Quadratische Pyramide, Grundfläche $4 times 4$ cm, Höhe $3$ cm. Ein Schnitt auf der Höhe $z$ ist ein Quadrat. Seine Seite nimmt linear von $4$ auf $0$ ab:
  $ a(z) = 4 (1 - z/3), wide A(z) = a(z)^2 = 16 (1 - z/3)^2. $
  $ V = integral_0^3 16 (1 - z/3)^2 dif z = 16 [-(1 - z/3)^3]_0^3 = 16 (0 - (-1)) = 16 "cm"^3. $
  Kontrolle mit $V = 1/3 dot "Grundfläche" dot "Höhe" = 1/3 dot 16 dot 3 = 16$. #sym.checkmark
]

==== Vier Formeln, zwei Ideen

Es gibt nur zwei Arten, einen Rotationskörper zu zerlegen. *Scheiben* stehen senkrecht zur Drehachse: Volumen $pi r^2 dot "Dicke"$. *Schalen* (dünne Röhren) liegen parallel zur Drehachse: Volumen $"Umfang" dot "Höhe" dot "Dicke" = 2 pi r h dif r$. Je nach Achse und Streifenrichtung ergibt das vier Formeln.

#table(columns: (auto, 1fr, 1fr), stroke: (x, y) => if y == 0 { (bottom: 0.5pt) }, inset: (x: 5pt, y: 5pt), align: (left, left, left),
  [*Zerlegung*], [*mit $y = f(x)$*], [*mit Parameter $t$*],
  [Scheiben, $x$-Achse], [$V_x = pi integral f(x)^2 dif x$], [$V_x = pi integral y^2 dot(x) dif t$],
  [Scheiben, $y$-Achse], [$V_y = pi integral x^2 f'(x) dif x$], [$V_y = pi integral x^2 dot(y) dif t$],
  [Schalen, $y$-Achse], [$V_y = 2 pi integral x f(x) dif x$], [$V_y = 2 pi integral x y dot(x) dif t$],
  [Schalen, $x$-Achse], [$V_x = 2 pi integral y x f'(x) dif x$], [$V_x = 2 pi integral y x dot(y) dif t$],
)

#grid(columns: (1fr, 6.0cm), column-gutter: 12pt, align: horizon,
  [Die Scheiben um die $y$-Achse füllen das Gebiet zwischen Kurve und $y$-Achse ($dif y = f'(x) dif x$). Die Schalen um die $y$-Achse füllen das Gebiet zwischen Kurve und $x$-Achse. Welche Formel man nimmt, entscheidet die Skizze: *Welches Gebiet dreht sich, und um welche Achse?* Im Bild: Eine Schale im Abstand $x$ hat den Umfang $2 pi x$, die Höhe $f(x)$ und die Dicke $dif x$.],
  image("figs/w13_schalen.svg", width: 100%))

#fehler[
  - Scheiben und Schalen verwechseln: Bei Scheiben steht der Radius im Quadrat, bei Schalen steht $2 pi r$ (nur einfach) mal die Höhe.
  - Bei Parameterkurven das richtige Differential nehmen: $dot(x) dif t$ für Streifen in $x$-Richtung, $dot(y) dif t$ für Streifen in $y$-Richtung.
  - Läuft der Parameter rückwärts (z.B. $x$ nimmt mit $t$ ab), werden die Integrale negativ. Grenzen tauschen oder Betrag nehmen.
]

=== Oberflächen

#formel[Mantelfläche eines Rotationskörpers][
  um die $x$-Achse: $ A = 2 pi integral_(t_1)^(t_2) y(t) sqrt(dot(x)^2 + dot(y)^2) dif t = 2 pi integral_(x_1)^(x_2) f(x) sqrt(1 + f'(x)^2) dif x $
  um die $y$-Achse: $ A = 2 pi integral_(t_1)^(t_2) x(t) sqrt(dot(x)^2 + dot(y)^2) dif t $
]

#intu[Ein Bogenstück $dif s$ im Abstand $y$ von der Achse beschreibt beim Rotieren ein schmales Band mit Umfang $2 pi y$ und Breite $dif s$. Fläche: $2 pi y dif s$. Achtung: Man nimmt $dif s$ (die schräge Länge), nicht $dif x$. Mit $dif x$ würde man bei steilen Kurven viel zu wenig Fläche zählen.]

#alltag[Die Mantelfläche braucht man, um zu wissen, wie viel Blech für einen Trichter, Stoff für einen Lampenschirm oder Lack für eine Kuppel nötig ist. Wichtig ist hier, dass man $dif s$ und nicht $dif x$ nimmt; ein Lackierer, der mit $dif x$ rechnet, kauft bei steilen Formen viel zu wenig Farbe.]

#bsp[Oberfläche][
  #grid(columns: (1fr, 5.2cm), column-gutter: 12pt, align: horizon,
  [
    Die Kurve $gamma(t) = (2t, 2(cosh t - 1))$, $t in [0, 1]$, rotiert um die $x$-Achse.

    $dot(x) = 2$, $dot(y) = 2 sinh t$. Unter der Wurzel:
    $ sqrt(4 + 4 sinh^2 t) = 2 sqrt(1 + sinh^2 t) = 2 cosh t. $
    (Das vollständige Quadrat, siehe oben.)
  ],
  image("figs/a04_flbsp.svg", width: 100%))
  $ A = 2 pi integral_0^1 2(cosh t - 1) dot 2 cosh t dif t = 8 pi integral_0^1 (cosh^2 t - cosh t) dif t. $
  Mit $cosh^2 t = (cosh 2t + 1)\/2$ ist $integral cosh^2 t dif t = (sinh 2t)\/4 + t\/2$. Also
  $ A = 8 pi [(sinh 2t)/4 + t/2 - sinh t]_0^1 = 8 pi ((sinh 2)/4 + 1/2 - sinh 1) approx 5.82. $
]

#fehler[Nicht $O = integral 2 pi |y| dot(x) dif t$. Das ist das Volumen-Muster mit $dif x$. Für die Mantelfläche braucht man die *Bogenlänge* $dif s = sqrt(dot(x)^2 + dot(y)^2) dif t$, denn das Band ist schräg. Und der Radius ist immer der Abstand *zur Drehachse*: um die $x$-Achse $|y|$, um die $y$-Achse $|x|$.]

#bsp[Prüfung Sommer 2021: Oberfläche einer Kugelkappe][
  #grid(columns: (1fr, 4.6cm), column-gutter: 12pt, align: horizon,
  [
    Ein Kreis mit Radius $r$ hat den Mittelpunkt $(0, -y_0)$, $0 <= y_0 < r$. Der Bogen von $A$ (auf der $x$-Achse) nach $B$ (auf der $y$-Achse) dreht sich um die $y$-Achse. Wie gross ist die gekrümmte Oberfläche der Kappe?

    *Parametrisierung:* $x(t) = r cos t$, $y(t) = -y_0 + r sin t$.

    *Grenzen am Kreis ablesen:* $A$ liegt auf der $x$-Achse:
    $ y(t_1) = 0 quad => quad sin t_1 = y_0/r quad => quad t_1 = arcsin(y_0/r). $
    $B$ liegt oben auf der $y$-Achse: $t_2 = pi\/2$.
  ],
  image("figs/w13_kappe.svg", width: 100%))
  *Geschwindigkeit:*
  $ dot(x) = -r sin t, quad dot(y) = r cos t $
  $ sqrt(dot(x)^2 + dot(y)^2) = sqrt(r^2 sin^2 t + r^2 cos^2 t) = r $
  *Integral* (Radius zur $y$-Achse ist $x(t) = r cos t >= 0$):
  $ O_y = integral_(t_1)^(pi\/2) 2 pi (r cos t) dot r dif t $
  $ = 2 pi r^2 [sin t]_(t_1)^(pi\/2) $
  $ = 2 pi r^2 (1 - y_0/r) $
  $ = 2 pi r (r - y_0). $
  Die Kappe hat die Höhe $h = r - y_0$, also $O = 2 pi r h$. Kontrolle: Für $y_0 = 0$ ist es eine Halbkugel mit $2 pi r^2$. #sym.checkmark
]

== Schwerpunkte und Trägheitsmomente

=== Flächenschwerpunkt

#formel[Schwerpunkt einer ebenen Fläche][
  $ A = integral_(x_1)^(x_2) H(x) dif x = integral_(y_1)^(y_2) B(y) dif y, wide x_S = 1/A integral_(x_1)^(x_2) x H(x) dif x, wide y_S = 1/A integral_(y_1)^(y_2) y B(y) dif y $
  $H(x)$: Höhe der Fläche an der Stelle $x$. $B(y)$: Breite der Fläche auf der Höhe $y$.\
  Für die Fläche unter einem Graphen $f >= 0$ gilt zusätzlich $y_S = display(1/(2A) integral_(x_1)^(x_2) f(x)^2 dif x)$.
]

#grid(columns: (1fr, 5.0cm), column-gutter: 12pt, align: horizon,
  intu[Der Schwerpunkt ist der gewichtete Mittelwert der Positionen. Jeder senkrechte Streifen bei $x$ hat die Fläche $H(x) dif x$ und zählt mit diesem Gewicht. Die Formel für $y_S$ unter einem Graphen kommt daher, dass der Schwerpunkt eines senkrechten Streifens auf halber Höhe $f\/2$ liegt: $integral (f\/2) dot f dif x$.],
  image("figs/a04_schwerpunkt.svg", width: 100%))

#alltag[Ein Gegenstand kippt, sobald sein Schwerpunkt über die Kante hinausragt. Deshalb sind Lastwagen mit hoher Ladung in Kurven gefährlich, und deshalb liegt bei Schiffen schwerer Ballast unten. Ein Lineal kannst du auf dem Finger balancieren, wenn der Finger genau unter dem Schwerpunkt ist. In der Mechanik ersetzt man das Gewicht eines ganzen Körpers durch eine einzige Kraft im Schwerpunkt; dafür braucht man diese Integrale.]

#bsp[Halbkreisscheibe][
  $f(x) = sqrt(r^2 - x^2)$ auf $[-r, r]$, $A = pi r^2\/2$. Aus Symmetrie $x_S = 0$.
  $ y_S = 1/(2A) integral_(-r)^r (r^2 - x^2) dif x = 1/(pi r^2) [r^2 x - x^3/3]_(-r)^r = 1/(pi r^2) dot (4 r^3)/3 = (4 r)/(3 pi) approx 0.42 r. $
]

#merke[*Symmetrie zuerst!* Hat die Fläche eine Symmetrieachse, liegt der Schwerpunkt darauf. Das spart oft die Hälfte der Rechnung.]

#bsp[Dreieck][
  #grid(columns: (1fr, 3.5cm, 3.5cm), column-gutter: 8pt, align: horizon,
  [
    Dreieck mit den Ecken $(0, 0)$, $(4, 0)$, $(0, 3)$. Wo liegt der Schwerpunkt?

    Die Hypotenuse ist $y = 3 - 3/4 x$ bzw. $x = 4 - 4/3 y$:
    $ H(x) = 3 - 3/4 x, wide B(y) = 4 - 4/3 y. $
  ],
  image("figs/w13_dreieck_h.svg", width: 100%), image("figs/w13_dreieck_b.svg", width: 100%))
  $ A = 1/2 dot 4 dot 3 = 6 $
  $ x_S = 1/6 integral_0^4 x (3 - 3/4 x) dif x = 1/6 [3/2 x^2 - 1/4 x^3]_0^4 = 1/6 (24 - 16) = 4/3 $
  $ y_S = 1/6 integral_0^3 y (4 - 4/3 y) dif y = 1/6 [2 y^2 - 4/9 y^3]_0^3 = 1/6 (18 - 12) = 1 $
  $ S = (4/3, 1). $
  Kontrolle: Der Schwerpunkt eines Dreiecks ist der Mittelwert der Ecken, $((0 + 4 + 0)\/3, (0 + 0 + 3)\/3) = (4\/3, 1)$. #sym.checkmark
]

#formel[Schwerpunkt aus Teilflächen][
  $ x_S = (sum_i A_i x_i)/(sum_i A_i), wide y_S = (sum_i A_i y_i)/(sum_i A_i) $
  $(x_i, y_i)$ ist der Schwerpunkt der Teilfläche $A_i$. Löcher zählen mit negativer Fläche.
]

#bsp[Prüfungsbeispiel: Tetris-Stein][
  #grid(columns: (1fr, 3.6cm), column-gutter: 12pt, align: horizon,
  [
    Eine gleich dicke, homogene Platte besteht aus vier Einheitsquadraten (Bild). Alle vier haben dieselbe Fläche, also ist der Schwerpunkt einfach der Mittelwert ihrer Mittelpunkte:
    $ x_S = 1/4 (1/2 + 3/2 + 1/2 + 1/2) = 3/4 $
    $ y_S = 1/4 (1/2 + 1/2 + 3/2 + 5/2) = 5/4 $
    $S = (3\/4, 5\/4)$. Der Schwerpunkt liegt im Quadrat links in der Mitte, nahe an der inneren Ecke, nicht auf ihr.
  ],
  image("figs/w13_tetris.svg", width: 100%))
]

=== Massenschwerpunkt

Ist die Dichte nicht konstant, gewichtet man jedes Stück mit seiner *Masse* statt mit seinem Volumen.

#formel[Massenschwerpunkt][
  $ dif m = rho dif V, wide M = integral dif m = integral_V rho dif V $
  $ x_S = 1/M integral x dif m = 1/M integral_V x rho dif V, wide y_S = 1/M integral_V y rho dif V $
]

#intu[Das Volumenelement $dif V$ mal die Dichte $rho$ ergibt das Massenelement $dif m$. Bei konstanter Dichte kürzt sich $rho$ heraus, und Massen- und Volumenschwerpunkt fallen zusammen.]

#bsp[Rotationskörper mit veränderlicher Dichte][
  #grid(columns: (1fr, 4.6cm), column-gutter: 12pt, align: horizon,
  [
    Der Bogen $(x(t), y(t)) = (2t, t^2)$, $0 <= t <= 1$, dreht sich um die $y$-Achse. Der Körper ist bis zur Höhe $1$ gefüllt (ein Paraboloid, $y = r^2\/4$). Die Dichte ist $rho(y) = 2 y$, auf der Scheibe also $rho(t) = 2 t^2$. Gesucht: Masse und Schwerpunkt.

    *Scheiben senkrecht zur $y$-Achse:*
    $ dif V = pi x(t)^2 dot(y)(t) dif t = pi (2t)^2 dot 2t dif t = 8 pi t^3 dif t $
  ],
  image("figs/w13_paraboloid.svg", width: 100%))
  $ dif m = rho dif V = 2 t^2 dot 8 pi t^3 dif t = 16 pi t^5 dif t $
  $ M = integral_0^1 16 pi t^5 dif t = (16 pi)/6 = (8 pi)/3 $
  $ integral y dif m = integral_0^1 t^2 dot 16 pi t^5 dif t = (16 pi)/8 = 2 pi $
  $ y_S = (2 pi)/(8 pi \/ 3) = 3/4 $
  Aus Symmetrie $x_S = z_S = 0$, also $S = (0, 3\/4, 0)$.

  Kontrolle: Bei konstanter Dichte läge der Schwerpunkt des Paraboloids bei $y = 2\/3$. Weil die Dichte nach oben zunimmt, rutscht der Schwerpunkt nach oben. #sym.checkmark
]

=== Trägheitsmomente

#formel[Flächenträgheitsmomente][
  $ I_x = integral_(y_1)^(y_2) y^2 B(y) dif y, wide I_y = integral_(x_1)^(x_2) x^2 H(x) dif x, wide I_p = I_x + I_y "(polar)" $
]

#intu[Wie der Schwerpunkt, nur werden die Flächenstücke mit dem *Quadrat* des Abstands gewichtet. Weit entfernte Teile zählen deshalb besonders viel. Darum sind Doppel-T-Träger so steif: Das Material sitzt möglichst weit weg von der Mitte.]

#alltag[
  - *Eiskunstläuferin:* Zieht sie bei der Pirouette die Arme an, bringt sie Masse näher an die Drehachse, das Trägheitsmoment sinkt, und weil der Drehimpuls $Theta omega$ gleich bleibt, dreht sie schneller.
  - *Stahlträger* haben die Form eines I (Doppel-T): Fast das ganze Material sitzt oben und unten, weit weg von der Mitte. Weil der Abstand im Quadrat zählt, ist der Träger damit viel steifer als ein Vollprofil gleichen Gewichts.
  - Ein *Schwungrad* hat seine Masse aussen im Kranz, um möglichst viel Energie $1/2 Theta omega^2$ zu speichern.
]

#bsp[Rechteck][
  Rechteck der Breite $b$ und Höhe $h$, Unterkante auf der $x$-Achse. $B(y) = b$:
  $ I_x = integral_0^h y^2 b dif y = (b h^3)/3. $
  Bezogen auf die Schwerachse (von $-h\/2$ bis $h\/2$) ergibt sich die bekannte Formel $b h^3\/12$.
]

#formel[Massenträgheitsmoment][
  Rotationskörper mit Dichte $rho$, der durch Rotation von $f$ um die $x$-Achse entsteht, bezüglich der $x$-Achse:
  $ Theta_x = (pi rho)/2 integral_a^b f(x)^4 dif x. $
  Allgemeiner (Dichte $rho(x)$, Breite $G(x)$ senkrecht zur $x$-Achse), bezüglich der $y$-Achse: $Theta_y = integral_a^b rho(x) x^2 G(x) dif x$. Rotationsenergie: $T = 1/2 Theta omega^2$.
]

#warum[Woher $f^4$?][Eine dünne Scheibe mit Radius $f$ und Dicke $dif x$ hat die Masse $dif m = rho pi f^2 dif x$ und als Vollzylinder das Trägheitsmoment $1/2 dif m dot f^2 = (pi rho)/2 f^4 dif x$. Probe: Zylinder ($f = R$ auf $[0, L]$) gibt $(pi rho)/2 R^4 L = 1/2 m R^2$. #sym.checkmark]

=== Flächen- und Massenträgheitsmoment

#grid(columns: (1fr, 1fr), column-gutter: 12pt,
  formel[Flächenträgheitsmoment (Einheit $"m"^4$)][
    $ I_(y,A) = integral_A x^2 dif A, wide I_(x,A) = integral_A y^2 dif A $
    Wie ist die *Fläche* um die Achse verteilt?
  ],
  formel[Massenträgheitsmoment (Einheit $"kg" dot "m"^2$)][
    $ I_(y,m) = integral x^2 dif m, wide I_(x,m) = integral y^2 dif m $
    Wie ist die *Masse* um die Achse verteilt? $dif m = sigma dif A$.
  ])

Für eine dünne Platte mit Flächendichte $sigma$ (in $"kg"\/"m"^2$) und senkrechten Streifen der Höhe $H(x)$ bzw. waagrechten Streifen der Breite $B(y)$:
$ I_y = integral_(x_1)^(x_2) x^2 sigma(x) H(x) dif x, wide I_x = integral_(y_1)^(y_2) y^2 sigma(y) B(y) dif y. $

#merke[
  - Für das Flächenträgheitsmoment braucht man keine Dichte.
  - Bei einer homogenen Platte ist $sigma$ konstant, und für dieselbe Achse gilt $I_m = sigma I_A$.
  - Der Abstand, der quadriert wird, ist immer der Abstand *zur Achse*: zur $y$-Achse ist es $x$, zur $x$-Achse ist es $y$.
]

#formel[Polares Trägheitsmoment (Achse senkrecht zur Ebene durch $O$)][
  $ r^2 = x^2 + y^2 quad => quad I_(0,A) = integral_A (x^2 + y^2) dif A = I_(x,A) + I_(y,A), wide I_(0,m) = I_(x,m) + I_(y,m) $
]

#formel[Alles mit demselben senkrechten Streifen][
  $ A = integral H dif x, quad M = integral sigma H dif x, quad x_S = 1/M integral x sigma H dif x, quad I_y = integral x^2 sigma H dif x $
  Nur die Potenz von $x$ ändert sich: $x^0$ für Fläche und Masse, $x^1$ für den Schwerpunkt, $x^2$ für das Trägheitsmoment.
]

#bsp[Rotationsenergie einer Dreiecksplatte][
  Dasselbe Dreieck wie oben (Ecken $(0, 0)$, $(4, 0)$, $(0, 3)$). (1) Polares Flächenträgheitsmoment um $O$? (2) Die Platte hat die Flächendichte $sigma(x) = 2 x$ und dreht sich mit Winkelgeschwindigkeit $omega$ um die $y$-Achse. Kinetische Energie?

  *(1)* Senkrechte Streifen für $I_y$, waagrechte für $I_x$:
  $ I_(y,A) = integral_0^4 x^2 (3 - 3/4 x) dif x = [x^3 - 3/16 x^4]_0^4 = 64 - 48 = 16 $
  $ I_(x,A) = integral_0^3 y^2 (4 - 4/3 y) dif y = [4/3 y^3 - 1/3 y^4]_0^3 = 36 - 27 = 9 $
  $ I_(0,A) = 9 + 16 = 25. $
  *(2)* Mit $dif m = 2x dif A$:
  $ I_y = integral_0^4 x^2 dot 2x (3 - 3/4 x) dif x = integral_0^4 (6 x^3 - 3/2 x^4) dif x = [3/2 x^4 - 3/10 x^5]_0^4 = 384 - 1536/5 = 384/5 $
  $ E_"kin" = 1/2 I_y omega^2 = 192/5 omega^2. $
]

#intu[*Wer rollt schneller?* Ein Vollzylinder und ein Hohlzylinder mit gleicher Masse und gleichem Aussenradius rollen dieselbe schiefe Ebene hinunter. Der *Vollzylinder* ist zuerst unten. Beim Hohlzylinder sitzt die Masse weiter aussen, sein Trägheitsmoment ist grösser. Bei gleichem Tempo steckt deshalb mehr Energie in der Drehung, und aus derselben Höhe bleibt weniger für die Fahrt: $1/2 m v^2 + 1/2 I omega^2 = m g h$ mit $omega = v\/R$ gibt
$ v^2 = (2 g h)/(1 + I\/(m R^2)), $
für den Vollzylinder ($I = 1/2 m R^2$) $v^2 = 4\/3 g h$, für einen dünnen Ring ($I = m R^2$) nur $v^2 = g h$.

*Und beim Balken?* Hochkant liegt mehr Querschnittsfläche weit weg von der waagrechten Biegeachse. Das Flächenträgheitsmoment $b h^3\/12$ wächst mit der dritten Potenz der Höhe; bei gleicher Last biegt sich der Balken hochkant viel weniger durch.]

== Wo man das im Alltag und im Beruf braucht

#alltag[*Wasserdruck auf die Staumauer.* Der Druck im Wasser wächst mit der Tiefe: $p(y) = rho g y$. Die Kraft auf einen Meter Mauerbreite ist deshalb das Integral $F = integral_0^h rho g y thin dif y = rho g h^2\/2$. Bei $h = 100$ m sind das $approx 49$ MN, also das Gewicht von rund $5000$ Tonnen, die an jedem Meter Mauer drücken. Wegen des Faktors $h^2$ verdoppelt sich die Kraft nicht, wenn die Mauer doppelt so hoch ist, sondern vervierfacht sich. Darum werden Staumauern unten dick gebaut. Ohne Integral wäre diese Rechnung nur durch Raten möglich.]

#photo(("a_hoover",), [Die Hoover-Staumauer ist 221 m hoch. Der Wasserdruck wächst linear mit der Tiefe, die Gesamtkraft ist ein Integral. #credit[Dietmar Rabich, CC BY-SA 4.0, Wikimedia Commons]], ht: 5cm)

#aufgaben()

#aufg[Fläche, Volumen, Bogenlänge][
  Gegeben $f(x) = sqrt(x)$ auf $[0, 4]$. Berechne (a) die Fläche unter $f$, (b) das Volumen bei Rotation um die $x$-Achse, (c) die Länge der Kurve $y = 2\/3 x^(3\/2)$ von $x = 0$ bis $x = 3$.
][
  (a) $A = integral_0^4 x^(1\/2) dif x = [2/3 x^(3\/2)]_0^4 = 16/3$.

  (b) $V = pi integral_0^4 x dif x = 8 pi$.

  (c) $f'(x) = x^(1\/2)$, $sqrt(1 + f'^2) = sqrt(1 + x)$:
  $ L = integral_0^3 sqrt(1 + x) dif x = [2/3 (1 + x)^(3\/2)]_0^3 = 2/3 (8 - 1) = 14/3. $
]

#aufg(fig: "w13_steinmetz", fw: 5.0cm)[Zwei Zylinder (im Stil von Serie 13, Aufgabe 1)][
  Zwei unendlich lange Kreiszylinder mit Radius $r$ haben Achsen, die sich in der Ebene $z = 0$ unter dem Winkel $alpha$ schneiden. Berechne das Volumen des gemeinsamen Körpers.
][
  *Schnitt auf Höhe $z$* ($-r <= z <= r$), parallel zu beiden Achsen. Im Kreisquerschnitt liefert Pythagoras die halbe Streifenbreite $sqrt(r^2 - z^2)$. Jeder Zylinder gibt also einen Streifen der Breite $h = 2 sqrt(r^2 - z^2)$, und die beiden Streifen schneiden sich in einem Rhombus.

  *Fläche des Rhombus.* Seine Höhe ist die ganze Streifenbreite $h$. Die Seite $a$ hängt mit der Höhe über den Winkel zusammen: $h = a sin alpha$. Also
  $ A(z) = a dot h = h^2/(sin alpha) = (4 (r^2 - z^2))/(sin alpha). $
  *Integrieren* (Cavalieri):
  $ V = integral_(-r)^r (4 (r^2 - z^2))/(sin alpha) dif z = 4/(sin alpha) [r^2 z - z^3/3]_(-r)^r = 4/(sin alpha) dot (4 r^3)/3 = (16 r^3)/(3 sin alpha). $
  Für senkrechte Achsen ($alpha = 90 degree$) ist das der bekannte Steinmetz-Körper mit $V = 16 r^3\/3$.
]

#aufg(fig: "w13_niet", fw: 5.2cm)[Halbrundniet (im Stil von Serie 13, Aufgabe 2)][
  Ein Niet besteht aus einer Kugelkappe (Höhe $k$, Durchmesser $D$ an der Basis) und einem Zylinder (Durchmesser $d$, Länge $l$), homogen. Wo liegt der Schwerpunkt auf der Achse?
][
  *Koordinaten.* $x = 0$ an der Spitze der Kappe, bei $x = k$ beginnt der Zylinder. Für den Kugelradius $R$ gilt $(R - k)^2 + (D\/2)^2 = R^2$, also $2 R k = k^2 + D^2\/4$.

  *Kappe.* Der Scheibenradius bei $x$ ist $r(x)^2 = R^2 - (R - x)^2 = 2 R x - x^2$:
  $ V_1 = pi integral_0^k (2 R x - x^2) dif x = pi (R k^2 - k^3/3) = pi (k^3/6 + (k D^2)/8) $
  $ M_1 = pi integral_0^k x (2 R x - x^2) dif x = pi ((2 R k^3)/3 - k^4/4) = pi/12 (k^4 + k^2 D^2) $
  (jeweils $2 R k = k^2 + D^2\/4$ eingesetzt).

  *Zylinder.* $V_2 = pi d^2 l\/4$, sein Schwerpunkt liegt in der Mitte bei $k + l\/2$: $M_2 = V_2 (k + l\/2)$.

  *Schwerpunkt.* Die konstante Dichte kürzt sich:
  $ x_S = (M_1 + M_2)/(V_1 + V_2) = (2 k^2 (k^2 + D^2) + 6 d^2 l k + 3 d^2 l^2)/(4 k^3 + 3 k D^2 + 6 d^2 l). $
  Kontrolle ohne Zylinder ($l = 0$) und mit Halbkugel ($k = R$, $D = 2R$): $x_S = (2 R^2 dot 5 R^2)/(4 R^3 + 12 R^3) = 5/8 R$ ab der Spitze, also $3\/8 R$ ab der flachen Seite. #sym.checkmark
]

#aufg[Astroide (im Stil von Serie 13, Aufgabe 3)][
  Die Astroide $x = a cos^3 t$, $y = a sin^3 t$ ($a > 0$) dreht sich um die $x$-Achse. Berechne die Oberfläche des Körpers.
][
  *Symmetrie.* Der obere rechte Viertelbogen ($0 <= t <= pi\/2$) liefert die rechte Hälfte der Oberfläche, die linke Hälfte ist gleich gross: Faktor $2$.

  *Geschwindigkeit.*
  $ dot(x) = -3 a cos^2 t sin t, quad dot(y) = 3 a sin^2 t cos t $
  $ dot(x)^2 + dot(y)^2 = 9 a^2 sin^2 t cos^2 t (cos^2 t + sin^2 t) = 9 a^2 sin^2 t cos^2 t $
  Auf $[0, pi\/2]$ sind Sinus und Kosinus nichtnegativ: $sqrt(dots) = 3 a sin t cos t$.

  *Mantelintegral.*
  $ O = 2 dot 2 pi integral_0^(pi\/2) a sin^3 t dot 3 a sin t cos t dif t = 12 pi a^2 integral_0^(pi\/2) sin^4 t cos t dif t = 12 pi a^2 [(sin^5 t)/5]_0^(pi\/2) = (12 pi a^2)/5. $
]

#kurz[
  - Muster: kleines Stück zeichnen, seinen Beitrag aufschreiben, integrieren.
  - Scheiben $dif V = pi r^2 dif h$, Schalen $dif V = 2 pi r h dif r$, Bänder $dif O = 2 pi r dif s$ (mit $dif s$, nicht $dif x$!).
  - Schwerpunkt = gewichteter Mittelwert: $x_S = 1/A integral x dif A$, mit Dichte $x_S = 1/M integral x dif m$. Teilflächen: $x_S = sum A_i x_i \/ sum A_i$.
  - Trägheitsmoment = Abstand im Quadrat: $I = integral r^2 dif A$ bzw. $integral r^2 dif m$; polar $I_0 = I_x + I_y$; $E_"rot" = 1/2 I omega^2$.
]
