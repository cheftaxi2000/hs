#import "ueb.typ": *
#uebw(9, [Krümmung und Hauptsatz], [Tangente, Krümmung, Krümmungskreis, Evolute, bestimmtes Integral, Riemannsumme, Mittelwertsatz, Hauptsatz.],
ex([Integral und Krümmung verstehen], [
  #ta(
    [Jemand rechnet #dm[#dm[$display(integral_(-1)^1 1/x^2 dif x = [-1/x]_(-1)^1 = -1 - 1 = -2)$]]. Woran sieht man sofort, dass das falsch ist? Wo liegt der Fehler?],
    [Folgt aus #dm[#dm[$display(integral_a^b f(x) dif x = 0)$]], dass $f = 0$ auf $[a, b]$ ist?],
    [Berechne ohne Stammfunktion #dm[#dm[$display(integral_(-pi)^pi x^2 sin x dif x)$]].],
    [Was ist #dm[#dm[$display(dif/(dif x) integral_x^2 f(t) dif t)$]] für stetiges $f$?],
    [Zwei Strassenkurven haben die Krümmungen $k_1 = 0.01 thin "m"^(-1)$ und $k_2 = 0.05 thin "m"^(-1)$. Welche ist enger, und wie gross sind die Radien?],
  )
], [
  #te[a] $1\/x^2$ ist überall positiv, das Integral kann nicht negativ sein. Der Fehler: $1\/x^2$ ist bei $x = 0$ nicht definiert und unbeschränkt. Der Hauptsatz verlangt eine auf ganz $[-1, 1]$ stetige Funktion. (In Woche 14 siehst du: Dieses uneigentliche Integral divergiert.)

  #te[b] *Nein.* Positive und negative Teile können sich aufheben, zum Beispiel $integral_(-1)^1 x dif x = 0$. Ist zusätzlich $f >= 0$ und stetig, dann folgt $f = 0$.

  #te[c] $x^2$ ist gerade, $sin x$ ungerade, das Produkt also ungerade. Über ein symmetrisches Intervall heben sich die Teile auf: Das Integral ist $0$.

  #te[d] Grenzen vertauschen, dann Hauptsatz:
  $ dif/(dif x) integral_x^2 f(t) dif t = -dif/(dif x) integral_2^x f(t) dif t = -f(x). $
  Anschaulich: Wächst $x$, wird das Intervall $[x, 2]$ kürzer.

  #te[e] Radius $=$ Kehrwert der Krümmung: $rho_1 = 100 "m"$, $rho_2 = 20 "m"$. Die zweite ist enger.
  #mit[Vor jedem bestimmten Integral zwei Blicke: Ist der Integrand auf dem *ganzen* Intervall stetig? Gibt es eine Symmetrie?]
]),
ex([Drei Integrale], [
  #ta(
    [Berechne #dm[#dm[$display(integral_1^4 (3 sqrt(x) - 2/x) dif x)$]].],
    [Berechne #dm[#dm[$display(integral_0^(2 pi) sin x dif x)$]] und den Inhalt der Fläche zwischen $sin x$ und der #box[$x$-Achse] auf $[0, 2 pi]$.],
    [Berechne den Mittelwert von $sin x$ auf $[0, pi]$.],
  )
], [
  #te[a] $3 sqrt(x) = 3 x^(1\/2)$ hat die Stammfunktion $3 dot 2/3 x^(3\/2) = 2 x^(3\/2)$:
  $ integral_1^4 (3 sqrt(x) - 2/x) dif x &= [2 x^(3\/2) - 2 ln x]_1^4 \
    &= (2 dot 8 - 2 ln 4) - (2 - 0) \
    &= 14 - 2 ln 4 = 14 - 4 ln 2 approx 11.23. $
  #te[b] Das Integral:
  $ integral_0^(2 pi) sin x dif x = [-cos x]_0^(2 pi) = -1 + 1 = 0. $
  Für den *Flächeninhalt* an der Nullstelle $pi$ aufteilen und Beträge nehmen:
  $ A = integral_0^pi sin x dif x + abs(integral_pi^(2 pi) sin x dif x) = 2 + |-2| = 4. $
  #te[c]
  $ overline(f) = 1/(pi - 0) integral_0^pi sin x dif x = 2/pi approx 0.637. $
  Nach dem Mittelwertsatz der Integralrechnung nimmt $sin$ diesen Wert irgendwo in $[0, pi]$ auch wirklich an.
  #falle[In b) nach dem «Flächeninhalt» gefragt werden und $0$ antworten. Fläche heisst: Nullstellen suchen, Stücke einzeln, Beträge addieren.]
]),
ex([Hauptsatz mit variablen Grenzen], [
  #ta(
    [Sei #dm[#dm[$display(F(x) = integral_x^(x^2) e^(-t^2) dif t)$]]. Berechne $F'(x)$ und $F'(1)$.],
    [Sei #dm[#dm[$display(G(x) = integral_0^x (t - 1)(t - 4) dif t)$]]. Bestimme die lokalen Extrema von $G$, ohne $G$ auszurechnen.],
    [Berechne #dm[#dm[$display(lim_(x -> 0) 1/x^3 integral_0^x sin(t^2) dif t)$]].],
    [Berechne #dm[#dm[$display(lim_(n -> oo) sum_(k=1)^n n/(n^2 + k^2))$]] als Integral.],
  )
], [
  #te[a] Obere Grenze einsetzen mal ihre Ableitung, minus dasselbe unten:
  $ F'(x) = e^(-(x^2)^2) dot 2x - e^(-x^2) dot 1 = 2x e^(-x^4) - e^(-x^2). $
  $ F'(1) = 2 e^(-1) - e^(-1) = 1/e. $
  Eine Stammfunktion von $e^(-t^2)$ braucht man nicht (es gibt keine mit elementaren Funktionen).

  #te[b] $G'(x) = (x - 1)(x - 4)$. Eine nach oben offene Parabel mit Nullstellen $1$ und $4$:
  - $x = 1$: Vorzeichenwechsel $+ -> -$, lokales *Maximum*.
  - $x = 4$: Vorzeichenwechsel $- -> +$, lokales *Minimum*.

  #te[c] Für $x -> 0$ geht das Integral gegen $0$, also Form $0\/0$. L'Hôpital mit dem Hauptsatz im Zähler:
  $ lim_(x -> 0) (integral_0^x sin(t^2) dif t)/x^3 = lim_(x -> 0) (sin(x^2))/(3x^2) = 1/3. $
  #te[d] #idea[Riemannsumme erkennen: $1/n$ ist die Streifenbreite, $k\/n$ die Stützstelle.]
  $ sum_(k=1)^n n/(n^2 + k^2) = sum_(k=1)^n 1/n dot 1/(1 + (k\/n)^2) --> integral_0^1 1/(1 + x^2) dif x = [arctan x]_0^1 = pi/4. $
  #mit[Bei $integral_(u(x))^(v(x))$ immer die innere Ableitung der Grenzen mitnehmen. Es ist die Kettenregel.]
]),
ex([Wo ist $e^x$ am stärksten gekrümmt?], [
  #ta(
    [Berechne die Krümmung $k(x)$ der Kurve $y = e^x$.],
    [An welcher Stelle ist sie maximal, und wie gross ist sie dort?],
    [Bestimme Radius und Mittelpunkt des Krümmungskreises im Punkt $(0, 1)$.],
  )
], [
  #te[a] $f' = f'' = e^x$:
  $ k(x) = (f'')/(1 + f'^2)^(3\/2) = e^x/(1 + e^(2x))^(3\/2). $
  #te[b] #idea[Mit $u = e^x > 0$ wird daraus eine einfache Funktion. Weil $u$ streng mit $x$ wächst, liegen die Maxima an entsprechenden Stellen.]
  $ k = u (1 + u^2)^(-3\/2). $
  $ (dif k)/(dif u) &= (1 + u^2)^(-3\/2) - 3u^2 (1 + u^2)^(-5\/2) \
    &= (1 + u^2)^(-5\/2) (1 + u^2 - 3u^2) \
    &= (1 - 2u^2)/(1 + u^2)^(5\/2). $
  Null bei $u = 1\/sqrt(2)$, vorher positiv, nachher negativ, also Maximum. Das heisst $x = ln(1\/sqrt(2)) = -1/2 ln 2 approx -0.35$ und
  $ k_max = (1\/sqrt(2))/(3\/2)^(3\/2) = 1/sqrt(2) dot (2 sqrt(2))/(3 sqrt(3)) = 2/(3 sqrt(3)) approx 0.385. $
  #te[c] Bei $x = 0$: $f = f' = f'' = 1$, also $k = 1\/2^(3\/2)$ und
  $ rho = 1/k = 2 sqrt(2) approx 2.83. $
  Mittelpunkt mit der Evolutenformel (für $y = f(x)$):
  $ x_M &= x - f' (1 + f'^2)/(f'') = 0 - 1 dot 2/1 = -2, \
    y_M &= f + (1 + f'^2)/(f'') = 1 + 2 = 3. $
  *Probe:* Abstand von $(-2, 3)$ zu $(0, 1)$: $sqrt(4 + 4) = 2 sqrt(2)$. #sym.checkmark
  #bild("ue_w09a", 6.6cm)
  #falle[Die Stelle mit der grössten Steigung oder dem grössten $f''$ für die am stärksten gekrümmte halten. $f'' = e^x$ wächst immer weiter, aber die Kurve wird rechts fast gerade, weil sie so steil ist.]
]),
ex([Huygens' Pendeluhr], [
  Ein Punkt auf einem rollenden Rad mit Radius $1$ beschreibt die Zykloide $x = t - sin t$, $y = 1 - cos t$.
  #ta(
    [Berechne ihre Krümmung und zeige #dm[#dm[$display(rho(t) = 4 abs(sin(t/2)))$]] für den Krümmungsradius.],
    [Berechne die Evolute.],
    [Zeige, dass die Evolute wieder eine Zykloide derselben Grösse ist. Um welchen Vektor ist sie verschoben?],
    [Wie gross ist der Krümmungsradius am höchsten Punkt? Vergleiche mit dem Radradius.],
  )
  #tipp[$1 - cos t = 2 sin^2(t\/2)$. In c) $t = tau + pi$ setzen.]
], [
  #te[a] Ableitungen:
  $ dot(x) = 1 - cos t, quad dot(y) = sin t, quad dot.double(x) = sin t, quad dot.double(y) = cos t. $
  $ dot(x)^2 + dot(y)^2 &= 1 - 2 cos t + cos^2 t + sin^2 t = 2(1 - cos t), \
    dot(x) dot.double(y) - dot.double(x) dot(y) &= cos t - cos^2 t - sin^2 t = -(1 - cos t). $
  $ k = (-(1 - cos t))/(2(1 - cos t))^(3\/2) = -1/(2 sqrt(2) sqrt(1 - cos t)) = -1/(4 abs(sin(t\/2))). $
  $k < 0$: Die Zykloide ist eine Rechtskurve. Radius $rho = 1\/|k| = 4 abs(sin(t\/2))$.

  #te[b] Der gemeinsame Bruch in der Evolutenformel ist
  $ (dot(x)^2 + dot(y)^2)/(dot(x) dot.double(y) - dot.double(x) dot(y)) = (2(1 - cos t))/(-(1 - cos t)) = -2. $
  $ x_E &= x - dot(y) dot (-2) = t - sin t + 2 sin t = t + sin t, \
    y_E &= y + dot(x) dot (-2) = 1 - cos t - 2(1 - cos t) = -1 + cos t. $
  #te[c] Mit $t = tau + pi$ ist $sin t = -sin tau$ und $cos t = -cos tau$:
  $ x_E &= tau + pi - sin tau = (tau - sin tau) + pi, \
    y_E &= -1 - cos tau = (1 - cos tau) - 2. $
  Das ist die ursprüngliche Zykloide, verschoben um den Vektor $(pi, -2)$: eine halbe Bogenbreite nach rechts und einen Raddurchmesser nach unten.
  #bild("ue_w09b", 10.5cm)

  #te[d] Höchster Punkt bei $t = pi$: $rho = 4 sin(pi\/2) = 4$. Das ist das *Vierfache* des Radradius, nicht das Einfache: Das Rad dreht sich nicht nur, es bewegt sich gleichzeitig vorwärts.
  #mit[Christiaan Huygens hängte im 17. Jahrhundert das Pendel seiner Uhr zwischen zwei Backen in Zykloidenform (auf den Kopf gestellt). Der Faden wickelt sich an der Evolute ab, das Pendelgewicht läuft deshalb wieder auf einer Zykloide. Dort ist die Schwingungsdauer bei jeder Auslenkung gleich.]
]),
)
