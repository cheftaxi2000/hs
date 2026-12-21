#import "lib.typ": *

= Kurvendiskussion und ebene Kurven

#woche(8, [II.7–8 · Skript II.57–69])[Höhere Ableitungen sagen, ob ein Graph nach oben oder unten gekrümmt ist. Damit wird die Kurvendiskussion vollständig. Danach verlassen wir die Funktionsgraphen: Ebene Kurven kann man explizit, implizit, parametrisch oder in Polarkoordinaten angeben.]

== Kurvendiskussion

#satz[Was die Ableitungen über den Graphen sagen][
  #table(columns: (auto, 1fr), stroke: none, inset: (x: 5pt, y: 3.5pt),
    [$f'(x) > 0$ / $< 0$], [$f$ steigt / fällt],
    [$f'(xi) = 0$], [waagrechte Tangente: Kandidat für ein Extremum],
    [$f'(xi) = 0, f''(xi) < 0$], [lokales *Maximum* in $xi$],
    [$f'(xi) = 0, f''(xi) > 0$], [lokales *Minimum* in $xi$],
    [$f''(x) > 0$], [*linksgekrümmt (konvex)*: Graph liegt über seinen Tangenten, «Schale»],
    [$f''(x) < 0$], [*rechtsgekrümmt (konkav)*: Graph liegt unter seinen Tangenten, «Kuppel»],
    [$f''(xi) = 0, f'''(xi) != 0$], [*Wendepunkt*: die Krümmung wechselt],
    [$f'(xi) = f''(xi) = 0, f'''(xi) != 0$], [*Sattelpunkt* (Terrassenpunkt): Wendepunkt mit waagrechter Tangente],
  )
]

#intu[Stell dir vor, du fährst mit dem Velo von links nach rechts über den Graphen. $f'' > 0$: Du lenkst nach links (Linkskurve, konvex). $f'' < 0$: Du lenkst nach rechts (konkav). Am Wendepunkt wechselst du die Lenkrichtung. Und $f'' > 0$ an einer Stelle mit $f' = 0$ heisst: Du bist unten in einer Schale, also beim Minimum.]

#merke[Ist $f'(xi) = f''(xi) = 0$, entscheidet $f''(xi) = 0$ nichts. Dann hilft der *Vorzeichenwechsel von $f'$*: Wechselt $f'$ in $xi$ von $+$ nach $-$, ist es ein Maximum, von $-$ nach $+$ ein Minimum, ohne Wechsel kein Extremum. Beispiel: $x^4$ hat bei $0$ ein Minimum, obwohl $f''(0) = 0$. Der Vorzeichentest funktioniert immer und ist oft schneller als die zweite Ableitung.]

#satz[Erste nichtverschwindende Ableitung][Ist $f'(xi) = f''(xi) = dots = f^((n-1))(xi) = 0$ und $f^((n))(xi) != 0$, entscheidet die Ordnung $n$ dieser ersten nicht verschwindenden Ableitung:
#table(columns: (auto, 1fr), stroke: none, inset: (x: 5pt, y: 3pt),
  [$n$ gerade, $f^((n))(xi) > 0$], [lokales *Minimum*],
  [$n$ gerade, $f^((n))(xi) < 0$], [lokales *Maximum*],
  [$n >= 3$ ungerade], [kein Extremum, sondern *Sattelpunkt* (Wendepunkt mit waagrechter Tangente)],
)]

#warum[Taylor][Nach der Taylorformel (Kapitel 12) ist in der Nähe von $xi$ ungefähr $f(x) - f(xi) approx f^((n))(xi)\/n! dot (x - xi)^n$, weil alle früheren Glieder wegfallen. Bei geradem $n$ ist $(x - xi)^n >= 0$ auf beiden Seiten: $f$ liegt überall über $f(xi)$ (Minimum) oder überall darunter (Maximum). Bei ungeradem $n$ wechselt $(x - xi)^n$ das Vorzeichen: auf der einen Seite darunter, auf der anderen darüber, also kein Extremum.]

#bsp[$x^4$, $x^5$ und $-x^6$ bei $0$][
  - $f(x) = x^4$: Die ersten drei Ableitungen sind bei $0$ null, erst $f^((4))(0) = 24 > 0$. $n = 4$ gerade: Minimum.
  - $f(x) = x^5$: Erst $f^((5))(0) = 120 != 0$. $n = 5$ ungerade: Sattelpunkt.
  - $f(x) = -x^6$: $f^((6))(0) = -720 < 0$. $n = 6$ gerade: Maximum.
  Die Regel «zweite Ableitung null heisst Wendepunkt» ist also falsch: $x^4$ hat bei $0$ ein Minimum, obwohl dort $f'' = 0$ ist.
]

#alltag[
  - *Konkav im Alltag:* das erste Stück Schokolade macht glücklicher als das fünfte. Ökonomen nennen das abnehmenden Grenznutzen: Der Nutzen wächst, aber immer langsamer ($f' > 0$, $f'' < 0$).
  - *Wendepunkt einer Epidemie:* Die Gesamtzahl der Fälle wächst zuerst immer schneller (konvex). Am Wendepunkt sind die täglichen Neuansteckungen ($f'$) maximal; danach wächst die Gesamtzahl zwar weiter, aber langsamer. Deshalb schaute man in der Pandemie so genau auf den Wendepunkt.
]

#rezept[Vollständige Kurvendiskussion][
  + Definitionsbereich, Symmetrie (gerade/ungerade), Periodizität.
  + Nullstellen ($f = 0$) und $y$-Achsenabschnitt $f(0)$.
  + Verhalten am Rand von $D$ und für $x -> plus.minus oo$: Asymptoten, Polstellen.
  + $f'$: kritische Punkte, Monotoniebereiche, Extrema.
  + $f''$: Krümmungsbereiche, Wendepunkte.
  + Wertetabelle für einige Punkte, dann skizzieren.
]

#bsp[Kurvendiskussion 1: $f(x) = x^3$][
  #grid(columns: (1fr, 5.0cm), column-gutter: 12pt, align: horizon,
  [
    $f'(x) = 3x^2$, $f''(x) = 6x$, $f'''(x) = 6$.
    - $f''(x) < 0$ für $x < 0$: rechtsgekrümmt (konkav).
    - $f''(x) > 0$ für $x > 0$: linksgekrümmt (konvex).
    - $f''(0) = 0$ und $f'''(0) = 6 != 0$: Wendepunkt bei $0$. Da auch $f'(0) = 0$, ist es ein Sattelpunkt. Kein Extremum, denn $f' >= 0$ wechselt das Vorzeichen nicht.
  ],
  image("figs/a02_kd1.svg", width: 100%))
]

#bsp[Kurvendiskussion 2: $f(x) = x^4 - 2x^2$][
  #grid(columns: (1fr, 5.6cm), column-gutter: 12pt, align: horizon,
  [
    *Symmetrie:* gerade, $f(-x) = f(x)$.\
    *Nullstellen:* $x^2(x^2 - 2) = 0 <=> x = 0, plus.minus sqrt(2)$.\
    *Ableitungen:* $f'(x) = 4x^3 - 4x = 4x(x^2 - 1)$, $f''(x) = 12x^2 - 4$.\
    *Extrema:* $f' = 0 <=> x = 0, plus.minus 1$.
    - $f''(0) = -4 < 0$: Maximum $(0, 0)$.
    - $f''(plus.minus 1) = 8 > 0$: Minima $(plus.minus 1, -1)$.
    *Wendepunkte:* $f'' = 0 <=> x = plus.minus 1\/sqrt(3)$, $f(plus.minus 1\/sqrt(3)) = 1\/9 - 2\/3 = -5\/9$. Da $f''' = 24x != 0$ dort, sind es Wendepunkte $(plus.minus 1\/sqrt(3), -5\/9)$.
  ],
  image("figs/a02_kd2.svg", width: 100%))
]

== Ebene Kurven

=== Darstellungsformen

#idee[Nicht jede Kurve ist der Graph einer Funktion. Ein Kreis zum Beispiel hat zu einem $x$ zwei $y$-Werte. Deshalb gibt es drei Arten, eine Kurve zu beschreiben.]

#defn[Drei Darstellungen einer Kurve][
  - *Explizit:* $y = f(x)$. Einfach, aber zu jedem $x$ nur ein $y$.
  - *Implizit:* $F(x, y) = 0$. Die Kurve ist die Menge aller Punkte, die die Gleichung erfüllen. Kreis: $x^2 + y^2 - 1 = 0$.
  - *Parameterdarstellung:* $vr(t) = (x(t), y(t))$, $t in [t_1, t_2]$. Ein Punkt «fährt» die Kurve ab; $t$ ist wie eine Zeit. Kann alles darstellen, auch Schleifen.
]

#bsp[Dieselbe Parabel dreimal][
  $ "explizit:" quad y = x^2 - 1, wide "implizit:" quad F(x, y) = y - x^2 + 1 = 0, wide "parametrisch:" quad vr(t) = vec(t, t^2 - 1). $
]

=== Umwandeln

#rezept[Umwandlungen][
  #table(columns: (auto, 1fr), stroke: none, inset: (x: 5pt, y: 3.5pt),
    [explizit $->$ implizit], [alles auf eine Seite: $F(x, y) = y - f(x) = 0$],
    [implizit $->$ explizit], [nach $y$ auflösen (geht nicht immer, oder nur stückweise)],
    [explizit $->$ Parameter], [$x(t) = t$, $y(t) = f(t)$],
    [Parameter $->$ explizit/implizit], [$t$ eliminieren: $x(t)$ nach $t$ auflösen und einsetzen, oder eine Identität wie $cos^2 + sin^2 = 1$ benutzen],
  )
]

#bsp[Umwandlungen][
  - $y = x^3 + 2 quad <=> quad F(x, y) = y - x^3 - 2 = 0 quad <=> quad vr(t) = (t, t^3 + 2)$.
  - $F(x, y) = 5x + 4y - 2 = 0 quad <=> quad y = (2 - 5x)\/4$.
  - $vr(t) = (t - 3, t^3 - t)$: Aus $x = t - 3$ folgt $t = x + 3$, also $y = (x + 3)^3 - (x + 3)$.
  - $vr(t) = (cos t, sin t)$: $x^2 + y^2 = cos^2 t + sin^2 t = 1$, also $x^2 + y^2 - 1 = 0$, der Einheitskreis. Hier kann man $t$ nicht direkt auflösen, aber die Identität eliminiert es.
]

=== Wichtige Kurven

#grid(columns: (1fr, 4.4cm), column-gutter: 12pt, align: horizon,
  formel[Kreis, Mittelpunkt $(x_0, y_0)$, Radius $R$][
    $ vr(t) = vec(x_0 + R cos t, y_0 + R sin t), quad t in [0, 2 pi) $
    $ (x - x_0)^2 + (y - y_0)^2 = R^2 $
  ],
  image("figs/a02_kreis.svg", width: 100%))

#grid(columns: (1fr, 4.6cm), column-gutter: 12pt, align: horizon,
  formel[Ellipse, Mittelpunkt $(x_0, y_0)$, Halbachsen $a, b$][
    $ vr(t) = vec(x_0 + a cos t, y_0 + b sin t) $
    $ (x - x_0)^2/a^2 + (y - y_0)^2/b^2 = 1 $
    Ein in $x$-Richtung um $a$ und in $y$-Richtung um $b$ gestreckter Einheitskreis.
  ],
  image("figs/a02_ellipse.svg", width: 100%))

#grid(columns: (1fr, 4.8cm), column-gutter: 12pt, align: horizon,
  formel[Hyperbel mit Parametern $a, b$][
    $ vr(t) = vec(plus.minus a cosh t, b sinh t) $
    $ x^2/a^2 - y^2/b^2 = 1 $
    Asymptoten $y = plus.minus (b\/a) x$. Das Pluszeichen gibt den rechten Ast, das Minus den linken.
  ],
  image("figs/a02_hyperbel.svg", width: 100%))

#formel[Zykloide][
  Bahn eines Punktes im Abstand $b$ vom Mittelpunkt eines Rades mit Radius $a$, das ohne zu rutschen auf der $x$-Achse abrollt:
  $ vr(t) = vec(a t - b sin t, a - b cos t). $
  Gewöhnlich: $b = a$ (Punkt auf dem Umfang, mit Spitzen). Verkürzt: $b < a$ (Punkt innen, wellig). Verlängert: $b > a$ (Punkt ausserhalb, mit Schleifen).
]

#fg("a02_zykloide", [Die drei Zykloiden. Der Mittelpunkt des Rades bewegt sich mit $a t$ nach rechts, der Punkt dreht sich um den Mittelpunkt: daher $a t - b sin t$.], w: 100%)

#alltag[
  - *Ellipse:* Planeten bewegen sich auf Ellipsen um die Sonne (Kepler). Ein Schall- oder Lichtstrahl aus einem Brennpunkt wird an der Ellipse in den anderen Brennpunkt reflektiert; das nutzen Flüstergewölbe und die Medizin, um Nierensteine mit Stosswellen zu zertrümmern.
  - *Hyperbel:* Kühltürme von Kraftwerken sind Rotationshyperboloide (stabil und aus geraden Stäben baubar). Und wer die Laufzeitdifferenz eines Signals zu zwei Sendern misst, weiss, dass er auf einer Hyperbel steht; so funktionierte Funkortung vor GPS.
  - *Zykloide:* Ein Velo-Reflektor in der Speiche zeichnet nachts eine verkürzte Zykloide. Die umgedrehte Zykloide ist die *schnellste Rutschbahn* zwischen zwei Punkten (Brachistochrone), schneller als die gerade Linie.
]

#formel[Kurven in Polarkoordinaten][
  Oft ist eine Kurve als Abstand $r$ in Abhängigkeit vom Winkel $phi$ gegeben, $r = r(phi)$. Das ist eine spezielle Parameterdarstellung mit Parameter $phi$:
  $ vr(phi) = vec(r(phi) cos phi, r(phi) sin phi). $
  Beispiele: Kreis $r = R$, archimedische Spirale $r = a phi$ (konstanter Windungsabstand), logarithmische Spirale $r = e^(c phi)$.
]

#aufgaben()

#aufg[Kurvendiskussion][
  Untersuche $f(x) = x e^(-x)$ auf Extrema, Wendepunkte und Verhalten für $x -> plus.minus oo$.
][
  $f'(x) = (1 - x) e^(-x)$, $f''(x) = (x - 2) e^(-x)$.
  - *Extremum:* $f' = 0 <=> x = 1$, $f''(1) = -e^(-1) < 0$: Maximum $(1, 1\/e)$.
  - *Wendepunkt:* $f'' = 0 <=> x = 2$, Vorzeichenwechsel von $-$ nach $+$: Wendepunkt $(2, 2\/e^2)$.
  - *Ränder:* $x -> oo$: $x\/e^x -> 0$ ($e^x$ gewinnt), waagrechte Asymptote $y = 0$. $x -> -oo$: $x e^(-x) -> -oo$.
]

#kurz[
  - $f'' > 0$: konvex (Linkskurve), $f'' < 0$: konkav. Wendepunkt: $f''$ wechselt das Vorzeichen.
  - Extremum: $f' = 0$ und $f'' != 0$, sonst höhere Ableitungen (erste nicht verschwindende gerade Ordnung).
  - Kurven: explizit $y = f(x)$, implizit $F(x, y) = 0$, parametrisch $(x(t), y(t))$, polar $r(phi)$ mit $x = r cos phi$, $y = r sin phi$.
]
