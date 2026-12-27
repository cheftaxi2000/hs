#import "ueb.typ": *
#uebw(6, [Komplexe Zahlen in Polarform], [Polarform, Eulerformel, Potenzieren, Wurzelziehen, komplexe Exponentialfunktion.],
ex([Komplexe Zahlen als Bewegung], [
  #ta(
    [Was macht die Multiplikation mit $i$ geometrisch mit einer Zahl $z$? Was die Multiplikation mit $1 + i$?],
    [Wo liegen $overline(z)$, $-z$ und $1\/z$, wenn $z = r e^(i phi)$?],
    [Stimmt $arg(x + i y) = arctan(y\/x)$ immer? Prüfe es an $z = -1 - i$.],
    [Richtig oder falsch? $|z dot w| = |z| dot |w|$, #h(0.6em) $|z + w| = |z| + |w|$, #h(0.6em) $z^2 = |z|^2$.],
    [Ist $e^z$ als Funktion auf $CC$ injektiv?],
  )
], [
  #te[a] $i = e^(i pi\/2)$: Der Betrag bleibt gleich, der Winkel wächst um $90°$. Das ist eine *Drehung um $90°$* gegen den Uhrzeigersinn. $1 + i = sqrt(2) e^(i pi\/4)$: *Drehung um $45°$ und Streckung mit $sqrt(2)$*.

  #te[b]
  - $overline(z) = r e^(-i phi)$: Spiegelung an der reellen Achse.
  - $-z = r e^(i(phi + pi))$: Spiegelung am Ursprung (Drehung um $180°$).
  - $1\/z = 1/r e^(-i phi)$: Winkel gespiegelt, Betrag umgekehrt. Liegt in derselben Richtung wie $overline(z)$, denn $1\/z = overline(z)\/|z|^2$.

  #te[c] *Nein.* $arctan(y\/x)$ liefert nur Winkel zwischen $-90°$ und $90°$. Für $z = -1 - i$ ergibt sich $arctan(1) = 45°$, die Zahl liegt aber im dritten Quadranten: Der richtige Winkel ist $225°$ (oder $-135°$). Für $x < 0$ muss man $pi$ addieren.

  #te[d] Die erste ist *richtig* (Beträge werden multipliziert). Die zweite ist *falsch*: $|1 + (-1)| = 0 != 2$. Es gilt nur die Dreiecksungleichung $|z + w| <= |z| + |w|$. Die dritte ist *falsch*: $i^2 = -1$, aber $|i|^2 = 1$. Richtig ist $z dot overline(z) = |z|^2$.

  #te[e] *Nein.* $e^(z + 2 pi i) = e^z dot e^(2 pi i) = e^z$. Die komplexe Exponentialfunktion ist periodisch mit Periode $2 pi i$. Deshalb hat $e^z = w$ unendlich viele Lösungen.
  #mit[Multiplizieren heisst drehen und strecken. Wer bei jeder Aufgabe zuerst eine Skizze macht, erkennt falsche Winkel sofort.]
]),
ex([Umrechnen und potenzieren], [
  Gegeben sind $z = -1 + sqrt(3) i$ und $w = 1 - i$.
  #ta(
    [Schreibe $z$ und $w$ in Exponentialform.],
    [Berechne $z dot w$ und $z\/w$ in Exponentialform.],
    [Berechne $z^10$ in der Form $x + i y$.],
  )
], [
  #te[a] $|z| = sqrt(1 + 3) = 2$. $z$ liegt im zweiten Quadranten, $cos phi = -1/2$, $sin phi = sqrt(3)/2$, also $phi = (2 pi)/3$. $|w| = sqrt(2)$, vierter Quadrant, $phi = -pi/4$:
  $ z = 2 e^(i 2 pi\/3), wide w = sqrt(2) e^(-i pi\/4). $
  #te[b] Beträge multiplizieren (dividieren), Winkel addieren (subtrahieren):
  $ z w &= 2 sqrt(2) thin e^(i (2 pi\/3 - pi\/4)) = 2 sqrt(2) thin e^(i 5 pi\/12), \
    z/w &= 2/sqrt(2) thin e^(i (2 pi\/3 + pi\/4)) = sqrt(2) thin e^(i 11 pi\/12). $
  #te[c]
  $ z^10 &= 2^10 e^(i 20 pi\/3) \
    &= 1024 e^(i (6 pi + 2 pi\/3)) \
    &= 1024 e^(i 2 pi\/3) \
    &= 1024 (-1/2 + sqrt(3)/2 i) = -512 + 512 sqrt(3) i. $
  #falle[Bei $20 pi\/3$ ein falsches Vielfaches abziehen. Man darf nur Vielfache von $2 pi$ streichen: $20 pi\/3 = 18 pi\/3 + 2 pi\/3$ und $18 pi\/3 = 6 pi$.]
]),
ex([Vierte Wurzeln und eine reelle Zerlegung], [
  #ta(
    [Bestimme alle Lösungen von $z^4 = -16$ und zeichne sie ein.],
    [Zerlege $x^4 + 16$ in zwei quadratische Faktoren mit reellen Koeffizienten.],
  )
], [
  #te[a] Rechte Seite in Exponentialform: $-16 = 16 e^(i pi)$. Betrag: $root(4, 16) = 2$. Winkel: $pi/4$, dann jeweils $(2 pi)/4 = pi/2$ weiter:
  $ z_k = 2 e^(i (pi\/4 + k pi\/2)), quad k = 0, 1, 2, 3. $
  Mit $cos pi/4 = sin pi/4 = sqrt(2)/2$:
  $ z_0 = sqrt(2) + sqrt(2) i, quad z_1 = -sqrt(2) + sqrt(2) i, quad z_2 = -sqrt(2) - sqrt(2) i, quad z_3 = sqrt(2) - sqrt(2) i. $
  #bild("ue_w06", 5.2cm)
  #te[b] #idea[Konjugierte Paare zusammenfassen: $(x - z)(x - overline(z)) = x^2 - 2 Re(z) x + |z|^2$ ist reell.]
  $z_0$ und $z_3$ sind konjugiert (Realteil $sqrt(2)$), $z_1$ und $z_2$ ebenfalls (Realteil $-sqrt(2)$), alle mit $|z|^2 = 4$:
  $ x^4 + 16 = (x^2 - 2 sqrt(2) x + 4)(x^2 + 2 sqrt(2) x + 4). $
  *Probe:* Mit der dritten binomischen Formel ist das $(x^2 + 4)^2 - 8 x^2 = x^4 + 8x^2 + 16 - 8x^2 = x^4 + 16$. #sym.checkmark
  #mit[$n$-te Wurzeln liegen immer auf einem Kreis und bilden ein regelmässiges $n$-Eck. Hat man eine, bekommt man die anderen durch Drehen um $2 pi\/n$.]
]),
ex([Gleichungen mit $overline(z)$ und $e^z$], [
  #ta(
    [Bestimme alle $z in CC$ mit $z^3 = overline(z)$.],
    [Bestimme alle $z in CC$ mit $e^(2z) = 1 - i$.],
    [Welche Punkte erfüllen $|z - 1| = |z + i|$? Beschreibe sie geometrisch und als Gleichung in $x$ und $y$.],
  )
], [
  #te[a] #idea[Zuerst nur die Beträge vergleichen. Das legt $r$ fest.]
  Mit $|overline(z)| = |z|$ folgt $|z|^3 = |z|$, also $|z| = 0$ oder $|z| = 1$.
  - $|z| = 0$: $z = 0$ ist eine Lösung.
  - $|z| = 1$: Dann ist $overline(z) = 1\/z$ (weil $z overline(z) = 1$). Die Gleichung wird zu $z^3 = 1\/z$, also $z^4 = 1$: $z in {1, i, -1, -i}$.
  Zusammen *fünf* Lösungen: $0, 1, -1, i, -i$. Probe mit $i$: $i^3 = -i = overline(i)$. #sym.checkmark

  Dass eine Gleichung mit $z^3$ fünf Lösungen hat, ist kein Widerspruch zum Fundamentalsatz: Wegen $overline(z)$ ist sie keine Polynomgleichung.

  #te[b] Rechte Seite in Exponentialform, *mit allen Winkeln*: $1 - i = sqrt(2) e^(i(-pi\/4 + 2 pi k))$ und $sqrt(2) = e^((ln 2)\/2)$. Exponenten vergleichen:
  $ 2z &= 1/2 ln 2 + i (-pi/4 + 2 pi k) \
    z &= 1/4 ln 2 + i (-pi/8 + pi k), quad k in ZZ. $
  Alle Lösungen liegen auf einer senkrechten Geraden im Abstand $pi$ voneinander.

  #te[c] $|z - 1|$ ist der Abstand zu $1$, $|z + i| = |z - (-i)|$ der Abstand zu $-i$. Gleiche Abstände hat man auf der *Mittelsenkrechten* der Strecke von $(1, 0)$ nach $(0, -1)$. Rechnerisch mit $z = x + i y$:
  $ (x - 1)^2 + y^2 &= x^2 + (y + 1)^2 \
    -2x + 1 &= 2y + 1 \
    y &= -x. $
  #falle[In b) nur eine Lösung angeben oder das $2 pi k$ erst nach dem Teilen durch $2$ ergänzen. Dann fehlt jede zweite Lösung.]
]),
ex([Kosinus-Summen und Drehstrom], [
  #ta(
    [Zeige für $x != 2 pi k$: #dm[#dm[$display(1 + cos x + cos 2x + dots + cos n x = (sin((n + 1)x/2) cos(n x\/2))/(sin(x\/2)))$]].],
    [Zeige: Die Summe aller $n$-ten Einheitswurzeln ist $0$ ($n >= 2$).],
    [In den drei Leitern eines Drehstromnetzes fliessen $I_1 = I cos(omega t)$, $I_2 = I cos(omega t - (2 pi)/3)$ und $I_3 = I cos(omega t - (4 pi)/3)$. Zeige ohne Additionstheoreme $I_1 + I_2 + I_3 = 0$.],
    [Berechne $cos 72°$ exakt.],
  )
  #tipp[$cos k x$ ist der Realteil von $(e^(i x))^k$. Für a) aus $1 - e^(i u)$ den Faktor $e^(i u\/2)$ ausklammern. Für d) die fünften Einheitswurzeln verwenden.]
], [
  #idea[Eine Summe von Kosinus ist mühsam, eine Summe von Potenzen von $e^(i x)$ ist eine geometrische Reihe. Also ins Komplexe, dort summieren, Realteil nehmen.]

  #te[a] Mit $q = e^(i x) != 1$:
  $ sum_(k=0)^n e^(i k x) = (1 - e^(i (n + 1) x))/(1 - e^(i x)). $
  Für jedes $u$ gilt $1 - e^(i u) = e^(i u\/2) (e^(-i u\/2) - e^(i u\/2)) = -2i thin e^(i u\/2) sin(u\/2)$. In Zähler ($u = (n + 1)x$) und Nenner ($u = x$) verwenden:
  $ sum_(k=0)^n e^(i k x) &= (-2i thin e^(i (n+1) x\/2) sin((n + 1)x\/2))/(-2i thin e^(i x\/2) sin(x\/2)) \
    &= e^(i n x\/2) dot (sin((n + 1)x\/2))/(sin(x\/2)). $
  Der Bruch ist reell. Der Realteil von $e^(i n x\/2)$ ist $cos(n x\/2)$. Das ist die Behauptung.

  #te[b] Die Einheitswurzeln sind $1, q, q^2, dots, q^(n-1)$ mit $q = e^(2 pi i\/n) != 1$ und $q^n = 1$:
  $ 1 + q + dots + q^(n - 1) = (1 - q^n)/(1 - q) = 0. $
  Anschaulich: Die Pfeile zu den Ecken eines regelmässigen $n$-Ecks heben sich auf.

  #te[c] Mit $q = e^(-2 pi i\/3)$, einer dritten Einheitswurzel:
  $ I_1 + I_2 + I_3 = Re(I e^(i omega t) (1 + q + q^2)) = Re(I e^(i omega t) dot 0) = 0. $
  Deshalb fliesst bei gleichmässiger Belastung im Neutralleiter kein Strom, und man kann ihn dünner bauen oder weglassen.

  #te[d] Realteil von b) für $n = 5$, mit $360°\/5 = 72°$:
  $ 1 + cos 72° + cos 144° + cos 216° + cos 288° = 0. $
  Wegen $cos 288° = cos 72°$ und $cos 216° = cos 144°$ ist $1 + 2 cos 72° + 2 cos 144° = 0$. Mit $c = cos 72°$ und $cos 144° = 2c^2 - 1$:
  $ 1 + 2c + 2(2c^2 - 1) &= 0 \
    4c^2 + 2c - 1 &= 0 \
    c &= (-2 plus.minus sqrt(4 + 16))/8 = (-1 plus.minus sqrt(5))/4. $
  Weil $cos 72° > 0$ ist: $cos 72° = (sqrt(5) - 1)/4 approx 0.309$.
  #mit[Schwingungen rechnet man komplex: Aus Trigonometrie wird Potenzrechnung. Genau so arbeitet man später in Elektrotechnik, Dynamik und Regelungstechnik.]
]),
)
