#import "ueb.typ": *
#uebw(11, [Flächen, Bogenlänge, Potenzreihen], [Fläche zwischen Kurven und in Polarkoordinaten, Bogenlänge, Konvergenzkriterien, Konvergenzradius.],
ex([Konvergiert es?], [
  #ta(
    [Untersuche auf Konvergenz und nenne das Kriterium: #dm[$quad display(sum_(n=1)^oo n^2/2^n)$], #dm[$quad display(sum_(n=1)^oo 1/n^(3\/2))$], #dm[$quad display(sum_(n=1)^oo (-1)^n/sqrt(n))$], #dm[$quad display(sum_(n=1)^oo n/(2n + 1))$].],
    [Eine Potenzreihe $sum a_n x^n$ konvergiert für $x = -3$ und divergiert für $x = 5$. Was weiss man über $x = 2$, $x = 3$, $x = 4$ und $x = -6$?],
    [Bei der Berechnung einer Polarfläche mit $1/2 integral r^2 dif phi$ kommt der Faktor $1/2$ vor. Woher kommt er?],
  )
], [
  #te[a]
  - $sum n^2\/2^n$: *Quotientenkriterium.* #dm[#dm[$display((n+1)^2/2^(n+1) dot 2^n/n^2 = 1/2 (1 + 1/n)^2 -> 1/2 < 1)$]]. Konvergent.
  - $sum 1\/n^(3\/2)$: *Vergleichsreihe* $sum 1\/n^p$ mit $p = 3/2 > 1$. Konvergent. (Das Quotientenkriterium liefert hier $1$ und sagt nichts.)
  - $sum (-1)^n\/sqrt(n)$: *Leibniz.* $1\/sqrt(n)$ fällt monoton gegen $0$. Konvergent, aber nicht absolut, denn $sum 1\/n^(1\/2)$ divergiert ($p = 1/2 <= 1$).
  - $sum n\/(2n + 1)$: Die Glieder gehen gegen $1/2$, nicht gegen $0$. *Divergent.* Dieser Test kommt immer zuerst.

  #te[b] Aus der Konvergenz bei $-3$ folgt $rho >= 3$, aus der Divergenz bei $5$ folgt $rho <= 5$.
  - $x = 2$: $|x| < 3 <= rho$, also *absolut konvergent*.
  - $x = -6$: $|x| > 5 >= rho$, also *divergent*.
  - $x = 4$: *unbekannt*, liegt zwischen $3$ und $5$.
  - $x = 3$: auch *unbekannt*! Falls $rho = 3$ ist, liegt $x = 3$ auf dem Rand, und dort kann sich die Reihe anders verhalten als bei $-3$. Beispiel: $sum x^n\/(n 3^n)$ konvergiert bei $-3$ und divergiert bei $3$. (Diese Reihe divergiert auch bei $5$.)

  #te[c] Ein kleiner Sektor mit Winkel $dif phi$ ist fast ein Dreieck mit Höhe $r$ und Grundseite $r dif phi$. Dessen Fläche ist $1/2 dot r dot r dif phi$.
  #falle[In b) bei $x = 3$ «konvergent, weil $|3| = |-3|$» antworten. Symmetrie gibt es nur im *Innern* des Konvergenzbereichs, nicht am Rand.]
]),
ex([Fläche und Länge], [
  #ta(
    [Berechne den Inhalt der Fläche zwischen $y = x^2$ und $y = 2x + 3$.],
    [Berechne die Länge der Kurve $y = 2/3 x^(3\/2)$ für $0 <= x <= 3$.],
  )
], [
  #te[a] *Schnittpunkte:*
  $ x^2 = 2x + 3 quad <=> quad (x - 3)(x + 1) = 0 quad <=> quad x = -1 "oder" x = 3. $
  *Welche Kurve liegt oben?* Bei $x = 0$: Gerade $3$, Parabel $0$. Also Gerade minus Parabel:
  $ A &= integral_(-1)^3 (2x + 3 - x^2) dif x \
    &= [x^2 + 3x - x^3/3]_(-1)^3 \
    &= (9 + 9 - 9) - (1 - 3 + 1/3) \
    &= 9 + 5/3 = 32/3. $
  #te[b] $y' = 2/3 dot 3/2 x^(1\/2) = sqrt(x)$, also
  $ L &= integral_0^3 sqrt(1 + y'^2) dif x = integral_0^3 sqrt(1 + x) dif x \
    &= [2/3 (1 + x)^(3\/2)]_0^3 = 2/3 (8 - 1) = 14/3 approx 4.67. $
  *Kontrolle:* Die Sehne von $(0, 0)$ nach $(3, 2 sqrt(3))$ hat die Länge $sqrt(9 + 12) approx 4.58$. Der Bogen ist etwas länger. #sym.checkmark
  #mit[Bei der Bogenlänge mit der Sehne vergleichen: Der Bogen muss etwas länger sein. Das kostet zehn Sekunden.]
]),
ex([Konvergenzbereiche mit Rand], [
  Bestimme den Konvergenzradius $rho$. Untersuche bei a) und c) auch die Randpunkte und gib bei c) die Summe an.
  #grid(columns: (1fr, 1fr, 1fr),
    [a) #dm[#dm[$display(sum_(n=1)^oo (x - 2)^n/(n dot 3^n))$]]], [b) #dm[#dm[$display(sum_(n=1)^oo n!/n^n x^n)$]]], [c) #dm[#dm[$display(sum_(n=0)^oo x^(2n)/4^n)$]]])
], [
  #te[a] Zentrum $x_0 = 2$, $a_n = 1\/(n 3^n)$:
  $ rho = lim_(n -> oo) abs(a_n/a_(n+1)) = lim_(n -> oo) ((n + 1) 3^(n+1))/(n 3^n) = 3. $
  Die Reihe konvergiert für $-1 < x < 5$. Rand:
  - $x = 5$: $sum 3^n\/(n 3^n) = sum 1\/n$, harmonische Reihe, *divergent*.
  - $x = -1$: $sum (-3)^n\/(n 3^n) = sum (-1)^n\/n$, *konvergent* (Leibniz).
  Konvergenzbereich: $[-1, 5)$.

  #te[b]
  $ rho = lim_(n -> oo) (n!)/n^n dot (n + 1)^(n+1)/((n + 1)!) = lim_(n -> oo) (n + 1)^n/n^n = lim_(n -> oo) (1 + 1/n)^n = e. $
  Gekürzt wurde $(n+1)! = (n + 1) dot n!$ und $(n + 1)^(n + 1) = (n + 1)(n + 1)^n$.

  #te[c] Es kommen nur gerade Potenzen vor. Das ist eine geometrische Reihe mit $q = x^2\/4$. Sie konvergiert genau für
  $ x^2/4 < 1 quad <=> quad |x| < 2, quad "also" rho = 2. $
  Am Rand $x = plus.minus 2$ ist $q = 1$, *divergent*. Summe für $|x| < 2$:
  $ sum_(n=0)^oo (x^2/4)^n = 1/(1 - x^2\/4) = 4/(4 - x^2). $
  #falle[In c) $a_n = 1\/4^n$ in die Formel einsetzen und $rho = 4$ erhalten. Das ist der Radius für die Variable $x^2$. Für $x$ muss man noch die Wurzel ziehen.]
]),
ex([Herzkurve], [
  Gegeben ist die Kardioide $r = 1 + cos phi$, $phi in [0, 2 pi]$.
  #ta(
    [Berechne den Flächeninhalt, den sie einschliesst.],
    [Berechne den Inhalt der Fläche, die *innerhalb* der Kardioide, aber *ausserhalb* des Einheitskreises liegt.],
    [Berechne ihre Länge.],
  )
], fig: "ue_w11", fw: 5cm, [
  #te[a]
  $ A &= 1/2 integral_0^(2 pi) (1 + cos phi)^2 dif phi \
    &= 1/2 integral_0^(2 pi) (1 + 2 cos phi + cos^2 phi) dif phi \
    &= 1/2 (2 pi + 0 + pi) = (3 pi)/2. $
  Dabei ist $integral_0^(2 pi) cos^2 phi dif phi = pi$ (Mittelwert $1/2$ mal Länge $2 pi$).

  #te[b] Die Kurven schneiden sich, wo $1 + cos phi = 1$ ist, also bei $phi = plus.minus pi/2$. Dazwischen ist $cos phi > 0$, die Kardioide liegt aussen. Äusseres $r^2$ minus inneres $r^2$:
  $ A_b &= 1/2 integral_(-pi\/2)^(pi\/2) [(1 + cos phi)^2 - 1^2] dif phi \
    &= 1/2 integral_(-pi\/2)^(pi\/2) (2 cos phi + cos^2 phi) dif phi \
    &= 1/2 (4 + pi/2) = 2 + pi/4 approx 2.79. $
  #te[c] Mit $r' = -sin phi$:
  $ r^2 + r'^2 = 1 + 2 cos phi + cos^2 phi + sin^2 phi = 2 + 2 cos phi = 4 cos^2 (phi/2). $
  Die Wurzel daraus ist $2 abs(cos(phi\/2))$. Wegen der Symmetrie reicht es, die obere Hälfte zu verdoppeln, dort ist $cos(phi\/2) >= 0$:
  $ L = 2 integral_0^pi 2 cos(phi/2) dif phi = 2 [4 sin(phi/2)]_0^pi = 8. $
  #falle[In c) den Betrag vergessen und von $0$ bis $2 pi$ integrieren: $integral_0^(2 pi) 2 cos(phi\/2) dif phi = 0$. Eine Länge $0$ kann nicht stimmen. In b) $(r_a - r_i)^2$ statt $r_a^2 - r_i^2$ rechnen.]
]),
ex([Wie oft würfeln bis zur Sechs?], [
  #ta(
    [Leite aus der geometrischen Reihe #dm[#dm[$display(sum_(n=1)^oo n x^n = x/(1 - x)^2)$]] her. Für welche $x$ gilt das?],
    [Zeige #dm[#dm[$display(sum_(n=1)^oo n^2 x^n = (x(1 + x))/(1 - x)^3)$]].],
    [Berechne #dm[#dm[$display(sum_(n=1)^oo n^2/2^n)$]] und #dm[#dm[$display(sum_(n=1)^oo 1/(n dot 2^n))$]].],
    [Die Wahrscheinlichkeit, dass beim Würfeln die erste Sechs genau im $n$-ten Wurf kommt, ist $(5/6)^(n-1) dot 1/6$. Wie viele Würfe braucht man im Durchschnitt?],
  )
  #tipp[Potenzreihen darf man im Innern des Konvergenzbereichs gliedweise ableiten und integrieren.]
], [
  #te[a] Für $|x| < 1$ gliedweise ableiten:
  $ sum_(n=0)^oo x^n &= 1/(1 - x) quad | dif/(dif x) \
    sum_(n=1)^oo n x^(n-1) &= 1/(1 - x)^2 quad | dot x \
    sum_(n=1)^oo n x^n &= x/(1 - x)^2. $
  Der Konvergenzradius bleibt beim Ableiten gleich, es gilt also für $|x| < 1$.

  #te[b] Dasselbe nochmals (ableiten, dann mit $x$ multiplizieren):
  $ sum_(n=1)^oo n^2 x^(n-1) &= ((1 - x)^2 + 2x(1 - x))/(1 - x)^4 \
    &= ((1 - x) + 2x)/(1 - x)^3 = (1 + x)/(1 - x)^3. $
  Mal $x$ gibt die Behauptung.

  #te[c] Erste Summe: b) mit $x = 1/2$:
  $ sum_(n=1)^oo n^2/2^n = (1/2 dot 3/2)/(1/2)^3 = (3\/4)/(1\/8) = 6. $
  Zweite Summe: Der Faktor $1\/n$ entsteht durch *Integrieren*. Für $|x| < 1$:
  $ sum_(n=1)^oo x^n/n = integral_0^x sum_(n=1)^oo t^(n-1) dif t = integral_0^x 1/(1 - t) dif t = -ln(1 - x). $
  Mit $x = 1/2$: #dm[#dm[$display(sum_(n=1)^oo 1/(n 2^n) = -ln(1/2) = ln 2)$]].

  #te[d] Durchschnitt $=$ Summe über (Anzahl mal Wahrscheinlichkeit). Mit $x = 5/6$ und der zweiten Zeile aus a):
  $ sum_(n=1)^oo n (5/6)^(n-1) dot 1/6 = 1/6 dot 1/(1 - 5/6)^2 = 1/6 dot 36 = 6. $
  Im Durchschnitt braucht man $6$ Würfe.
  #mit[Faktor $n$ vor $x^n$: ableiten. Faktor $1\/n$: integrieren. So führt man sehr viele Reihen auf die geometrische zurück.]
]),
)
