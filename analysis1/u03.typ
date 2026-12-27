#import "ueb.typ": *
#uebw(3, [Zwischenwertsatz, Umkehrfunktion, Asymptoten], [Zwischenwertsatz, Satz vom Maximum, Transformationen von Graphen, injektiv und bijektiv, Umkehrfunktion, Asymptoten.],
ex([Voraussetzungen ernst nehmen], [
  #ta(
    [Für $f(x) = 1\/x$ gilt $f(-1) = -1 < 0$ und $f(1) = 1 > 0$, aber $f$ hat keine Nullstelle. Widerspricht das dem Zwischenwertsatz?],
    [Hat $f(x) = x$ auf $(0, 1)$ ein Maximum? Widerspricht das dem Satz vom Maximum und Minimum?],
    [Ist eine streng monotone Funktion immer injektiv? Ist eine injektive Funktion immer streng monoton?],
    [Darf der Graph einer Funktion seine waagrechte Asymptote schneiden?],
    [Ist $f(x) = x^2$ bijektiv? Untersuche $f: RR -> RR$, $f: RR -> [0, oo)$ und $f: [0, oo) -> [0, oo)$.],
  )
], [
  #te[a] *Nein.* Der Zwischenwertsatz verlangt, dass $f$ auf dem ganzen Intervall $[-1, 1]$ stetig ist. $1\/x$ ist bei $0$ nicht einmal definiert. Der Graph «springt» von $-oo$ nach $+oo$.

  #te[b] *Kein Maximum.* Die Werte kommen der $1$ beliebig nahe, erreichen sie aber nie. Kein Widerspruch: Der Satz verlangt ein *abgeschlossenes* Intervall $[a, b]$, und $(0, 1)$ ist offen.

  #te[c] Streng monoton $=>$ injektiv ist *wahr*: Aus $x_1 < x_2$ folgt $f(x_1) < f(x_2)$ (oder $>$), also sind die Werte verschieden. Die Umkehrung ist *falsch*: $f(x) = 1\/x$ auf $RR without {0}$ ist injektiv, aber nicht monoton auf dem ganzen Definitionsbereich ($f(-1) < f(1)$, aber $f(1) > f(2)$). Ist $f$ stetig *auf einem Intervall*, dann stimmt auch die Umkehrung.

  #te[d] *Ja.* $f(x) = (sin x)\/x$ hat die Asymptote $y = 0$ und schneidet sie unendlich oft. Eine Asymptote sagt nur etwas über $x -> plus.minus oo$. Nur senkrechte Asymptoten werden nie geschnitten, wenn $f$ dort nicht definiert ist.

  #te[e]
  - $RR -> RR$: nicht injektiv ($f(-1) = f(1)$) und nicht surjektiv ($-1$ wird nie erreicht).
  - $RR -> [0, oo)$: surjektiv, aber nicht injektiv.
  - $[0, oo) -> [0, oo)$: injektiv und surjektiv, also bijektiv. Umkehrfunktion: $sqrt(x)$.
  #mit[Bei jedem Satz zuerst die Voraussetzungen prüfen: *stetig?* und *Intervall abgeschlossen?* Und: Definitions- und Zielmenge gehören zur Funktion dazu.]
]),
ex([Verschieben, strecken, umkehren], [
  Gegeben ist $f(x) = 4 - 2 sqrt(3 - x)$.
  #ta(
    [Beschreibe, mit welchen Transformationen der Graph aus dem Graphen von $sqrt(x)$ entsteht.],
    [Bestimme Definitionsbereich, Wertebereich und Nullstelle.],
    [Bestimme $f^(-1)$ mit Definitions- und Wertebereich.],
  )
], [
  #te[a] Innen steht $3 - x = -(x - 3)$. Der Reihe nach:
  + $sqrt(x) -> sqrt(-x)$: Spiegelung an der #box[$y$-Achse].
  + $sqrt(-x) -> sqrt(-(x - 3))$: Verschiebung um $3$ nach *rechts*.
  + $dot (-2)$: Streckung in #box[$y$-Richtung] mit Faktor $2$ und Spiegelung an der #box[$x$-Achse].
  + $+ 4$: Verschiebung um $4$ nach oben.

  #te[b] $3 - x >= 0$, also $D(f) = (-oo, 3]$. Die Wurzel nimmt alle Werte in $[0, oo)$ an, also ist $-2 sqrt(3 - x) <= 0$ und $W(f) = (-oo, 4]$. Nullstelle:
  $ 4 - 2 sqrt(3 - x) &= 0 \
    sqrt(3 - x) &= 2 \
    3 - x &= 4 \
    x &= -1. $
  #te[c] Nach $x$ auflösen:
  $ y &= 4 - 2 sqrt(3 - x) \
    sqrt(3 - x) &= (4 - y)/2 \
    3 - x &= (4 - y)^2/4 \
    x &= 3 - (4 - y)^2/4. $
  Also $f^(-1)(x) = 3 - (4 - x)^2/4$. Definitions- und Wertebereich tauschen: $D(f^(-1)) = W(f) = (-oo, 4]$ und $W(f^(-1)) = D(f) = (-oo, 3]$.

  *Probe:* $f(-1) = 0$ und $f^(-1)(0) = 3 - 16/4 = -1$. #sym.checkmark
  #falle[Beim Umkehren den Definitionsbereich vergessen. Der Term $3 - (4 - x)^2\/4$ ist eine ganze Parabel, die Umkehrfunktion ist aber nur der Ast mit $x <= 4$.]
]),
ex([Drei Nullstellen finden], [
  Gegeben ist $f(x) = x^3 - 3x + 1$.
  #ta(
    [Zeige mit dem Zwischenwertsatz, dass $f$ genau drei reelle Nullstellen hat.],
    [Bestimme die Nullstelle in $(0, 1)$ durch wiederholtes Halbieren auf ein Intervall der Länge $1/8$.],
    [Wie viele Halbierungen braucht man, bis das Intervall kürzer als $10^(-6)$ ist?],
  )
], [
  #te[a] $f$ ist als Polynom überall stetig. Wertetabelle:
  #align(center, table(columns: 6, inset: 6pt, align: center, stroke: 0.5pt + luma(170),
    [$x$], [$-2$], [$-1$], [$0$], [$1$], [$2$],
    [$f(x)$], [$-1$], [$3$], [$1$], [$-1$], [$3$]))
  Das Vorzeichen wechselt auf $[-2, -1]$, auf $[0, 1]$ und auf $[1, 2]$. Nach dem Zwischenwertsatz liegt in jedem dieser Intervalle mindestens eine Nullstelle, zusammen also mindestens drei. Ein Polynom vom Grad $3$ hat höchstens drei. Also sind es *genau drei*.

  #te[b] Immer die Mitte einsetzen und die Hälfte mit dem Vorzeichenwechsel behalten ($f(0) > 0$, $f(1) < 0$):
  - $f(0.5) = 0.125 - 1.5 + 1 = -0.375 < 0$, also Nullstelle in $(0, 0.5)$.
  - $f(0.25) = 0.0156 - 0.75 + 1 approx 0.266 > 0$, also in $(0.25, 0.5)$.
  - $f(0.375) = 0.0527 - 1.125 + 1 approx -0.072 < 0$, also in $(0.25, 0.375)$.
  Dieses Intervall hat die Länge $1/8$. (Genauer: $x approx 0.3473$.)

  #te[c] Nach $n$ Halbierungen ist die Länge $1\/2^n$:
  $ 1/2^n < 10^(-6) quad <=> quad 2^n > 10^6 quad <=> quad n > (6 ln 10)/(ln 2) approx 19.9. $
  Es braucht $20$ Halbierungen.
  #mit[«Genau drei» besteht aus zwei Teilen: *mindestens* drei (Zwischenwertsatz) und *höchstens* drei (Grad, Monotonie oder Satz von Rolle).]
]),
ex([Asymptoten einer Wurzelfunktion], [
  Gegeben ist $f(x) = sqrt(x^2 + 4x)$.
  #ta(
    [Bestimme den Definitionsbereich.],
    [Bestimme die Asymptoten für $x -> +oo$ und für $x -> -oo$.],
    [Liegt der Graph über oder unter seinen Asymptoten?],
    [Skizziere den Graphen.],
  )
], [
  #te[a] $x^2 + 4x = x(x + 4) >= 0$. Beide Faktoren haben dasselbe Vorzeichen für $x <= -4$ oder $x >= 0$: $D(f) = (-oo, -4] union [0, oo)$.

  #te[b] #idea[Ansatz $y = m x + q$ mit $m = lim f(x)\/x$ und $q = lim (f(x) - m x)$.]

  *Für $x -> +oo$:*
  $ m = lim_(x -> oo) sqrt(x^2 + 4x)/x = lim_(x -> oo) sqrt(1 + 4/x) = 1. $
  $ q &= lim_(x -> oo) (sqrt(x^2 + 4x) - x) \
    &= lim_(x -> oo) (4x)/(sqrt(x^2 + 4x) + x) \
    &= lim_(x -> oo) 4/(sqrt(1 + 4/x) + 1) = 2. $
  Asymptote: $y = x + 2$.

  *Für $x -> -oo$* ist $sqrt(x^2) = -x$, also $m = -1$ und
  $ q &= lim_(x -> -oo) (sqrt(x^2 + 4x) + x) \
    &= lim_(x -> -oo) (4x)/(sqrt(x^2 + 4x) - x) \
    &= lim_(x -> -oo) (4x)/(-x (sqrt(1 + 4/x) + 1)) = -2. $
  Asymptote: $y = -x - 2$.

  *Schneller mit quadratischer Ergänzung:* $f(x) = sqrt((x + 2)^2 - 4)$. Für grosse $|x|$ spielt die $4$ keine Rolle, also $f(x) approx |x + 2|$. Das sind genau beide Asymptoten.

  #te[c] $f(x) = sqrt((x + 2)^2 - 4) < sqrt((x + 2)^2) = |x + 2|$. Der Graph liegt überall *unter* den Asymptoten.

  #te[d] Aus $y = sqrt((x + 2)^2 - 4)$ folgt $(x + 2)^2 - y^2 = 4$ mit $y >= 0$: die obere Hälfte einer Hyperbel mit Zentrum $(-2, 0)$.
  #bild("ue_w03", 8.6cm)
  #falle[Schliessen, dass $sqrt(x^2 + 4x) approx x$ und die Asymptote deshalb $y = x$ ist. Der Term $4x$ ist klein gegen $x^2$, verschiebt aber die Asymptote um $2$.]
]),
ex([Zwei gleiche Temperaturen], [
  #ta(
    [Zeige: Auf dem Äquator gibt es immer zwei genau gegenüberliegende Punkte mit derselben Temperatur. (Die Temperatur ist eine stetige Funktion des Winkels.)],
    [Sei $f$ stetig auf $[0, 1]$ mit $f(0) = f(1)$. Zeige: Es gibt ein $x in [0, 1/2]$ mit $f(x) = f(x + 1/2)$.],
    [Zeige unter derselben Voraussetzung: Es gibt ein $x in [0, 2/3]$ mit $f(x) = f(x + 1/3)$.],
    [Eine Wanderin geht in $1$ Stunde $6 "km"$ mit wechselndem Tempo. Zeige: Es gibt einen zusammenhängenden Abschnitt von genau $20$ Minuten, in dem sie genau $2 "km"$ zurücklegt.],
  )
  #tipp[Eine Hilfsfunktion $h$ bilden, deren Nullstelle die Behauptung ist. In c) die Summe $h(0) + h(1/3) + h(2/3)$ betrachten.]
], [
  #idea[«Es gibt ein $x$ mit $A(x) = B(x)$» heisst: $h = A - B$ hat eine Nullstelle. Man sucht also zwei Stellen, an denen $h$ verschiedene Vorzeichen hat.]

  #te[a] Sei $T(phi)$ die Temperatur beim Winkel $phi$, stetig und mit $T(phi + 2 pi) = T(phi)$. Setze $h(phi) = T(phi) - T(phi + pi)$. Dann ist
  $ h(pi) = T(pi) - T(2 pi) = T(pi) - T(0) = -h(0). $
  Ist $h(0) = 0$, sind wir fertig. Sonst haben $h(0)$ und $h(pi)$ verschiedene Vorzeichen, und nach dem Zwischenwertsatz hat $h$ in $(0, pi)$ eine Nullstelle.

  #te[b] $h(x) = f(x + 1/2) - f(x)$ ist stetig auf $[0, 1/2]$. Es ist
  $ h(0) + h(1/2) = [f(1/2) - f(0)] + [f(1) - f(1/2)] = f(1) - f(0) = 0. $
  Also $h(1/2) = -h(0)$, und wie in a) folgt die Existenz einer Nullstelle.

  #te[c] $h(x) = f(x + 1/3) - f(x)$ ist stetig auf $[0, 2/3]$. Die Summe ist eine Teleskopsumme:
  $ h(0) + h(1/3) + h(2/3) &= [f(1/3) - f(0)] + [f(2/3) - f(1/3)] + [f(1) - f(2/3)] \
    &= f(1) - f(0) = 0. $
  Drei Zahlen mit Summe $0$ können nicht alle positiv und nicht alle negativ sein. Also ist entweder eine davon $0$ (fertig), oder es gibt zwei mit verschiedenen Vorzeichen, und dazwischen liegt nach dem Zwischenwertsatz eine Nullstelle.

  #te[d] Sei $s(t)$ der zurückgelegte Weg in km nach $t$ Stunden, stetig mit $s(0) = 0$, $s(1) = 6$. Ziehe die gleichmässige Bewegung ab: $f(t) = s(t) - 6t$. Dann ist $f(0) = 0 = f(1)$. Nach c) gibt es ein $t$ mit $f(t + 1/3) = f(t)$, also
  $ s(t + 1/3) - 6(t + 1/3) &= s(t) - 6t \
    s(t + 1/3) - s(t) &= 2. $
  In den $20$ Minuten ab dem Zeitpunkt $t$ legt sie genau $2 "km"$ zurück.
  #mit[Existenzbeweise mit dem Zwischenwertsatz laufen immer gleich: Hilfsfunktion als Differenz, Stetigkeit nennen, zwei Stellen mit verschiedenem Vorzeichen finden. Der kreative Teil ist nur die Wahl der Hilfsfunktion.]
]),
)
