#import "ueb.typ": *
#uebw(12, [Taylorpolynome und Taylorreihen], [Taylorpolynom, Restglied, bekannte Reihen, Grenzwerte und Integrale mit Reihen.],
ex([Koeffizienten lesen], [
  #ta(
    [Bestimme das Taylorpolynom vom Grad $3$ um $x_0 = 0$ von $f(x) = x^3 - 2x + 1$. Und um $x_0 = 1$?],
    [Berechne $f^((4))(0)$ und $f^((5))(0)$ für $f(x) = e^(x^2)$, ohne viermal abzuleiten.],
    [Warum enthält die Taylorreihe einer geraden Funktion um $0$ nur gerade Potenzen?],
    [$f(x) = 1\/(1 + x^2)$ ist auf ganz $RR$ beliebig oft differenzierbar. Konvergiert ihre Taylorreihe um $0$ für alle $x$?],
    [Was ist das Taylorpolynom vom Grad $1$ geometrisch?],
  )
], [
  #te[a] Um $0$: Es ist $f$ selbst, $P_3(x) = x^3 - 2x + 1$. Auch um $1$ ist $P_3 = f$, nur nach Potenzen von $(x - 1)$ sortiert. Mit $f(1) = 0$, $f'(1) = 1$, $f''(1) = 6$, $f'''(1) = 6$:
  $ P_3(x) = (x - 1) + 3(x - 1)^2 + (x - 1)^3. $
  Der Rest enthält $f^((4)) = 0$, also gibt es keinen Fehler.

  #te[b] In $e^u = 1 + u + u^2/2 + dots$ setze $u = x^2$:
  $ e^(x^2) = 1 + x^2 + 1/2 x^4 + 1/6 x^6 + dots $
  Der Koeffizient von $x^n$ ist $f^((n))(0)\/n!$. Also
  $ f^((4))(0) = 4! dot 1/2 = 12, wide f^((5))(0) = 5! dot 0 = 0. $
  #te[c] Ist $f(-x) = f(x)$, dann liefert Einsetzen in die Reihe $sum a_n (-1)^n x^n = sum a_n x^n$. Koeffizientenvergleich: $(-1)^n a_n = a_n$, also $a_n = 0$ für ungerades $n$.

  #te[d] *Nein.* $1\/(1 + x^2) = 1 - x^2 + x^4 - dots$ ist geometrisch mit $q = -x^2$ und konvergiert nur für $|x| < 1$. In $RR$ sieht man keinen Grund, in $CC$ schon: Bei $z = plus.minus i$ ist der Nenner null, und diese Stellen haben vom Zentrum den Abstand $1$.

  #te[e] Die *Tangente* in $x_0$, also die lineare Ersatzfunktion aus Woche 4. Grad $2$ berücksichtigt zusätzlich die Krümmung.
  #mit[Die Gleichung $a_n = f^((n))(x_0)\/n!$ in *beiden* Richtungen benutzen: aus Ableitungen die Reihe, und aus einer bekannten Reihe die Ableitungen.]
]),
ex([Zwei Taylorpolynome], [
  #ta(
    [Bestimme $P_3$ von $f(x) = ln(1 + 2x)$ um $x_0 = 0$, einmal mit Ableitungen und einmal mit der bekannten Reihe von $ln(1 + u)$.],
    [Bestimme $P_2$ von $g(x) = cos x$ um $x_0 = pi/3$.],
  )
], [
  #te[a] *Mit Ableitungen:*
  $ f(x) &= ln(1 + 2x), & f(0) &= 0, \
    f'(x) &= 2(1 + 2x)^(-1), & f'(0) &= 2, \
    f''(x) &= -4(1 + 2x)^(-2), & f''(0) &= -4, \
    f'''(x) &= 16(1 + 2x)^(-3), quad & f'''(0) &= 16. $
  $ P_3(x) = 0 + 2x - 4/2! x^2 + 16/3! x^3 = 2x - 2x^2 + 8/3 x^3. $
  *Mit der Reihe:* $ln(1 + u) = u - u^2/2 + u^3/3 - dots$ mit $u = 2x$:
  $ P_3(x) = 2x - (2x)^2/2 + (2x)^3/3 = 2x - 2x^2 + 8/3 x^3. $
  Gleich, aber viel schneller.

  #te[b] $g(pi/3) = 1/2$, $g'(pi/3) = -sin pi/3 = -sqrt(3)/2$, $g''(pi/3) = -cos pi/3 = -1/2$:
  $ P_2(x) = 1/2 - sqrt(3)/2 (x - pi/3) - 1/4 (x - pi/3)^2. $
  #falle[Die Fakultät vergessen (in b) wäre das $-1/2$ statt $-1/4$) oder beim Entwickeln um $x_0 != 0$ Potenzen von $x$ statt von $(x - x_0)$ schreiben.]
]),
ex([Grenzwerte und eine Reihe], [
  #ta(
    [Berechne mit Taylorreihen #dm[#dm[$display(lim_(x -> 0) (sin x - x cos x)/x^3)$]].],
    [Berechne mit Taylorreihen #dm[#dm[$display(lim_(x -> 0) (e^x - e^(-x) - 2x)/(x - sin x))$]].],
    [Bestimme die Taylorreihe von #dm[#dm[$display(h(x) = x^2/(1 + x^3))$]] um $0$, ihren Konvergenzradius und $h^((8))(0)$.],
  )
], [
  #te[a] Bis zur Ordnung $x^3$ entwickeln, weil der Nenner $x^3$ ist:
  $ sin x - x cos x &= (x - x^3/6 + dots) - x (1 - x^2/2 + dots) \
    &= -x^3/6 + x^3/2 + dots \
    &= x^3/3 + dots $
  Grenzwert: $1/3$.

  #te[b] Zähler: In $e^x - e^(-x)$ heben sich die geraden Potenzen auf:
  $ e^x - e^(-x) - 2x &= 2(x + x^3/6 + dots) - 2x = x^3/3 + dots, \
    x - sin x &= x^3/6 - dots $
  $ lim_(x -> 0) (x^3\/3 + dots)/(x^3\/6 - dots) = (1\/3)/(1\/6) = 2. $
  Mit l'Hôpital müsste man dreimal ableiten.

  #te[c] Geometrische Reihe mit $q = -x^3$:
  $ h(x) = x^2 dot 1/(1 - (-x^3)) = x^2 sum_(n=0)^oo (-1)^n x^(3n) = sum_(n=0)^oo (-1)^n x^(3n + 2) = x^2 - x^5 + x^8 - dots $
  Konvergenz für $|x^3| < 1$, also $rho = 1$. Der Koeffizient von $x^8$ ist $+1$, daher
  $ h^((8))(0) = 8! dot 1 = 40320. $
  #falle[Zu früh abbrechen. Mit $sin x approx x$ und $cos x approx 1$ wird der Zähler in a) $0$, und man erhält den falschen Grenzwert $0$. Man braucht so viele Glieder, bis etwas stehen bleibt.]
]),
ex([Integral ohne Stammfunktion und Fehlerschranke], [
  #ta(
    [$(sin x)\/x$ hat keine elementare Stammfunktion. Berechne #dm[#dm[$display(integral_0^1 (sin x)/x dif x)$]] mit einem Fehler unter $10^(-4)$.],
    [Welchen Grad $n$ braucht das Taylorpolynom von $e^x$ um $0$, damit es $e$ mit einem Fehler unter $10^(-3)$ liefert? Verwende das Restglied nach Lagrange und $e < 3$.],
  )
], [
  #te[a] Reihe von $sin x$ durch $x$ teilen und gliedweise integrieren:
  $ (sin x)/x &= 1 - x^2/3! + x^4/5! - x^6/7! + dots \
    integral_0^1 (sin x)/x dif x &= 1 - 1/(3 dot 3!) + 1/(5 dot 5!) - 1/(7 dot 7!) + dots \
    &= 1 - 1/18 + 1/600 - 1/35280 + dots $
  *Fehler:* Die Reihe alterniert mit fallenden Beträgen (Leibniz). Dann ist der Fehler höchstens so gross wie das erste weggelassene Glied. $1/600 approx 1.7 dot 10^(-3)$ ist noch zu gross, $1/35280 approx 2.8 dot 10^(-5) < 10^(-4)$ reicht:
  $ integral_0^1 (sin x)/x dif x approx 1 - 1/18 + 1/600 approx 0.9461. $
  #te[b] Mit $f^((n+1))(xi) = e^xi$ und $0 < xi < 1$:
  $ abs(R_n (1)) = e^xi/((n + 1)!) dot 1^(n+1) < 3/((n + 1)!) < 10^(-3) quad <=> quad (n + 1)! > 3000. $
  $6! = 720$ ist zu klein, $7! = 5040$ genügt. Also $n + 1 = 7$, $n = 6$:
  $ e approx 1 + 1 + 1/2 + 1/6 + 1/24 + 1/120 + 1/720 approx 2.71806. $
  Der wahre Fehler ist $2.3 dot 10^(-4)$, die Schranke $3\/5040 approx 6 dot 10^(-4)$ ist also eingehalten.
  #mit[Fehler abschätzen: Bei alternierenden Reihen das erste weggelassene Glied. Sonst Lagrange-Restglied, wobei man $xi$ durch den *schlechtesten* Wert im Intervall ersetzt.]
]),
ex([$pi$ berechnen wie John Machin 1706], [
  #ta(
    [Aus $arctan 1 = pi/4$ folgt #dm[#dm[$display(pi = 4 (1 - 1/3 + 1/5 - 1/7 + dots))$]]. Wie viele Glieder braucht man nach Leibniz für einen Fehler unter $10^(-4)$?],
    [Zeige $(5 + i)^4 = 2 (1 + i)(239 + i)$.],
    [Folgere #dm[#dm[$display(pi/4 = 4 arctan(1/5) - arctan(1/239))$]].],
    [Berechne $pi$ mit drei Gliedern der ersten und einem Glied der zweiten Reihe. Schätze den Fehler ab.],
  )
  #tipp[In c) die Winkel beider Seiten von b) vergleichen: $arg(a + i b) = arctan(b\/a)$ für $a > 0$.]
], [
  #te[a] Der Fehler nach $N$ Gliedern ist höchstens das nächste Glied, $4\/(2N + 1)$:
  $ 4/(2N + 1) < 10^(-4) quad <=> quad 2N + 1 > 40000 quad <=> quad N >= 20000. $
  Zwanzigtausend Glieder für vier Stellen. Die Reihe ist richtig, aber praktisch unbrauchbar, weil $x = 1$ am Rand des Konvergenzbereichs liegt.

  #te[b]
  $ (5 + i)^2 &= 25 + 10i - 1 = 24 + 10i, \
    (5 + i)^4 &= (24 + 10i)^2 = 576 + 480i - 100 = 476 + 480i. $
  $ 2(1 + i)(239 + i) = 2(239 + i + 239i - 1) = 2(238 + 240i) = 476 + 480i. $ 
  Beide Seiten sind gleich. #sym.checkmark

  #te[c] Beim Multiplizieren addieren sich die Winkel. $5 + i$ hat den Winkel $alpha = arctan(1/5)$, $1 + i$ den Winkel $pi/4$, $239 + i$ den Winkel $beta = arctan(1/239)$, und der Faktor $2$ ändert keinen Winkel:
  $ 4 alpha = pi/4 + beta + 2 pi k. $
  Weil $0 < 4 alpha < 4 dot 1/5 = 0.8$ ist und $pi/4 + beta approx 0.79$, muss $k = 0$ sein. Umstellen gibt die Behauptung.

  #te[d] Mal $4$ und mit $arctan x = x - x^3/3 + x^5/5 - dots$:
  $ pi &= 16 arctan(1/5) - 4 arctan(1/239) \
    &approx 16 (1/5 - 1/(3 dot 5^3) + 1/(5 dot 5^5)) - 4/239 \
    &= 3.2 - 0.0426667 + 0.001024 - 0.0167364 \
    &approx 3.14162. $
  *Fehler:* höchstens die ersten weggelassenen Glieder beider Reihen:
  $ 16/(7 dot 5^7) + 4/(3 dot 239^3) approx 2.9 dot 10^(-5) + 1.0 dot 10^(-7) < 3 dot 10^(-5). $
  Vier Glieder leisten mehr als die zwanzigtausend aus a).
  #mit[Reihen konvergieren umso schneller, je näher $x$ beim Zentrum liegt. Der Trick ist, das Problem auf kleine $x$ umzuschreiben. Mit dieser Formel hat John Machin 1706 von Hand $100$ Stellen von $pi$ berechnet.]
]),
)
