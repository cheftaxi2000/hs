#import "ueb.typ": *
#uebw(1, [Folgen, Reihen und Grenzwerte], [Monotonie, Beschränktheit, Konvergenz, Rechnen mit Grenzwerten, geometrische Reihe, rekursive Folgen.],
ex([Wahr oder falsch?], [
  Entscheide und begründe. Für eine falsche Aussage genügt ein Gegenbeispiel.
  #ta(
    [Jede beschränkte Folge konvergiert.],
    [Jede konvergente Folge ist beschränkt.],
    [Ist $(a_n)$ monoton wachsend und $a_n < 5$ für alle $n$, dann ist $lim a_n = 5$.],
    [Aus $a_n < b_n$ für alle $n$ folgt $lim a_n < lim b_n$ (beide Grenzwerte existieren).],
    [Aus $a_n dot b_n -> 0$ folgt $a_n -> 0$ oder $b_n -> 0$.],
    [Aus $a_n -> 0$ folgt, dass die Reihe $sum a_n$ konvergiert.],
  )
], [
  #te[a] *Falsch.* $a_n = (-1)^n$ liegt immer zwischen $-1$ und $1$, springt aber ewig hin und her.

  #te[b] *Wahr.* Sei $a_n -> L$. Wähle die Toleranz $epsilon = 1$. Ab einem Index $N$ liegen alle Glieder zwischen $L - 1$ und $L + 1$. Davor gibt es nur endlich viele Glieder, und endlich viele Zahlen haben immer ein grösstes und ein kleinstes. Zusammen ist die ganze Folge beschränkt.

  #te[c] *Falsch.* $a_n = 1 - 1\/n$ wächst monoton und ist kleiner als $5$, der Grenzwert ist aber $1$. Richtig ist nur: Der Grenzwert existiert und ist $<= 5$. Die Zahl $5$ ist irgendeine obere Schranke, nicht unbedingt die kleinste.

  #te[d] *Falsch.* $a_n = 0$ und $b_n = 1\/n$. Es ist immer $a_n < b_n$, aber beide Grenzwerte sind $0$. Beim Grenzübergang wird aus $<$ ein $<=$.

  #te[e] *Falsch.* $a_n = 1, 0, 1, 0, dots$ und $b_n = 0, 1, 0, 1, dots$. Das Produkt ist immer $0$, aber beide Folgen divergieren.

  #te[f] *Falsch.* Die harmonische Reihe $1 + 1/2 + 1/3 + dots$ divergiert, obwohl $1\/n -> 0$. Umgekehrt stimmt es: Konvergiert $sum a_n$, dann muss $a_n -> 0$ gelten.
  #mit[Sichere Schlüsse sind: konvergent $=>$ beschränkt, monoton und beschränkt $=>$ konvergent. Bei fast allen Umkehrungen helfen $(-1)^n$ und $1\/n$ als Gegenbeispiel.]
]),
ex([Vier Grenzwerte], [
  Berechne für $n -> oo$:
  #grid(columns: (1fr, 1fr), row-gutter: 12pt,
    [a) #dm[#dm[$display((3n^2 - 5n + 2)/(4 - 2n^2))$]]], [b) #dm[#dm[$display((2^n + 3^(n+1))/(3^n - 5))$]]],
    [c) #dm[#dm[$display((1 - 2/n)^(3n))$]]], [d) #dm[#dm[$display((n sin n)/(n^2 + 1))$]]])
], [
  #idea[Zuerst fragen, welcher Term am schnellsten wächst. Durch ihn teilt man Zähler und Nenner.]

  #te[a] Die höchste Potenz ist $n^2$:
  $ (3n^2 - 5n + 2)/(4 - 2n^2) = (3 - 5/n + 2/n^2)/(4/n^2 - 2) --> (3 - 0 + 0)/(0 - 2) = -3/2. $
  #te[b] Am schnellsten wächst $3^n$. Es ist $3^(n+1) = 3 dot 3^n$:
  $ (2^n + 3 dot 3^n)/(3^n - 5) = ((2/3)^n + 3)/(1 - 5/3^n) --> (0 + 3)/(1 - 0) = 3. $
  #te[c] Form $1^oo$. Bekannt ist $(1 + x/n)^n -> e^x$, hier mit $x = -2$:
  $ (1 - 2/n)^(3n) = [(1 - 2/n)^n]^3 --> (e^(-2))^3 = e^(-6). $
  #te[d] $sin n$ hat keinen Grenzwert, ist aber beschränkt: $|sin n| <= 1$. Also Sandwich:
  $ 0 <= abs((n sin n)/(n^2 + 1)) <= n/(n^2 + 1) <= n/n^2 = 1/n --> 0. $
  Der Grenzwert ist $0$.
  #falle[In c) einfach $1 - 2\/n -> 1$ einsetzen und $1^oo = 1$ schreiben. Der Exponent wächst gleichzeitig, deshalb ist $1^oo$ eine unbestimmte Form.]
]),
ex([Wurzeln, Dezimalzahl und Springball], [
  #ta(
    [Berechne #dm[#dm[$display(lim_(n -> oo) (sqrt(n^2 + 4n) - sqrt(n^2 - 2n)))$]].],
    [Schreibe $0.1overline(27) = 0.1272727dots$ als gekürzten Bruch, und zwar mit einer geometrischen Reihe.],
    [Ein Ball fällt aus $2 "m"$ Höhe. Nach jedem Aufprall erreicht er $3\/4$ der vorherigen Höhe. Welchen Weg legt er insgesamt zurück?],
  )
], [
  #te[a] #idea[Form $oo - oo$ mit Wurzeln: mit der Summe der Wurzeln erweitern, damit die dritte binomische Formel greift.]
  $ sqrt(n^2 + 4n) - sqrt(n^2 - 2n)
    &= ((n^2 + 4n) - (n^2 - 2n))/(sqrt(n^2 + 4n) + sqrt(n^2 - 2n)) \
    &= (6n)/(n sqrt(1 + 4/n) + n sqrt(1 - 2/n)) \
    &= 6/(sqrt(1 + 4/n) + sqrt(1 - 2/n)) \
    &--> 6/(1 + 1) = 3. $
  #te[b] Der periodische Teil ist eine geometrische Reihe mit $q = 1/100$:
  $ 0.1overline(27) &= 1/10 + 27/1000 (1 + 1/100 + 1/100^2 + dots) \
    &= 1/10 + 27/1000 dot 1/(1 - 1/100) \
    &= 1/10 + 27/1000 dot 100/99 \
    &= 99/990 + 27/990 = 126/990 = 7/55. $
  #te[c] Der erste Fall zählt einmal, danach wird jede Höhe zweimal durchlaufen (hinauf und hinunter):
  $ s &= 2 + 2 dot (2 dot 3/4 + 2 dot (3/4)^2 + dots) \
    &= 2 + 4 dot 3/4 dot (1 + 3/4 + (3/4)^2 + dots) \
    &= 2 + 3 dot 1/(1 - 3/4) \
    &= 2 + 12 = 14. $
  Der Ball legt $14 "m"$ zurück, obwohl er theoretisch unendlich oft aufspringt.
  #falle[In c) den ersten Fall doppelt zählen (das gäbe $16 "m"$) oder die Summenformel $1\/(1-q)$ verwenden, obwohl die Summe nicht mit $1$ beginnt. Immer zuerst das erste Glied ausklammern.]
]),
ex([Rekursive Folge], [
  Gegeben ist $a_0 = 0$ und $a_(n+1) = sqrt(6 + a_n)$.
  #ta(
    [Zeige mit Induktion: $0 <= a_n < 3$ für alle $n$.],
    [Zeige, dass die Folge monoton wächst.],
    [Begründe, dass sie konvergiert, und berechne den Grenzwert.],
    [Warum darf man nicht direkt mit c) beginnen? Untersuche dazu $b_0 = 1$, $b_(n+1) = 2 b_n - 6$.],
  )
], [
  #idea[Monoton und beschränkt $=>$ konvergent. Erst wenn die Konvergenz feststeht, darf man in der Rekursion den Grenzwert einsetzen.]

  #te[a] *Start:* $a_0 = 0$ erfüllt $0 <= 0 < 3$. *Schritt:* Gilt $0 <= a_n < 3$, dann ist
  $ 0 <= a_(n+1) = sqrt(6 + a_n) < sqrt(6 + 3) = 3. $
  #te[b] Zu zeigen ist $sqrt(6 + a_n) >= a_n$. Beide Seiten sind $>= 0$, also darf man quadrieren:
  $ 6 + a_n >= a_n^2 quad <=> quad a_n^2 - a_n - 6 <= 0 quad <=> quad (a_n - 3)(a_n + 2) <= 0. $
  Wegen $0 <= a_n < 3$ ist der erste Faktor negativ und der zweite positiv. Die Ungleichung stimmt, die Folge wächst (sogar streng).

  #te[c] Die Folge ist monoton wachsend und durch $3$ beschränkt, also existiert $L = lim a_n$. Auch $a_(n+1) -> L$. Die Wurzelfunktion ist stetig, also:
  $ L &= sqrt(6 + L) \
    L^2 - L - 6 &= 0 \
    (L - 3)(L + 2) &= 0. $
  Weil alle $a_n >= 0$ sind, scheidet $L = -2$ aus. Der Grenzwert ist $L = 3$.

  #te[d] Setzt man bei $b_(n+1) = 2 b_n - 6$ blind den Grenzwert ein, erhält man $L = 2L - 6$, also $L = 6$. Die Folge ist aber $1, -4, -14, -34, dots$ und geht gegen $-oo$. Die Gleichung liefert nur *Kandidaten*: Falls ein Grenzwert existiert, ist es dieser.
  #mit[Reihenfolge bei rekursiven Folgen: 1. Schranke (Induktion), 2. Monotonie, 3. Satz nennen, 4. Fixpunktgleichung $L = f(L)$ lösen, 5. falsche Lösung ausschliessen.]
]),
ex([Wie der Taschenrechner Wurzeln zieht], [
  Das Heron-Verfahren berechnet $sqrt(2)$ mit $a_0 = 2$ und #dm[#dm[$display(a_(n+1) = 1/2 (a_n + 2/a_n))$]].
  #ta(
    [Zeige für den Fehler $e_n = a_n - sqrt(2)$ die Formel #dm[#dm[$display(e_(n+1) = e_n^2/(2 a_n))$]].],
    [Folgere, dass $a_n > sqrt(2)$ für alle $n$ gilt und dass die Folge monoton fällt. Bestimme den Grenzwert.],
    [Zeige #dm[#dm[$display(e_n <= 2 sqrt(2) (e_0/(2 sqrt(2)))^(2^n))$]].],
    [Wie viele Schritte genügen nach c) für einen Fehler unter $10^(-10)$?],
  )
  #tipp[In a) auf einen Bruch bringen und eine binomische Formel suchen.]
], [
  #te[a] Einsetzen und auf den Nenner $2 a_n$ bringen:
  $ e_(n+1) &= 1/2 (a_n + 2/a_n) - sqrt(2) \
    &= (a_n^2 + 2 - 2 sqrt(2) a_n)/(2 a_n) \
    &= (a_n - sqrt(2))^2/(2 a_n) = e_n^2/(2 a_n). $
  #te[b] $a_0 = 2 > sqrt(2)$. Ist $a_n > sqrt(2)$, dann ist $e_n > 0$ und $a_n > 0$, also nach a) auch $e_(n+1) > 0$. Mit Induktion gilt $a_n > sqrt(2)$ immer. Für die Monotonie:
  $ a_(n+1) - a_n = 1/2 (2/a_n - a_n) = (2 - a_n^2)/(2 a_n) < 0, quad "weil" a_n^2 > 2. $
  Die Folge fällt und ist nach unten durch $sqrt(2)$ beschränkt, also konvergiert sie. Für den Grenzwert $L >= sqrt(2)$ gilt
  $ L = 1/2 (L + 2/L) quad <=> quad L^2 = 2 quad <=> quad L = sqrt(2). $
  #te[c] Wegen $a_n > sqrt(2)$ folgt aus a) die Abschätzung $e_(n+1) <= e_n^2\/(2 sqrt(2))$. Teile durch $2 sqrt(2)$ und setze $q_n = e_n\/(2 sqrt(2))$:
  $ q_(n+1) = e_(n+1)/(2 sqrt(2)) <= (e_n/(2 sqrt(2)))^2 = q_n^2. $
  Bei jedem Schritt wird also quadriert: $q_1 <= q_0^2$, $q_2 <= q_0^4$, $q_3 <= q_0^8$, allgemein $q_n <= q_0^(2^n)$. Mit $e_n = 2 sqrt(2) q_n$ ist das die Behauptung.

  #te[d] $q_0 = (2 - sqrt(2))\/(2 sqrt(2)) approx 0.2071$. Gesucht ist $n$ mit
  $ 2 sqrt(2) dot 0.2071^(2^n) < 10^(-10) quad <=> quad 2^n > (lg(2 sqrt(2) dot 10^10))/(-lg 0.2071) approx 10.45/0.684 approx 15.3. $
  Also genügt $2^n = 16$, das heisst $n = 4$ Schritte. Zur Kontrolle die Werte: $2$, $1.5$, $1.41667$, $1.4142157$, $1.41421356237$.
  #mit[Der Fehler wird in jedem Schritt etwa quadriert, die Anzahl richtiger Stellen verdoppelt sich also. Das nennt man *quadratische Konvergenz*. Der Vergleich zu $a_n = q^n$, wo pro Schritt nur ein fester Faktor gewonnen wird, ist gewaltig.]
]),
)
