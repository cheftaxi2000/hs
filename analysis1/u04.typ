#import "ueb.typ": *
#uebw(4, [Die Ableitung], [Differenzierbarkeit, Ableitungsregeln, Kettenregel, Ableitung der Umkehrfunktion, Tangente und lineare Ersatzfunktion.],
ex([Ableiten ohne Formel], [
  Von $f$ und $g$ kennt man nur diese Werte:
  #align(center, table(columns: 5, inset: 6pt, align: center, stroke: 0.5pt + luma(170),
    [$x$], [$f(x)$], [$f'(x)$], [$g(x)$], [$g'(x)$],
    [$2$], [$5$], [$4$], [$3$], [$-1$],
    [$3$], [$9$], [$7$], [$1$], [$6$]))
  #ta(
    [Berechne $(f dot g)'(2)$, $(f/g)'(2)$ und $(f compose g)'(2)$.],
    [Berechne #dm[#dm[$display(lim_(h -> 0) (f(2 + 3h) - f(2))/h)$]].],
    [$f$ sei umkehrbar. Berechne $(f^(-1))'(5)$.],
    [Ist eine stetige Funktion immer differenzierbar? Ist eine differenzierbare Funktion immer stetig?],
  )
], [
  #te[a] Produkt-, Quotienten- und Kettenregel:
  $ (f g)'(2) &= f'(2) g(2) + f(2) g'(2) = 4 dot 3 + 5 dot (-1) = 7, \
    (f/g)'(2) &= (f'(2) g(2) - f(2) g'(2))/(g(2)^2) = (12 + 5)/9 = 17/9, \
    (f compose g)'(2) &= f'(g(2)) dot g'(2) = f'(3) dot (-1) = -7. $
  #te[b] Mit $k = 3h$ entsteht der bekannte Differenzenquotient:
  $ (f(2 + 3h) - f(2))/h = 3 dot (f(2 + k) - f(2))/k --> 3 f'(2) = 12. $
  #te[c] Es ist $f(2) = 5$, also $f^(-1)(5) = 2$. Die Steigung der Umkehrfunktion ist der Kehrwert:
  $ (f^(-1))'(5) = 1/(f'(f^(-1)(5))) = 1/(f'(2)) = 1/4. $
  #te[d] Stetig $=>$ differenzierbar ist *falsch*: $|x|$ ist bei $0$ stetig, hat aber einen Knick. Differenzierbar $=>$ stetig ist *wahr*, denn
  $ f(x) - f(a) = (f(x) - f(a))/(x - a) dot (x - a) --> f'(a) dot 0 = 0. $
  #falle[Bei der Kettenregel $f'(2) dot g'(2) = -4$ rechnen. Die äussere Ableitung wird an der Stelle $g(2) = 3$ genommen, nicht an der Stelle $2$.]
]),
ex([Vier Ableitungen], [
  Leite ab und vereinfache:
  #grid(columns: (1fr, 1fr), row-gutter: 12pt,
    [a) $f(x) = x^2 e^(-3x)$], [b) $f(x) = ln(cos x)$],
    [c) #dm[#dm[$display(f(x) = sqrt(1 + x^2)/x)$]]], [d) #dm[#dm[$display(f(x) = arctan(1/x))$]]])
], [
  #te[a] Produktregel, beim zweiten Faktor Kettenregel:
  $ f'(x) = 2x e^(-3x) + x^2 dot (-3) e^(-3x) = (2x - 3x^2) e^(-3x). $
  #te[b] Äussere Ableitung $1\/u$ mit $u = cos x$, innere Ableitung $-sin x$:
  $ f'(x) = 1/(cos x) dot (-sin x) = -tan x. $
  #te[c] Quotientenregel mit $(sqrt(1 + x^2))' = x\/sqrt(1 + x^2)$:
  $ f'(x) &= (x/sqrt(1 + x^2) dot x - sqrt(1 + x^2))/x^2 \
    &= (x^2 - (1 + x^2))/(x^2 sqrt(1 + x^2)) \
    &= -1/(x^2 sqrt(1 + x^2)). $
  #te[d] $(arctan u)' = 1\/(1 + u^2)$ mit $u = 1\/x$, $u' = -1\/x^2$:
  $ f'(x) = 1/(1 + 1/x^2) dot (-1/x^2) = -1/(x^2 + 1). $
  #mit[In d) steht bis auf das Vorzeichen die Ableitung von $arctan x$. Also ist $arctan x + arctan(1\/x)$ für $x > 0$ konstant. Mit $x = 1$ sieht man den Wert: $pi/4 + pi/4 = pi/2$.]
]),
ex([Tangenten von aussen und eine Näherung], [
  #ta(
    [Vom Punkt $P = (1, -3)$ aus werden Tangenten an die Parabel $y = x^2$ gelegt. Bestimme ihre Gleichungen und Berührpunkte.],
    [Berechne $sqrt(4.1)$ näherungsweise mit der linearen Ersatzfunktion von $sqrt(x)$ in $x_0 = 4$. Ist das Ergebnis zu gross oder zu klein?],
  )
], [
  #te[a] #idea[$P$ liegt nicht auf der Parabel. Den unbekannten Berührpunkt $(a, a^2)$ nennen, die Tangente dort aufstellen und verlangen, dass sie durch $P$ geht.]
  Tangente in $(a, a^2)$ mit Steigung $2a$:
  $ y = a^2 + 2a (x - a) = 2a x - a^2. $
  $P = (1, -3)$ einsetzen:
  $ -3 &= 2a - a^2 \
    a^2 - 2a - 3 &= 0 \
    (a - 3)(a + 1) &= 0. $
  - $a = 3$: Berührpunkt $(3, 9)$, Tangente $y = 6x - 9$.
  - $a = -1$: Berührpunkt $(-1, 1)$, Tangente $y = -2x - 1$.
  *Probe* mit $x = 1$: $6 - 9 = -3$ und $-2 - 1 = -3$. #sym.checkmark

  #te[b] $f(x) = sqrt(x)$, $f'(x) = 1\/(2 sqrt(x))$, also $f(4) = 2$ und $f'(4) = 1/4$:
  $ sqrt(4.1) approx f(4) + f'(4) dot 0.1 = 2 + 0.025 = 2.025. $
  Die Wurzelfunktion ist konkav ($f'' < 0$), die Tangente liegt über dem Graphen. Die Näherung ist also etwas *zu gross* (genauer Wert $2.02485$).
  #falle[In a) die Steigung $f'(1) = 2$ verwenden. Das ist die Steigung über $x = 1$, aber $P$ ist gar kein Punkt der Parabel.]
]),
ex([Umkehrfunktion, $x^(sin x)$ und ein glatter Übergang], [
  #ta(
    [$f(x) = x^3 + 2x + 1$ ist umkehrbar (warum?). Bestimme die Tangente an den Graphen von $f^(-1)$ an der Stelle $4$.],
    [Leite $g(x) = x^(sin x)$ für $x > 0$ ab.],
    [Bestimme $a, b$ so, dass $h$ in $x = 1$ differenzierbar ist: $h(x) = a x^2 + b$ für $x <= 1$ und $h(x) = 2x + ln x$ für $x > 1$.],
  )
], [
  #te[a] $f'(x) = 3x^2 + 2 > 0$, also ist $f$ streng wachsend und damit injektiv. Als Polynom ungeraden Grades nimmt $f$ alle reellen Werte an.

  Die Gleichung $x^3 + 2x + 1 = 4$ kann man durch Probieren lösen: $x = 1$. Also ist $f^(-1)(4) = 1$ und
  $ (f^(-1))'(4) = 1/(f'(1)) = 1/5. $
  Tangente: #dm[#dm[$display(y = 1 + 1/5 (x - 4) = 1/5 x + 1/5)$]]. Die Umkehrfunktion selbst muss man nie ausrechnen.

  #te[b] Die Variable steht in Basis *und* Exponent, also zuerst umschreiben: $x^(sin x) = e^(sin x dot ln x)$. Dann
  $ g'(x) &= e^(sin x dot ln x) dot (sin x dot ln x)' \
    &= x^(sin x) (cos x dot ln x + (sin x)/x). $
  #te[c] Differenzierbar heisst: Werte gleich (sonst Sprung) *und* Steigungen gleich (sonst Knick).

  Steigung: links $2a x$, rechts $2 + 1\/x$. Bei $x = 1$: $2a = 3$, also $a = 3/2$.

  Wert: links $a + b$, rechts $2 dot 1 + ln 1 = 2$. Also $b = 2 - 3/2 = 1/2$.
  #falle[In b) die Potenzregel $sin x dot x^(sin x - 1)$ oder die Regel für $a^x$ verwenden. Beide gelten nur, wenn der Exponent beziehungsweise die Basis *konstant* ist. In c) nur die Ableitungen gleichsetzen und die Stetigkeit vergessen.]
]),
ex([Eine Ableitung, die springt und zittert], [
  Sei $f(x) = x^2 sin(1/x)$ für $x != 0$ und $f(0) = 0$.
  #ta(
    [Zeige, dass $f$ überall differenzierbar ist, und berechne $f'(0)$ mit der Definition.],
    [Zeige, dass $f'$ in $0$ *nicht* stetig ist.],
    [Sei $g(x) = x/2 + f(x)$. Zeige $g'(0) > 0$ und dass $g$ trotzdem auf keinem noch so kleinen Intervall $(-delta, delta)$ monoton wächst.],
    [Warum widerspricht c) nicht dem Satz «$g' > 0$ auf einem Intervall $=>$ $g$ streng wachsend»?],
  )
  #tipp[Für b) und c) die Stellen $x_k = 1\/(2 pi k)$ einsetzen.]
], [
  #te[a] Für $x != 0$ ist $f$ aus differenzierbaren Funktionen zusammengesetzt. Im Nullpunkt gilt keine Ableitungsregel, dort muss man die Definition nehmen:
  $ f'(0) = lim_(h -> 0) (f(h) - f(0))/h = lim_(h -> 0) (h^2 sin(1/h))/h = lim_(h -> 0) h sin(1/h) = 0, $
  weil $|h sin(1\/h)| <= |h| -> 0$ (Sandwich).

  #te[b] Für $x != 0$ liefern Produkt- und Kettenregel:
  $ f'(x) &= 2x sin(1/x) + x^2 cos(1/x) dot (-1/x^2) \
    &= 2x sin(1/x) - cos(1/x). $
  Der erste Summand geht gegen $0$, der zweite schwankt ewig zwischen $-1$ und $1$. Konkret ist bei $x_k = 1\/(2 pi k)$
  $ f'(x_k) = 0 - cos(2 pi k) = -1, $
  also $f'(x_k) -> -1 != 0 = f'(0)$. Damit ist $f'$ in $0$ unstetig.

  #te[c] $g'(0) = 1/2 + f'(0) = 1/2 > 0$. An den Stellen $x_k$ ist aber
  $ g'(x_k) = 1/2 - 1 = -1/2 < 0. $
  In jedem Intervall $(-delta, delta)$ liegen unendlich viele $x_k$ (für grosse $k$). In der Nähe jedes $x_k$ fällt $g$ also ein kurzes Stück. Daher ist $g$ auf keinem solchen Intervall monoton wachsend.

  #te[d] Der Satz verlangt $g' > 0$ auf einem ganzen *Intervall*. Hier ist $g' > 0$ nur im einzelnen *Punkt* $0$ bekannt. Wäre $g'$ stetig, dann wäre $g'$ auch in einer Umgebung positiv, aber genau die Stetigkeit fehlt nach b).
  #mit[$f'(a) > 0$ in einem Punkt heisst: Nahe bei $a$ liegt der Graph rechts über und links unter $f(a)$. Es heisst *nicht*, dass $f$ um $a$ herum wächst. Und: Eine Funktion kann differenzierbar sein, ohne dass ihre Ableitung stetig ist.]
]),
)
