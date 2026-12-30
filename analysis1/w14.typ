#import "lib.typ": *

= Uneigentliche Integrale und Prüfungsvorbereitung

#woche(14, [III.12–14 · Skript III.64–73])[Integrale über unendlich lange Intervalle oder über Polstellen: Man rechnet mit einer endlichen Grenze und lässt sie dann wandern. Danach rechnen wir die Basisprüfung vom Sommer 2026 vollständig durch.]

== Uneigentliche Integrale

#idee[Bisher waren Integrationsintervall und Integrand beschränkt. Was ist mit $integral_1^oo 1\/x^2 dif x$ (unendlich langes Intervall) oder $integral_0^1 1\/sqrt(x) dif x$ (Integrand wird unendlich)? Man rechnet zuerst mit einer endlichen Grenze und lässt diese dann gegen die kritische Stelle laufen. Erstaunlich: Eine unendlich lange Fläche kann endlich gross sein.]

#text(size: 9pt, style: "italic")[Zur Benennung: Die Vorlage nennt Integrale mit unbeschränktem Integrand «1. Gattung» und solche mit unendlichem Intervall «2. Gattung». In vielen Büchern ist es genau umgekehrt. Merke dir lieber den Typ als die Nummer.]

=== Unbeschränkter Integrand

#defn[Uneigentliches Integral, Integrand unbeschränkt][Ist $f$ auf $[a, b)$ stetig, aber bei $b$ nicht definiert (Pol, Definitionslücke), so setzt man
$ integral_a^b f(x) dif x := lim_(epsilon -> b^-) integral_a^epsilon f(x) dif x = lim_(epsilon -> b^-) [F(x)]_a^epsilon. $
Existiert der Grenzwert, heisst das Integral *konvergent*, sonst *divergent*. Analog an der unteren Grenze.]

#bsp[Konvergent: $integral_0^1 ln x dif x$][
  #grid(columns: (1fr, 4.6cm), column-gutter: 12pt, align: horizon,
  [
    $ln x$ ist bei $0$ nicht definiert ($-> -oo$). Mit der Stammfunktion $x(ln x - 1)$:
    $ integral_0^1 ln x dif x = lim_(epsilon -> 0^+) [x(ln x - 1)]_epsilon^1 = lim_(epsilon -> 0^+) ((0 - 1) - epsilon ln epsilon + epsilon). $
    Mit l'Hôpital: $display(lim epsilon ln epsilon = lim (ln epsilon)/(1\/epsilon) = lim (1\/epsilon)/(-1\/epsilon^2) = lim (-epsilon) = 0)$.
    $ integral_0^1 ln x dif x = -1. $
  ],
  image("figs/a04_ln.svg", width: 100%))
  Die Fläche reicht unendlich tief hinunter und ist trotzdem endlich (mit Vorzeichen $-1$).
]

#bsp[Divergent: $integral_0^1 1/x dif x$][
  $ lim_(epsilon -> 0^+) [ln x]_epsilon^1 = lim_(epsilon -> 0^+) (0 - ln epsilon) = +oo. $
  Das Integral divergiert.
]

=== Unendliches Intervall

#defn[Uneigentliches Integral, unendliches Intervall][
  $ integral_a^oo f(x) dif x := lim_(R -> oo) integral_a^R f(x) dif x = lim_(R -> oo) [F(x)]_a^R. $
  Bei zwei unendlichen Grenzen teilt man an einer beliebigen Stelle $c$ auf:
  $ integral_(-oo)^oo f dif x = integral_(-oo)^c f dif x + integral_c^oo f dif x. $
  Konvergent ist das nur, wenn *beide* Teile einzeln konvergieren.
]

#fehler[Nicht $lim_(R -> oo) integral_(-R)^R f dif x$ rechnen! Für $f(x) = x$ gibt das $0$, obwohl $integral_0^oo x dif x$ divergiert. Die beiden Grenzen müssen unabhängig voneinander gegen $plus.minus oo$ gehen.]

#bsp[Zwei unendliche Grenzen: $integral_(-oo)^oo 1/(1 + x^2) dif x$][
  Aufteilen bei $c = 0$:
  $ integral_(-oo)^0 1/(1+x^2) dif x = lim_(R -> -oo) [arctan x]_R^0 = 0 - (-pi/2) = pi/2, wide integral_0^oo 1/(1+x^2) dif x = lim_(R -> oo) [arctan x]_0^R = pi/2. $
  Beide konvergieren, also $integral_(-oo)^oo 1\/(1 + x^2) dif x = pi$.
  #align(center, image("figs/a04_lorentz.svg", width: 62%))
]

#bsp[Divergent: $integral_1^oo 1/x dif x$][
  $ lim_(R -> oo) [ln x]_1^R = lim_(R -> oo) ln R = oo. $
  Obwohl $1\/x -> 0$, fällt die Funktion zu langsam: Die Fläche wird unendlich.
]

=== Konvergenzkriterien

#satz[Die wichtigsten Vergleichsintegrale][
  $ integral_1^oo 1/x^p dif x quad "konvergiert genau dann, wenn" p > 1 quad ("dann" = 1/(p - 1)) $
  $ integral_0^1 1/x^p dif x quad "konvergiert genau dann, wenn" p < 1 quad ("dann" = 1/(1 - p)) $
  Ausserdem $integral_0^oo e^(-a x) dif x = 1\/a$ für $a > 0$.
]

#fg("a04_px", [$1\/x$ und $1\/x^2$ sehen ähnlich aus, aber $1\/x^2$ fällt schnell genug: Die grüne Fläche ab $x = 1$ ist $1$, die rote (unter $1\/x$) ist unendlich.], w: 62%)

#satz[Vergleichskriterium][Ist $0 <= f(x) <= g(x)$ für alle grossen $x$, dann gilt:
- $integral^oo g$ konvergiert $=>$ $integral^oo f$ konvergiert (Majorante).
- $integral^oo f$ divergiert $=>$ $integral^oo g$ divergiert (Minorante).]

#bsp[Vergleichskriterium][
  - $integral_1^oo e^(-x^2) dif x$: Für $x >= 1$ ist $x^2 >= x$, also $e^(-x^2) <= e^(-x)$, und $integral_1^oo e^(-x) dif x = 1\/e$ konvergiert. Also konvergiert auch $integral_1^oo e^(-x^2) dif x$, obwohl man es nicht elementar ausrechnen kann.
  - $integral_1^oo (2 + sin x)/x dif x$: Es ist $(2 + sin x)\/x >= 1\/x$, und $integral_1^oo 1\/x$ divergiert. Also divergiert auch dieses Integral.
  - $integral_1^oo 1/(x^2 + x) dif x$: $1\/(x^2 + x) <= 1\/x^2$, konvergent. (Mit Partialbrüchen findet man den Wert $ln 2$.)
]

#rezept[Konvergenz prüfen, ohne eine Stammfunktion zu haben][
  + *Kritische Stelle suchen:* $oo$ oder ein Pol. Nur dort kann etwas schiefgehen.
  + *Verhalten an dieser Stelle schätzen:* Welcher Term dominiert? Für $x -> oo$ die höchste Potenz, für $x -> 0$ die *kleinste*.
  + Mit $1\/x^p$ vergleichen und die Vermutung mit einer Ungleichung beweisen.
]

#bsp[Dasselbe $f$, zwei kritische Stellen: $f(x) = 1/(sqrt(x) + x^2)$][
  *Bei $0$:* Dort dominiert $sqrt(x)$, denn $x^2$ ist viel kleiner. Es ist $f(x) <= 1\/sqrt(x)$, und $integral_0^1 x^(-1\/2) dif x = 2$ ist endlich ($p = 1\/2 < 1$).

  *Bei $oo$:* Dort dominiert $x^2$. Es ist $f(x) <= 1\/x^2$, und $integral_1^oo x^(-2) dif x = 1$ ist endlich ($p = 2 > 1$).

  Beide Teile konvergieren, also konvergiert $integral_0^oo f(x) dif x$.
]

#alltag[
  - *Fluchtgeschwindigkeit.* Um eine Rakete der Masse $m$ aus dem Schwerefeld der Erde zu bringen, muss man gegen die Kraft $G M m\/r^2$ bis ins Unendliche Arbeit leisten. Das Integral $integral_R^oo G M m\/r^2 dif r = G M m\/R$ ist endlich (vom Typ $1\/x^2$). Setzt man diese Arbeit gleich der Bewegungsenergie $1/2 m v^2$, folgt $v = sqrt(2 G M\/R) approx 11.2$ km/s. Wer so schnell startet, kommt nie zurück.
  - *Gabriels Horn.* Dreht man $y = 1\/x$ für $x >= 1$ um die $x$-Achse, entsteht ein unendlich langes Horn mit dem endlichen Volumen $pi integral_1^oo 1\/x^2 dif x = pi$, aber unendlicher Oberfläche (sie ist grösser als $2 pi integral_1^oo 1\/x dif x$). Man könnte es also mit Farbe füllen, aber nicht anmalen.
]

=== Definitionslücke im Inneren

#formel[Drei Fälle im Überblick][
  1. *Polstelle an einer Grenze* $b$: $display(integral_a^b f dif x = lim_(t -> b^-) integral_a^t f dif x)$.
  2. *Unendliche Grenze*: $display(integral_a^oo f dif x = lim_(R -> oo) integral_a^R f dif x)$. Sind beide Grenzen unendlich, rechnet man jede Seite für sich.
  3. *Polstelle $c$ im Inneren*: bei $c$ aufteilen,
  $ I_L = lim_(u -> c^-) integral_a^u f dif x, wide I_R = lim_(v -> c^+) integral_v^b f dif x. $
  Das Integral existiert nur, wenn *beide* Seiten für sich einen endlichen Grenzwert haben.
]

#fehler[Eine Polstelle im Inneren übersieht man leicht. Naiv gerechnet wäre
$ integral_(-1)^1 1/x^2 dif x = [-1/x]_(-1)^1 = -1 - 1 = -2, $
ein negativer Wert für eine positive Funktion. Richtig: $integral_0^1 x^(-2) dif x$ divergiert (Exponent $2 >= 1$), also existiert das ganze Integral nicht. *Vor dem Einsetzen immer prüfen, ob der Integrand auf $[a, b]$ stetig ist.*]

#bsp[Unendlich hoch, aber endliche Fläche: $f(x) = 1\/sqrt(x)$][
  $ A = integral_0^1 x^(-1\/2) dif x = lim_(epsilon -> 0^+) [2 sqrt(x)]_epsilon^1 = lim_(epsilon -> 0^+) (2 - 2 sqrt(epsilon)) = 2 $
  $ B = integral_1^oo x^(-1\/2) dif x = lim_(R -> oo) [2 sqrt(x)]_1^R = lim_(R -> oo) (2 sqrt(R) - 2) = oo $
  Die Fläche zwischen $0$ und $1$ ist endlich, obwohl der Graph bei $0$ unendlich hoch wird. Die Fläche von $1$ bis $oo$ ist unendlich: $1\/sqrt(x)$ fällt zu langsam ab.
]

#merke[Für $a > 0$:
$ integral_1^oo 1/x^a dif x "konvergiert" <=> a > 1, wide integral_0^1 1/x^a dif x "konvergiert" <=> a < 1. $
Für $a = 1$ divergieren beide. Diese zwei Vergleichsintegrale braucht man für fast jedes Konvergenzargument.]

== Die Basisprüfung Sommer 2026, Schritt für Schritt

#idee[Wir rechnen die ganze Basisprüfung Analysis I vom Sommer 2026 durch: zwei offene Aufgaben, fünf STACK-Aufgaben (nur das Resultat zählt) und zehn Single-Choice-Fragen. Bei jeder Aufgabe steht zuerst die Frage, die man sich stellen sollte, dann die Rechnung. Versuche jede Aufgabe zuerst selbst.]

=== Offene Aufgabe 1: Polarkurve $rho(phi) = phi^2$ (20 Punkte)

#grid(columns: (1fr, 5.6cm), column-gutter: 12pt, align: horizon,
  [
    (a) Tangente in kartesischen Koordinaten am Punkt mit $phi = pi\/2$. (b) Bogenlänge vom Ursprung ($phi = 0$) bis zum Punkt $A$ mit Winkel $phi_A > 0$.

    *Von polar zu kartesisch:*
    $ x(phi) = rho(phi) cos phi = phi^2 cos phi, wide y(phi) = rho(phi) sin phi = phi^2 sin phi. $
  ],
  image("figs/w14_polar.svg", width: 100%))

*(a) Tangente.* Der Punkt:
$ cos pi/2 = 0, quad sin pi/2 = 1 quad => quad P = (0, pi^2/4). $
Ableiten mit der Produktregel:
$ x' = 2 phi cos phi - phi^2 sin phi, wide y' = 2 phi sin phi + phi^2 cos phi $
$ x'(pi/2) = -pi^2/4 != 0, wide y'(pi/2) = pi $
$ m = y'/x' = pi/(-pi^2\/4) = -4/pi $
$ y = m (x - x_P) + y_P = -4/pi x + pi^2/4. $

*(b) Bogenlänge* in Polarform, $L = integral sqrt(rho^2 + rho'^2) dif phi$. Mit $rho' = 2 phi$:
$ sqrt(rho^2 + rho'^2) = sqrt(phi^4 + 4 phi^2) = sqrt(phi^2) sqrt(phi^2 + 4) = phi sqrt(phi^2 + 4), $
denn auf dem Weg von $0$ bis $phi_A$ ist $phi >= 0$, also $sqrt(phi^2) = phi$. Substitution $u = phi^2 + 4$, $dif u = 2 phi dif phi$, Grenzen $u(0) = 4$, $u(phi_A) = phi_A^2 + 4$:
$ L = integral_0^(phi_A) phi sqrt(phi^2 + 4) dif phi = 1/2 integral_4^(phi_A^2 + 4) u^(1\/2) dif u = 1/2 dot 2/3 [u^(3\/2)]_4^(phi_A^2 + 4) $
$ L(phi_A) = 1/3 ((phi_A^2 + 4)^(3\/2) - 8), wide "denn" 4^(3\/2) = (sqrt(4))^3 = 8. $

=== Offene Aufgabe 2: Potenzreihen (20 Punkte)

*(a) Koeffizient $a_6$ von $f(x) = sqrt(1 + 4 x^3)$ um $x_0 = 0$.* _Welcher Exponent macht aus der Klammer eine Wurzel?_ Die Binomialreihe
$ (1 + z)^alpha = sum_(k=0)^oo binom(alpha, k) z^k quad (|z| < 1), wide binom(alpha, 0) = 1, quad binom(alpha, k) = (alpha (alpha - 1) dots.c (alpha - k + 1))/(k!) $
mit $alpha = 1\/2$ und $z = 4 x^3$:
$ sqrt(1 + 4 x^3) = sum_(k=0)^oo binom(1\/2, k) (4 x^3)^k = sum_(k=0)^oo binom(1\/2, k) 4^k x^(3k). $
Es kommen nur $x^0, x^3, x^6, dots$ vor. $x^6$ entsteht für $3k = 6$, also $k = 2$:
$ binom(1\/2, 2) = (1/2 (1/2 - 1))/(2!) = (1/2 dot (-1/2))/2 = -1/8 $
$ a_6 = -1/8 dot 4^2 = -2. $

#fehler[Die Formel $binom(n, k) = n!\/(k!(n-k)!)$ gilt nur für natürliche $n$. Für $alpha = 1\/2$ gibt es kein $alpha!$; man nimmt die Produktformel $alpha(alpha - 1) dots.c (alpha - k + 1)\/k!$. Und die Binomialreihe ist eine Reihe für $(1 + z)^alpha$ mit $|z| < 1$, nicht für ein beliebiges $(a + b)^n$.]

*(b) Konvergenzradius von* $display(sum_(k=0)^oo (k^3 (-1)^(k+3) (4x)^k)/(5^(k+1)))$. _Was bleibt von $(4x)^k$, wenn wir $x^k$ ausklammern?_ $(4x)^k = 4^k x^k$, also
$ a_k = (k^3 (-1)^(k+3) 4^k)/(5^(k+1)), wide a_(k+1) = ((k+1)^3 (-1)^(k+4) 4^(k+1))/(5^(k+2)). $
Den zweiten Bruch umdrehen, das Minus verschwindet im Betrag:
$ rho = lim_(k -> oo) |a_k/a_(k+1)| = lim_(k -> oo) (k/(k+1))^3 dot 4^k/4^(k+1) dot 5^(k+2)/5^(k+1) = lim_(k -> oo) (k/(k+1))^3 dot 5/4 = 5/4. $
Für $|x| < 5\/4$ konvergiert die Reihe, für $|x| > 5\/4$ divergiert sie.

=== STACK 1: Asymptote (8 Punkte)

#grid(columns: (1fr, 5.0cm), column-gutter: 12pt, align: horizon,
  [
    Gesucht ist ein Polynom $g$, das für $x -> oo$ Asymptote von $f(x) = (2x^2 + 9x + 17)\/(x + 1)$ ist, also $f(x) - g(x) -> 0$.

    _Wie teilen wir durch den Nenner?_ Mit $u = x + 1$, also $x = u - 1$:
    $ 2x^2 + 9x + 17 = 2(u - 1)^2 + 9(u - 1) + 17 $
    $ = 2u^2 - 4u + 2 + 9u - 9 + 17 = 2u^2 + 5u + 10 $
  ],
  image("figs/w14_asym.svg", width: 100%))
$ f(x) = (2u^2 + 5u + 10)/u = 2u + 5 + 10/u = 2(x + 1) + 5 + 10/(x + 1) $
$ f(x) - (2x + 7) = 10/(x + 1) -> 0 quad (x -> oo) quad => quad g(x) = 2x + 7. $
(Polynomdivision gibt dasselbe: $2x^2 + 9x + 17 = (2x + 7)(x + 1) + 10$.)

=== STACK 2: Logarithmus (8 Punkte)

$f(x) = -ln(-x^2 + 7x\/2 - 3\/2)$. (a) Grösstmöglicher Definitionsbereich, (b) globale Minimalstelle.

*(a)* _Was darf im Logarithmus stehen?_ Nur Positives. Mit $q(x) = -x^2 + 7/2 x - 3/2$:
$ q(x) = -(x - 3)(x - 1/2) > 0. $
Die nach unten geöffnete Parabel liegt zwischen ihren Nullstellen über der Achse: $D(f) = (1\/2, 3)$.

*(b)* _Wo ist $f$ am kleinsten?_ $-ln$ ist fallend, also ist $f$ dort am kleinsten, wo $q$ am grössten ist:
$ q'(x) = -2x + 7/2, wide f'(x) = -(q'(x))/(q(x)) = (2x - 7\/2)/(q(x)). $
Der Nenner ist positiv, der Zähler wechselt bei $x_0$ von Minus zu Plus. $f$ fällt zuerst und steigt danach:
$ 2 x_0 - 7/2 = 0 quad => quad x_0 = 7/4. $

=== STACK 3: Nullstellen eines Polynoms (8 Punkte)

$P$ hat Grad $10$, reelle Koeffizienten und $P(3 - i) = P(3 + i) = P(i) = P(1) = 0$.

_Welche Nullstelle fehlt in der Liste?_ Bei reellen Koeffizienten gehört zu jeder nicht reellen Nullstelle die konjugierte, gleich oft: $P(i) = 0 => P(-i) = 0$. Sicher sind also ${3 - i, 3 + i, i, -i, 1}$.

- *(a) Möglichst viele reelle Nullstellen.* Vier der zehn Plätze sind für die beiden Paare reserviert, die $1$ ist reell. Alle übrigen dürfen reell sein: $10 - 4 = 6$.
- *(b) Maximale Vielfachheit von $i$.* $3 - i$, $3 + i$ und $1$ brauchen drei Plätze. $i$ und $-i$ kommen je $m$-mal vor: $2m + 3 <= 10 => m <= 7\/2$, also $m_max = 3$.
- *(c) Möglichst viele nicht reelle Nullstellen.* Die $1$ ist reell. Auf die übrigen neun Plätze passen höchstens vier Paare: $4 dot 2 = 8$.

=== STACK 4: Rotationsvolumen (8 Punkte)

#grid(columns: (1fr, 5.4cm), column-gutter: 12pt, align: horizon,
  [
    $f(x) = sin^2 x + sin x$. (a) Kleinstes $t > pi$ mit $f(t) = 0$. (b) Volumen, wenn die Fläche zwischen Graph und $x$-Achse auf $[pi, t]$ um die $x$-Achse rotiert.

    *(a)* $sin t (1 + sin t) = 0$. Nach $pi$ ist der erste Treffer von $sin t = 0$ bei $2 pi$, von $sin t = -1$ bei $3pi\/2$. Der kleinere gewinnt: $t = 3 pi\/2$.
  ],
  image("figs/w14_vol.svg", width: 100%))
*(b)* _Wie gross ist der Radius einer Scheibe?_ $|f(x)|$; beim Quadrieren fällt der Betrag weg:
$ V = pi integral_pi^(3pi\/2) (sin^2 x + sin x)^2 dif x = pi integral_pi^(3pi\/2) (sin^4 x + 2 sin^3 x + sin^2 x) dif x. $
Auf Intervallen zwischen Vielfachen von $pi\/2$ gilt die Reduktionsformel (der Randterm $-sin^(n-1) x cos x \/ n$ verschwindet dort):
$ integral_(a pi\/2)^(b pi\/2) sin^n x dif x = (n - 1)/n integral_(a pi\/2)^(b pi\/2) sin^(n-2) x dif x quad (a, b in ZZ, n >= 2). $
$ I_2 = integral_pi^(3pi\/2) sin^2 x dif x = 1/2 [x]_pi^(3pi\/2) = pi/4 $
$ I_3 = integral_pi^(3pi\/2) sin^3 x dif x = 2/3 integral_pi^(3pi\/2) sin x dif x = 2/3 [-cos x]_pi^(3pi\/2) = 2/3 (0 - 1) = -2/3 $
$ I_4 = integral_pi^(3pi\/2) sin^4 x dif x = 3/4 I_2 = (3 pi)/16 $
$ V = pi (I_4 + 2 I_3 + I_2) = pi ((3pi)/16 - 4/3 + pi/4) = (7 pi^2)/16 - (4 pi)/3 approx 0.13. $
$I_3$ ist negativ, weil $sin x < 0$ auf $(pi, 3pi\/2)$. Das Volumen selbst ist positiv, weil der Integrand $f^2 >= 0$ ist. #sym.checkmark

=== STACK 5: Stammfunktion und uneigentliches Integral (8 Punkte)

*(a)* _Was steht im Exponenten?_ Leitet man $-x^2$ ab, taucht der Faktor $x$ auf. $u = -x^2$, $dif u = -2x dif x$, also $x dif x = -1/2 dif u$:
$ integral x e^(-x^2) dif x = -1/2 integral e^u dif u = -1/2 e^(-x^2) + C. $
Probe: $(-1/2 e^(-x^2))' = -1/2 e^(-x^2) (-2x) = x e^(-x^2)$. #sym.checkmark

*(b)* _Welches Vorzeichen erwarten wir?_ Für $x < 0$ ist $x e^(-x^2) < 0$, das Resultat muss negativ sein.
$ integral_(-oo)^0 x e^(-x^2) dif x = lim_(a -> -oo) [-1/2 e^(-x^2)]_a^0 = lim_(a -> -oo) (-1/2 + 1/2 e^(-a^2)) = -1/2. $

=== Single Choice 6–15 (je 4 Punkte)

*6. Folge $a_n = n^2\/(n^3 + 2026)$, $n >= 0$.* Antwort *B: beschränkt*. Für $n = 0$ ist $a_0 = 0$. Für $n >= 1$ wird der Bruch grösser, wenn man die $2026$ weglässt:
$ 0 <= a_n = n^2/(n^3 + 2026) <= n^2/n^3 = 1/n <= 1. $
Sie ist nicht rekursiv, nicht divergent ($a_n -> 0$) und nicht monoton (sie wächst zuerst, bis $n approx 16$, und fällt dann).

#grid(columns: (1fr, 5.2cm), column-gutter: 12pt, align: horizon,
  [
    *7. Wie oft ist $sin x = g(x)$, wenn $g$ stetig ist und $g(x) -> 0$?* Antwort *C: unendlich oft*. Ab einem $x$ liegt $g$ zwischen $-1$ und $1$. Für $h(x) = sin x - g(x)$ ist dann $h > 0$, wo $sin x = 1$, und $h < 0$, wo $sin x = -1$. Nach dem Zwischenwertsatz hat $h$ dazwischen eine Nullstelle, und das bei jeder weiteren Welle.
  ],
  image("figs/w14_sing.svg", width: 100%))

*8. Definitionsbereich von $g(x) = 1/4 f(1/3 (x - 1/2)) + 2026$, $f: RR without ZZ -> RR$.* Antwort *A: $7\/2 in.not D(g)$*. Es gilt $D(f compose h) = {x in D(h) | h(x) in D(f)}$; ganze Zahlen dürfen nicht in $f$. Mit $h(x) = 1/3 (x - 1/2)$:
$ h(3/2) = 1/3, quad h(5/2) = 2/3, quad h(7/2) = 1, quad h(9/2) = 4/3. $
Nur bei $7\/2$ ist die Eingabe ganz.

*9. $f(x) = e^(sqrt(x))$, $g(x) = x$ für $x -> oo$.* Antwort *A: $g = o(f)$*. Mit $t = sqrt(x)$, $x = t^2$ und zweimal l'Hôpital ($oo\/oo$):
$ lim_(x -> oo) f(x)/g(x) = lim_(t -> oo) e^t/t^2 = lim_(t -> oo) e^t/(2t) = lim_(t -> oo) e^t/2 = oo quad => quad lim_(x -> oo) g(x)/f(x) = 0. $

*10. Kurve um den Faktor $2$ strecken: Wie ändert sich die Krümmung?* Antwort *A: Faktor $1\/2$*. Der Krümmungskreis wird mitgestreckt, $tilde(R) = 2R$, also $tilde(k) = 1\/(2R) = k\/2$. In der Formel verdoppelt sich jede Ableitung: oben Faktor $2 dot 2 = 4$, unten $(2^2)^(3\/2) = 8$, zusammen $4\/8 = 1\/2$.

#grid(columns: (1fr, 4.4cm), column-gutter: 12pt, align: horizon,
  [
    *11. $M_1 = {|z - 2| = sqrt(2)}$, $M_2 = {|z - 2i| = sqrt(2)}$: Wie viele gemeinsame Punkte?* Antwort *A: einer*. Beide sind Kreise mit Radius $sqrt(2)$ um $2$ und $2i$. Abstand der Zentren:
    $ d = |2 - 2i| = sqrt(2^2 + 2^2) = 2 sqrt(2) = r_1 + r_2. $
    Die Kreise berühren sich, bei gleichen Radien genau in der Mitte: $z = (2 + 2i)\/2 = 1 + i$.
  ],
  image("figs/w14_kreise.svg", width: 100%))

*12. $f - g$ ist konstant ($f = F'$, $g = G'$). Was ist $F - G$?* Antwort *C: eine lineare Funktion*. Mit $H = F - G$ ist $H' = f - g = c$, also $H(x) = c x + d$. Das ist weder sicher konstant ($c != 0$ möglich) noch sicher proportional zu $x$ ($d != 0$ möglich), Beispiel $H(x) = 2x + 3$.

*13. Zweimal partiell integrieren bei $I = integral ln x dot e^x dif x$.* Antwort *C: $I = I$*. Nach dem ersten Schritt $I = e^x ln x - J$ mit $J = integral 1/x e^x dif x$. Im zweiten Schritt $u = e^x$, $v' = 1\/x$, also $v = ln x$:
$ J = e^x ln x - integral e^x ln x dif x = e^x ln x - I quad => quad I = e^x ln x - (e^x ln x - I) = I. $
Der zweite Schritt macht den ersten genau rückgängig. (Das Integral hat übrigens keine elementare Stammfunktion.)

#grid(columns: (1fr, 4.0cm), column-gutter: 12pt, align: horizon,
  [
    *14. Flächenträgheitsmoment der Fläche unter $arcsin x$, $x in [0, 1]$, bezüglich der $y$-Achse.* Antwort *C: $integral_0^1 x^2 arcsin x dif x$*. Ein senkrechter Streifen ist $arcsin x$ hoch und $dif x$ breit, sein Abstand zur $y$-Achse ist $x$: $dif A = arcsin(x) dif x$, $J_y = integral x^2 dif A$.

    Vorsicht vor A: $integral_0^(pi\/2) y^2 (1 - sin y) dif y$ ist das Moment bezüglich der $x$-Achse (waagrechte Streifen von $x = sin y$ bis $x = 1$).
  ],
  image("figs/w14_arcsin.svg", width: 100%))

*15. $sum a_k x^k$ mit $rho = 2$ und $sum b_k (x - 3)^k$ mit $rho = 4$: Wo konvergiert die Summe sicher?* Antwort *D: $[0, 2)$*.
$ |x| < 2 => -2 < x < 2, wide |x - 3| < 4 => -1 < x < 7, wide (-2, 2) inter (-1, 7) = (-1, 2). $
#align(center, image("figs/w14_intervalle.svg", width: 62%))
A enthält $2$, C enthält $-1$: Über diese Randpunkte wissen wir nichts. B reicht links über $-1$ hinaus. Nur D liegt ganz im gemeinsamen offenen Bereich.

== Tipps für die Lern- und Prüfungsphase

#grid(columns: (1fr, 1fr), column-gutter: 14pt,
  [
    *Lernphase*
    - Lernphase bis zur letzten Prüfung planen, mit Pufferzeit.
    - Ablenkungen minimieren, besonders Social Media.
    - Lernpartner oder Lerngruppe suchen und sich gegenseitig motivieren.
    - Mindestens einen freien Tag pro Woche.
    - Genug Schlaf (mindestens 8 h).
    - Sich für *eine* Zusammenfassung entscheiden und mit ihr vertraut werden (das Resümee am Ende dieses Skripts).
    - Alte Prüfungen lösen, aus den Fehlern lernen und die Aufgaben danach nochmals selbständig lösen.
    - Echte Prüfungsbedingungen simulieren, mit den zugelassenen Hilfsmitteln und auf Zeit.
  ],
  [
    *Vor und während der Prüfung*
    - Prüfungsort, Prüfungszeit und Hilfsmittel früh klären.
    - Unnötigen Stress direkt vorher vermeiden; Sitzplatz bewusst wählen.
    - Zuerst einen Überblick über alle Aufgaben verschaffen, mit den sicheren beginnen.
    - Die Zeit im Auge behalten. Wer nicht weiterkommt, markiert die Aufgabe und kommt später zurück.

    *Vor der Abgabe*
    - Bei der Substitution beide Grenzen angepasst?
    - Bei Flächen auf die Vorzeichen geachtet?
    - Bei Single Choice auf «immer», «genau», «mindestens», «sicher» geachtet?

    *Danach:* erholen, keine endlosen Diskussionen über Lösungen, abhaken und auf die nächste Prüfung konzentrieren.
  ])

#merke[Die Prüfungsphase ist kein Sprint, sondern ein Marathon. Man muss nicht jeden Tag perfekt sein. Konsequent bleiben, auf sich achten und sich gegenseitig unterstützen.]

== Wo man das im Alltag und im Beruf braucht

#alltag[*Wahrscheinlichkeiten als Flächen.* Wie gross ist die Chance, dass eine Maschine ein Teil produziert, das mehr als $0.1$ mm zu gross ist? Dafür integriert man die Dichtefunktion der Normalverteilung von $0.1$ bis unendlich. Die Fläche unter der Glockenkurve zwischen $mu - sigma$ und $mu + sigma$ beträgt $68 %$, zwischen $mu plus.minus 2 sigma$ sind es $95 %$, zwischen $mu plus.minus 3 sigma$ $99.7 %$. Qualitätssicherung («Six Sigma»), Versicherungen, Wetterprognosen und jede Umfrage mit «Fehlermarge» beruhen darauf. Ein bestimmtes Integral ist hier buchstäblich eine Wahrscheinlichkeit.]

#aufgaben()

#aufg[Uneigentliche Integrale][
  Konvergent oder divergent? Berechne gegebenenfalls den Wert. (a) $display(integral_0^oo x e^(-x) dif x)$, (b) $display(integral_0^4 1/sqrt(4 - x) dif x)$, (c) $display(integral_2^oo 1/(x ln x) dif x)$.
][
  (a) Partiell: $integral_0^R x e^(-x) dif x = [-x e^(-x)]_0^R + integral_0^R e^(-x) dif x = -R e^(-R) + 1 - e^(-R) -> 1$. Konvergent, Wert $1$.

  (b) Pol bei $x = 4$. $integral_0^epsilon (4 - x)^(-1\/2) dif x = [-2 sqrt(4 - x)]_0^epsilon = -2 sqrt(4 - epsilon) + 4 -> 4$. Konvergent, Wert $4$.

  (c) Substitution $u = ln x$: $integral dif u \/ u = ln|u|$. Also $integral_2^R = ln(ln R) - ln(ln 2) -> oo$. Divergent, wenn auch extrem langsam.
]

#aufg[Gabriels Horn (im Stil von Serie 14, Aufgabe 4)][
  Der Graph von $r(x) = 1\/x$, $x >= 1$, rotiert um die $x$-Achse. Zeige: Das Volumen ist endlich, die Oberfläche unendlich.
][
  *Volumen* (Scheiben, Radius im Quadrat):
  $ V = pi integral_1^oo 1/x^2 dif x = pi lim_(R -> oo) [-1/x]_1^R = pi lim_(R -> oo) (1 - 1/R) = pi. $
  *Oberfläche* (Mantelstreifen, $dif s = sqrt(1 + r'^2) dif x$, $r' = -1\/x^2$):
  $ O = 2 pi integral_1^oo 1/x sqrt(1 + 1/x^4) dif x >= 2 pi integral_1^oo 1/x dif x = oo, $
  denn $sqrt(1 + 1\/x^4) >= 1$. Nach dem Vergleichskriterium divergiert $O$. Man könnte das Horn also mit $pi$ Litern Farbe füllen, aber seine Innenwand nie ganz anstreichen.
]

#aufg[Drei uneigentliche Integrale (im Stil von Serie 14, Aufgabe 3)][
  (a) $display(integral_0^oo sin x dif x)$, (b) $display(integral_0^oo e^x/(1 + e^(2x)) dif x)$, (c) $display(integral_0^1 (ln x)/sqrt(x) dif x)$.
][
  (a) Mit endlicher oberer Grenze $B$: $integral_0^B sin x dif x = 1 - cos B$. Für $B = 2 pi n$ ist das $0$, für $B = (2n + 1) pi$ ist es $2$. Zwei Folgen von $B$-Werten, beide gegen $oo$, liefern verschiedene Grenzwerte: Der Grenzwert existiert nicht, das Integral *divergiert* (es pendelt, statt unendlich zu werden).

  (b) $u = e^x$, $dif u = e^x dif x$; die untere Grenze $0$ wird zu $u = 1$, die obere bleibt $oo$:
  $ integral_1^oo 1/(1 + u^2) dif u = lim_(R -> oo) [arctan u]_1^R = pi/2 - pi/4 = pi/4. $
  (c) Bei $0$ ist der Integrand unbeschränkt; wir beginnen bei $epsilon > 0$. Mit $u = sqrt(x)$, $x = u^2$, $dif x = 2u dif u$, $ln x = 2 ln u$, untere Grenze $sqrt(epsilon)$:
  $ integral_epsilon^1 (ln x)/sqrt(x) dif x = integral_(sqrt(epsilon))^1 (2 ln u)/u dot 2 u dif u = 4 integral_(sqrt(epsilon))^1 ln u dif u = 4 [u ln u - u]_(sqrt(epsilon))^1. $
  Partiell integriert ist $integral ln u dif u = u ln u - u$. Wegen $u ln u -> 0$ für $u -> 0^+$:
  $ integral_0^1 (ln x)/sqrt(x) dif x = 4 (-1 - 0) = -4. $
]

#aufg[Rotierende Quadratplatte (im Stil von Serie 14, Aufgabe 1)][
  Eine homogene Quadratplatte (Seite $s$, Flächendichte $sigma$) dreht sich mit Winkelgeschwindigkeit $omega$ um eine Diagonale. Berechne das Trägheitsmoment und die Rotationsenergie.
][
  *Streifen parallel zur Achse.* Die halbe Diagonale ist $d = s\/sqrt(2)$. Ein Streifen im Abstand $r$ von der Achse ($0 <= r <= d$) hat die Länge $2(d - r)$: Bei $r = 0$ ist er die ganze Diagonale, bei $r = d$ schrumpft er auf null. Masse $dif m = sigma dot 2 (d - r) dif r$, Beitrag $dif Theta = r^2 dif m$.

  *Beide Plattenhälften* (Symmetrie, Faktor $2$):
  $ Theta = 2 integral_0^d r^2 sigma dot 2 (d - r) dif r = 4 sigma [d r^3/3 - r^4/4]_0^d = 4 sigma d^4/12 = (sigma d^4)/3. $
  Mit $d^4 = s^4\/4$ und der Masse $m = sigma s^2$:
  $ Theta = (sigma s^4)/12 = (m s^2)/12, wide T = 1/2 Theta omega^2 = (sigma s^4 omega^2)/24. $
]

#aufg[Zwiebelförmiger Körper (im Stil von Serie 14, Aufgabe 2)][
  Der Bogen $(x, y) = (cos t, sin 2t)$, $0 <= t <= pi\/2$, rotiert um die $x$-Achse. Der Körper ist homogen mit Dichte $rho$. Berechne sein Trägheitsmoment bezüglich der $x$-Achse.
][
  *Radius als Funktion von $x$.* $sin 2t = 2 sin t cos t$ und $x = cos t$; auf diesem Bogen ist $sin t >= 0$, also $sin t = sqrt(1 - x^2)$:
  $ r(x) = 2 x sqrt(1 - x^2), wide 0 <= x <= 1. $
  *Dünne Scheibe.* Masse $dif m = rho pi r^2 dif x$, Trägheitsmoment einer Kreisscheibe $dif Theta = 1/2 r^2 dif m$. Darin steckt nochmals ein $r^2$:
  $ dif Theta = (rho pi)/2 r^4 dif x = (rho pi)/2 dot 16 x^4 (1 - x^2)^2 dif x. $
  $ Theta = 8 rho pi integral_0^1 (x^4 - 2 x^6 + x^8) dif x = 8 rho pi (1/5 - 2/7 + 1/9) = 8 rho pi dot 8/315 = (64 rho pi)/315. $
]

#kurz[
  - Uneigentlich: erst mit endlicher Grenze rechnen, dann den Grenzwert bilden. Polstelle im Inneren: aufteilen, beide Teile einzeln.
  - $integral_1^oo x^(-p) dif x$ konvergiert für $p > 1$, $integral_0^1 x^(-p) dif x$ für $p < 1$. Vergleichskriterium.
  - In der Prüfung: Grenzen bei Substitution anpassen, Vorzeichen bei Flächen, bei Single Choice auf «immer», «genau», «mindestens», «sicher» achten.
]
