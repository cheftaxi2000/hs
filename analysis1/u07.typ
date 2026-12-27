#import "ueb.typ": *
#uebw(7, [Polynome, Exponential- und Hyperbelfunktionen], [Polynomgleichungen, Polynomdivision, konjugierte Nullstellen, exp und ln, Hyperbelfunktionen, Grössenordnungen.],
ex([Was weiss man sicher?], [
  Richtig oder falsch? Begründe.
  #ta(
    [Jedes reelle Polynom vom Grad $5$ hat mindestens eine reelle Nullstelle.],
    [Hat ein Polynom die Nullstelle $2 - i$, dann auch $2 + i$.],
    [Ein reelles Polynom vom Grad $4$ hat die Nullstellen $1 + i$ und $3$ (beide einfach). Dann hat es noch eine zweite reelle Nullstelle.],
    [$ln(x^2) = 2 ln x$ für alle $x != 0$.],
    [Für $x -> oo$ wächst $x^100$ schneller als $e^x$, weil der Exponent so gross ist.],
    [$x^3 = o(x^2)$ für $x -> 0$, und $x^2 = o(x^3)$ für $x -> oo$.],
  )
], [
  #te[a] *Richtig.* Nichtreelle Nullstellen treten bei reellen Koeffizienten in Paaren auf. Von fünf Nullstellen bleibt mindestens eine ohne Partner, also reell. (Oder: Zwischenwertsatz, denn das Polynom geht auf einer Seite gegen $+oo$ und auf der anderen gegen $-oo$.)

  #te[b] *Falsch.* Das gilt nur bei *reellen* Koeffizienten. $p(z) = z - (2 - i)$ hat nur die Nullstelle $2 - i$.

  #te[c] *Richtig.* Mit $1 + i$ ist auch $1 - i$ Nullstelle. Zusammen mit $3$ sind das drei. Die vierte kann nicht komplex sein, weil ihr Partner fehlen würde. Sie ist also reell (und nicht $3$, weil diese einfach ist).

  #te[d] *Falsch.* Für $x < 0$ ist $ln x$ nicht definiert, $ln(x^2)$ schon. Richtig ist $ln(x^2) = 2 ln|x|$.

  #te[e] *Falsch.* Die Exponentialfunktion schlägt jede Potenz: $x^100\/e^x -> 0$ für $x -> oo$. Man muss nur weit genug gehen (hier etwa ab $x approx 650$).

  #te[f] Der erste Teil ist *richtig*: $x^3\/x^2 = x -> 0$ für $x -> 0$. Der zweite auch: $x^2\/x^3 = 1\/x -> 0$ für $x -> oo$. Bei $o$ und $O$ muss immer dabeistehen, wohin $x$ läuft. Nahe bei $0$ sind hohe Potenzen klein, im Unendlichen gross.
]),
ex([Vier Gleichungen], [
  Löse (a, c, d in $RR$, b in $CC$):
  #grid(columns: (1fr, 1fr), row-gutter: 10pt,
    [a) $x^3 - 6x^2 + 11x - 6 = 0$], [b) $z^2 - 4z + 13 = 0$],
    [c) $e^(2x) - e^x - 6 = 0$], [d) $ln x + ln(x - 2) = ln 8$])
], [
  #te[a] Ganzzahlige Nullstellen sind Teiler des konstanten Glieds: $plus.minus 1, plus.minus 2, plus.minus 3, plus.minus 6$. $x = 1$ passt: $1 - 6 + 11 - 6 = 0$. Polynomdivision durch $(x - 1)$:
  $ x^3 - 6x^2 + 11x - 6 = (x - 1)(x^2 - 5x + 6) = (x - 1)(x - 2)(x - 3). $
  Lösungen: $1, 2, 3$.

  #te[b]
  $ z = (4 plus.minus sqrt(16 - 52))/2 = (4 plus.minus sqrt(-36))/2 = (4 plus.minus 6i)/2 = 2 plus.minus 3i. $
  #te[c] Substitution $u = e^x > 0$, denn $e^(2x) = (e^x)^2$:
  $ u^2 - u - 6 = (u - 3)(u + 2) = 0. $
  $u = -2$ ist unmöglich, weil $e^x > 0$. Aus $u = 3$ folgt $x = ln 3$.

  #te[d] Zuerst der Definitionsbereich: $x > 0$ und $x > 2$, also $x > 2$. Dann
  $ ln(x(x - 2)) &= ln 8 \
    x^2 - 2x - 8 &= 0 \
    (x - 4)(x + 2) &= 0. $
  $x = -2$ liegt nicht im Definitionsbereich. Lösung: $x = 4$.
  #falle[In c) und d) die Scheinlösung mitnehmen. Nach jeder Substitution und nach jedem Zusammenfassen von Logarithmen den Definitionsbereich prüfen.]
]),
ex([Eine Nullstelle ist gegeben], [
  $p(x) = x^4 - 2x^3 + 6x^2 - 2x + 5$ hat die Nullstelle $x_1 = i$.
  #ta(
    [Bestimme alle Nullstellen.],
    [Zerlege $p$ über $RR$ und über $CC$ in Faktoren.],
    [Hat der Graph von $p$ Schnittpunkte mit der #box[$x$-Achse]? Kann $p(x)$ für reelle $x$ negativ werden?],
  )
], [
  #te[a] #idea[Reelle Koeffizienten, also ist auch $overline(x_1) = -i$ eine Nullstelle. Durch das reelle Produkt beider Faktoren dividieren.]
  $ (x - i)(x + i) = x^2 + 1. $
  Polynomdivision:
  $ (x^4 - 2x^3 + 6x^2 - 2x + 5) : (x^2 + 1) = x^2 - 2x + 5. $
  Schritt für Schritt: $x^2 dot (x^2 + 1)$ abziehen gibt $-2x^3 + 5x^2 - 2x + 5$. Dann $-2x dot (x^2 + 1)$ abziehen gibt $5x^2 + 5$. Dann $5 dot (x^2 + 1)$ abziehen gibt $0$.

  Der Rest liefert
  $ x = (2 plus.minus sqrt(4 - 20))/2 = 1 plus.minus 2i. $
  Nullstellen: $i, -i, 1 + 2i, 1 - 2i$.

  #te[b] Über $RR$: $p(x) = (x^2 + 1)(x^2 - 2x + 5)$. Über $CC$: $p(x) = (x - i)(x + i)(x - 1 - 2i)(x - 1 + 2i)$.

  #te[c] Keine reelle Nullstelle, also keine Schnittpunkte. Beide Faktoren sind für reelle $x$ positiv: $x^2 + 1 >= 1$ und $x^2 - 2x + 5 = (x - 1)^2 + 4 >= 4$. Also ist $p(x) >= 4$, negative Werte kommen nie vor.
  #mit[Jedes reelle Polynom zerfällt in lineare und quadratische *reelle* Faktoren. Genau diese Zerlegung braucht man in Woche 10 für die Partialbrüche.]
]),
ex([Hyperbelfunktionen], [
  #ta(
    [Löse $5 cosh x + 3 sinh x = 4$.],
    [Leite die Formel $arsinh x = ln(x + sqrt(x^2 + 1))$ her.],
    [Zeige $(arsinh x)' = 1\/sqrt(x^2 + 1)$, einmal mit der Formel aus b) und einmal mit der Ableitung der Umkehrfunktion.],
    [Ordne für $x -> oo$ nach Wachstum, vom langsamsten zum schnellsten: $quad x ln x, quad e^x, quad (ln x)^10, quad cosh 2x, quad sqrt(x), quad x^2$.],
  )
], [
  #te[a] Mit $cosh x = (e^x + e^(-x))\/2$ und $sinh x = (e^x - e^(-x))\/2$:
  $ 5/2 (e^x + e^(-x)) + 3/2 (e^x - e^(-x)) &= 4 \
    4 e^x + e^(-x) &= 4 quad | dot e^x \
    4 u^2 - 4u + 1 &= 0 quad (u = e^x) \
    (2u - 1)^2 &= 0. $
  $u = 1/2$, also $x = -ln 2$. Es gibt genau eine Lösung (doppelte Nullstelle), das heisst $4$ ist gerade der kleinste Wert von $5 cosh x + 3 sinh x$.

  #te[b] $y = arsinh x$ heisst $x = sinh y$. Mit $u = e^y > 0$:
  $ x &= 1/2 (u - 1/u) \
    u^2 - 2 x u - 1 &= 0 \
    u &= x plus.minus sqrt(x^2 + 1). $
  Wegen $sqrt(x^2 + 1) > |x|$ ist die Lösung mit Minus negativ und fällt weg. Also $e^y = x + sqrt(x^2 + 1)$, und Logarithmieren gibt die Formel.

  #te[c] *Mit der Formel:*
  $ (arsinh x)' &= 1/(x + sqrt(x^2 + 1)) dot (1 + x/sqrt(x^2 + 1)) \
    &= 1/(x + sqrt(x^2 + 1)) dot (sqrt(x^2 + 1) + x)/sqrt(x^2 + 1) = 1/sqrt(x^2 + 1). $
  *Mit der Umkehrfunktion:* $y = arsinh x$, also $x = sinh y$ und
  $ (arsinh x)' = 1/(cosh y) = 1/sqrt(1 + sinh^2 y) = 1/sqrt(1 + x^2), $
  wobei $cosh^2 y - sinh^2 y = 1$ und $cosh y > 0$ verwendet wurde.

  #te[d] Logarithmen $<<$ Potenzen $<<$ Exponentialfunktionen:
  $ (ln x)^10 << sqrt(x) << x ln x << x^2 << e^x << cosh 2x. $
  Der letzte Vergleich: $cosh 2x approx 1/2 e^(2x)$, und $e^(2x)\/e^x = e^x -> oo$.
  #mit[Gleichungen mit $sinh$ und $cosh$: in $e^x$ umschreiben, mit $e^x$ multiplizieren, quadratische Gleichung in $u = e^x$ lösen, nur $u > 0$ behalten.]
]),
ex([Die kubische Gleichung $x^3 - 3x + c = 0$], [
  #ta(
    [Für welche $c in RR$ hat die Gleichung drei verschiedene reelle Lösungen?],
    [Zeige $cos 3 theta = 4 cos^3 theta - 3 cos theta$ und dass die Substitution $x = 2 cos theta$ die Gleichung in $2 cos 3 theta = -c$ verwandelt.],
    [Löse damit $x^3 - 3x + 1 = 0$ exakt.],
    [Für $c < -2$ hilft $x = 2 cosh t$. Löse so $x^3 - 3x - 18 = 0$ und zeige, dass genau $x = 3$ herauskommt.],
  )
  #tipp[In b) die Eulerformel $(cos theta + i sin theta)^3$ ausmultiplizieren. In d) gilt $cosh 3t = 4 cosh^3 t - 3 cosh t$ und $((3 + sqrt(5))\/2)^3 = 9 + 4 sqrt(5)$.]
], [
  #te[a] $f(x) = x^3 - 3x + c$ hat $f'(x) = 3x^2 - 3 = 0$ bei $x = plus.minus 1$. Lokales Maximum $f(-1) = 2 + c$, lokales Minimum $f(1) = -2 + c$. Drei verschiedene Nullstellen gibt es genau dann, wenn das Maximum über und das Minimum unter der #box[$x$-Achse] liegt:
  $ 2 + c > 0 quad "und" quad -2 + c < 0 quad <=> quad -2 < c < 2. $
  #te[b] Einerseits ist $(cos theta + i sin theta)^3 = cos 3 theta + i sin 3 theta$. Andererseits hat das ausmultiplizierte Produkt den Realteil
  $ cos^3 theta - 3 cos theta sin^2 theta = cos^3 theta - 3 cos theta (1 - cos^2 theta) = 4 cos^3 theta - 3 cos theta. $
  Mit $x = 2 cos theta$:
  $ x^3 - 3x = 8 cos^3 theta - 6 cos theta = 2 (4 cos^3 theta - 3 cos theta) = 2 cos 3 theta. $
  Die Gleichung $x^3 - 3x + c = 0$ wird zu $2 cos 3 theta = -c$. Das ist lösbar für $|c| <= 2$, passend zu a).

  #te[c] $c = 1$: $cos 3 theta = -1/2$, also $3 theta = 120° + k dot 360°$ (die Winkel $-120° + k dot 360°$ liefern dieselben $x$):
  $ theta = 40°, 160°, 280°. $
  $ x_1 = 2 cos 40° approx 1.532, quad x_2 = 2 cos 160° approx -1.879, quad x_3 = 2 cos 280° approx 0.347. $
  Die dritte ist die Nullstelle, die in Aufgabe 3.3 durch Halbieren angenähert wurde.

  #te[d] Genau wie in b) wird $x^3 - 3x = 2 cosh 3t$. Mit $c = -18$:
  $ 2 cosh 3t = 18 quad => quad cosh 3t = 9. $
  Mit $arcosh y = ln(y + sqrt(y^2 - 1))$ und $sqrt(80) = 4 sqrt(5)$:
  $ 3t = ln(9 + 4 sqrt(5)) = ln (((3 + sqrt(5))/2)^3) quad => quad e^t = (3 + sqrt(5))/2. $
  Es ist $e^(-t) = 2/(3 + sqrt(5)) = (3 - sqrt(5))/2$, also
  $ x = 2 cosh t = e^t + e^(-t) = (3 + sqrt(5))/2 + (3 - sqrt(5))/2 = 3. $
  Nach a) gibt es für $c = -18$ keine drei verschiedenen Lösungen. Division durch $(x - 3)$ gibt $x^2 + 3x + 6$ mit negativer Diskriminante, $3$ ist also die einzige reelle Lösung.
  #mit[$cos$ und $cosh$ sind zwei Gesichter derselben Funktion: $cosh t = cos(i t)$. Was für $|x| <= 2$ mit Winkeln geht, geht für $x > 2$ mit Hyperbelfunktionen.]
]),
)
