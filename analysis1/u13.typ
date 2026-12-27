#import "ueb.typ": *
#uebw(13, [Volumen, Schwerpunkt, Trägheitsmoment], [Rotationskörper, Mantelflächen, Schwerpunkte, Flächen- und Massenträgheitsmomente.],
ex([Richtig aufstellen], [
  #ta(
    [Die Fläche unter $y = f(x) >= 0$ zwischen $x = a$ und $x = b$ ($0 <= a < b$) rotiert einmal um die #box[$x$-Achse] und einmal um die #box[$y$-Achse]. Stelle beide Volumenintegrale mit $dif x$ auf und erkläre sie.],
    [Warum steht bei der Mantelfläche $2 pi integral f sqrt(1 + f'^2) dif x$ und nicht einfach $2 pi integral f dif x$? Prüfe es am Kegelmantel $f(x) = x$, $0 <= x <= 1$.],
    [Muss der Schwerpunkt einer Fläche in der Fläche liegen?],
    [Der Radius einer dünnen Scheibe wird verdoppelt (gleiches Material, gleiche Dicke). Um welchen Faktor wächst das Massenträgheitsmoment $1/2 m R^2$?],
  )
], [
  #te[a] *Um die #box[$x$-Achse]:* Ein Streifen der Breite $dif x$ wird zur Scheibe mit Radius $f(x)$:
  $ V_x = pi integral_a^b f(x)^2 dif x. $
  *Um die #box[$y$-Achse]:* Derselbe Streifen wird zur dünnen Röhre (Schale) mit Radius $x$, Höhe $f(x)$ und Wandstärke $dif x$. Aufgeschnitten ist sie eine Platte mit Länge $2 pi x$:
  $ V_y = 2 pi integral_a^b x f(x) dif x. $
  #te[b] Das Mantelstück ist ein *schräges* Band. Seine Breite ist das Bogenelement $dif s = sqrt(1 + f'^2) dif x$, nicht $dif x$. Beim Kegel mit Radius $1$ und Höhe $1$ ist die Mantellinie $s = sqrt(2)$, der Mantel also $pi r s = sqrt(2) pi$. Das richtige Integral gibt $2 pi integral_0^1 x sqrt(2) dif x = sqrt(2) pi$. #sym.checkmark Das falsche gäbe nur $pi$.

  #te[c] *Nein.* Bei einem Kreisring oder einem Hufeisen liegt er im Loch.

  #te[d] Die Masse wächst mit der Fläche, also um den Faktor $4$. $R^2$ wächst ebenfalls um $4$. Zusammen Faktor $16$: Das Trägheitsmoment geht mit $R^4$.
  #mit[Erst das kleine Stück beschreiben (Scheibe, Schale, Band), dann summieren. Wer das Stück versteht, muss die Formeln nicht auswendig lernen.]
]),
ex([Eine Fläche, zwei Drehachsen], [
  Die Fläche zwischen $y = 2x$ und $y = x^2$ rotiert
  #ta(
    [um die #box[$x$-Achse],],
    [um die #box[$y$-Achse].],
  )
  Berechne beide Volumen.
], [
  *Schnittpunkte:* $x^2 = 2x$, also $x = 0$ und $x = 2$. Dazwischen liegt die Gerade oben ($x = 1$: $2 > 1$).

  #te[a] Querschnitt ist ein Kreisring mit Aussenradius $2x$ und Innenradius $x^2$:
  $ V_x &= pi integral_0^2 [(2x)^2 - (x^2)^2] dif x \
    &= pi [4/3 x^3 - x^5/5]_0^2 \
    &= pi (32/3 - 32/5) = (64 pi)/15 approx 13.4. $
  #te[b] Schalen mit Radius $x$ und Höhe $2x - x^2$:
  $ V_y &= 2 pi integral_0^2 x (2x - x^2) dif x \
    &= 2 pi [2/3 x^3 - x^4/4]_0^2 \
    &= 2 pi (16/3 - 4) = (8 pi)/3 approx 8.38. $
  *Kontrolle mit Scheiben in $y$:* Aussen $x = sqrt(y)$, innen $x = y\/2$, $0 <= y <= 4$:
  $ V_y = pi integral_0^4 (y - y^2/4) dif y = pi (8 - 16/3) = (8 pi)/3. quad #sym.checkmark $
  #falle[In a) $(2x - x^2)^2$ integrieren. Beim Kreisring gilt $pi (R^2 - r^2)$, nicht $pi (R - r)^2$.]
]),
ex([Zwei Schwerpunkte], [
  #ta(
    [Bestimme den Schwerpunkt der Fläche zwischen $y = 4 - x^2$ und der #box[$x$-Achse].],
    [Aus einem Quadrat mit den Ecken $(0, 0)$, $(4, 0)$, $(4, 4)$, $(0, 4)$ wird ein Kreis mit Radius $1$ und Mittelpunkt $(3, 3)$ ausgestanzt. Wo liegt der Schwerpunkt des Restes?],
  )
], [
  #te[a] Nullstellen $x = plus.minus 2$. Die Fläche ist symmetrisch zur #box[$y$-Achse], also $x_S = 0$ ohne Rechnung.
  $ A = integral_(-2)^2 (4 - x^2) dif x = 2 [4x - x^3/3]_0^2 = 2 (8 - 8/3) = 32/3. $
  Der Schwerpunkt eines senkrechten Streifens liegt auf halber Höhe $f\/2$, also
  $ y_S &= 1/A integral_(-2)^2 f(x)/2 dot f(x) dif x = 1/(2A) dot 2 integral_0^2 (16 - 8x^2 + x^4) dif x \
    &= 1/A (32 - 64/3 + 32/5) = 3/32 dot 256/15 = 8/5. $
  Schwerpunkt $(0, 8/5)$. Plausibel: Die Höhe ist $4$, unten ist mehr Fläche, also liegt er unter der Mitte.

  #te[b] #idea[Das Loch ist eine Teilfläche mit *negativem* Inhalt.]
  Quadrat: $A_1 = 16$, Schwerpunkt $(2, 2)$. Loch: $A_2 = -pi$, Schwerpunkt $(3, 3)$.
  $ x_S = (16 dot 2 - pi dot 3)/(16 - pi) = (32 - 3 pi)/(16 - pi) approx 22.575/12.858 approx 1.756. $
  Wegen der Symmetrie zur Geraden $y = x$ ist $y_S = x_S$. Der Schwerpunkt rückt vom Loch weg. #sym.checkmark
  #mit[Reihenfolge: Symmetrie, Zerlegung in bekannte Teile, erst dann integrieren. Und immer prüfen, ob der Schwerpunkt auf die richtige Seite gerückt ist.]
]),
ex([Kegel und Schwimmring], [
  #ta(
    [Berechne das Massenträgheitsmoment eines homogenen Kegels (Grundkreisradius $R$, Höhe $h$, Masse $m$) bezüglich seiner Symmetrieachse.],
    [Ein Kreis mit Radius $a$ und Mittelpunkt $(R, 0)$, $R > a$, rotiert um die #box[$y$-Achse]. Berechne das Volumen des entstehenden Torus.],
    [Berechne die Oberfläche des Torus.],
  )
], fig: "ue_w13a", fw: 5.2cm, [
  #te[a] #idea[Den Kegel in dünne Scheiben schneiden. Für jede kennt man $dif I = 1/2 r^2 dif m$.]
  Spitze bei $z = 0$, dann ist der Radius auf der Höhe $z$ gleich $r(z) = R z\/h$. Mit $dif m = rho.alt pi r^2 dif z$:
  $ I &= integral 1/2 r^2 dif m = 1/2 rho.alt pi integral_0^h r(z)^4 dif z \
    &= 1/2 rho.alt pi R^4/h^4 integral_0^h z^4 dif z = 1/10 rho.alt pi R^4 h. $
  Mit $m = rho.alt dot 1/3 pi R^2 h$:
  $ I = 1/10 rho.alt pi R^4 h = 3/10 dot underbrace(1/3 rho.alt pi R^2 h, m) dot R^2 = 3/10 m R^2. $
  Plausibel: weniger als beim Zylinder ($1/2 m R^2$), weil mehr Masse nahe bei der Achse liegt.

  #te[b] Schalen mit Radius $x$. Die Höhe im Kreis ist $2 sqrt(a^2 - (x - R)^2)$, $x$ läuft von $R - a$ bis $R + a$:
  $ V = 2 pi integral_(R-a)^(R+a) x dot 2 sqrt(a^2 - (x - R)^2) dif x. $
  Substitution $u = x - R$, also $x = u + R$:
  $ V = 4 pi integral_(-a)^a (u + R) sqrt(a^2 - u^2) dif u
    = 4 pi underbrace(integral_(-a)^a u sqrt(a^2 - u^2) dif u, 0 thin "(ungerade)") + 4 pi R underbrace(integral_(-a)^a sqrt(a^2 - u^2) dif u, pi a^2\/2 thin "(Halbkreis)"). $
  $ V = 2 pi^2 R a^2. $
  #te[c] Kreis parametrisieren: $x = R + a cos t$, $y = a sin t$, $t in [0, 2 pi]$. Dann ist $dif s = sqrt(dot(x)^2 + dot(y)^2) dif t = a dif t$. Jedes Stück läuft auf einem Kreis mit Umfang $2 pi x$:
  $ O = integral 2 pi x dif s = 2 pi integral_0^(2 pi) (R + a cos t) a dif t = 2 pi a (2 pi R + 0) = 4 pi^2 R a. $
  #mit[Es ist $V = pi a^2 dot 2 pi R$ (Fläche mal Weg ihres Schwerpunkts) und $O = 2 pi a dot 2 pi R$ (Umfang mal Weg des Linienschwerpunkts). Das ist die *Guldinsche Regel*. Sie gilt für jede Fläche, die ihre Drehachse nicht schneidet, und eignet sich gut als Kontrolle.]
]),
ex([Das Serviettenring-Rätsel], [
  Durch die Mitte einer Kugel mit Radius $R$ wird ein zylindrisches Loch gebohrt. Der übrig bleibende Ring hat die Höhe $h$ (gemessen entlang der Bohrung).
  #ta(
    [Zeige: Das Volumen des Rings ist #dm[#dm[$display(V = (pi h^3)/6)$]]. Es hängt also gar nicht von $R$ ab!],
    [Zeige: Sein Trägheitsmoment um die Bohrachse ist #dm[#dm[$display(I = m (R^2 - 3/20 h^2))$]].],
    [Prüfe beide Formeln am Grenzfall $h = 2R$ (kein Loch).],
    [Ein Ring der Höhe $6 "cm"$ wird aus einer Orange gebohrt, ein anderer derselben Höhe aus der Erdkugel. Warum haben beide dasselbe Volumen?],
  )
  #tipp[Schalen mit Radius $r$ um die Bohrachse und Substitution $u = sqrt(R^2 - r^2)$.]
], fig: "ue_w13b", fw: 5cm, [
  #te[a] Sei $b$ der Radius der Bohrung. Am Rand der Bohrung gilt $b^2 + (h\/2)^2 = R^2$.

  Eine Schale mit Radius $r$ ($b <= r <= R$) hat die Höhe $2 sqrt(R^2 - r^2)$:
  $ V = integral_b^R 2 pi r dot 2 sqrt(R^2 - r^2) dif r. $
  Substitution $u = sqrt(R^2 - r^2)$, also $u^2 = R^2 - r^2$ und $u dif u = -r dif r$. Grenzen: $r = b -> u = h\/2$ und $r = R -> u = 0$:
  $ V = 4 pi integral_0^(h\/2) u dot u dif u = 4 pi dot 1/3 (h/2)^3 = (pi h^3)/6. $
  #te[b] Jede Schale hat überall den Abstand $r$ von der Achse, also $dif I = r^2 dif m$. Mit Dichte $rho.alt$ und derselben Substitution ($r^2 = R^2 - u^2$):
  $ I &= rho.alt integral_b^R r^2 dot 4 pi r sqrt(R^2 - r^2) dif r \
    &= 4 pi rho.alt integral_0^(h\/2) (R^2 - u^2) u^2 dif u \
    &= 4 pi rho.alt (R^2 h^3/24 - h^5/160) \
    &= underbrace(rho.alt (pi h^3)/6, m) (R^2 - 3/20 h^2). $
  (Kontrolle des zweiten Terms: $4 pi dot h^5/160 = (pi h^5)/40 = (pi h^3)/6 dot 6/40 h^2 = (pi h^3)/6 dot 3/20 h^2$.)

  #te[c] $h = 2R$: $V = pi/6 dot 8 R^3 = 4/3 pi R^3$, die ganze Kugel. #sym.checkmark
  $ I = m (R^2 - 3/20 dot 4 R^2) = m R^2 (1 - 3/5) = 2/5 m R^2, $
  das bekannte Trägheitsmoment der Kugel. #sym.checkmark

  #te[d] Je grösser die Kugel, desto grösser das Loch. Der Ring um die Erde hat einen riesigen Umfang, ist aber hauchdünn. Beide Effekte heben sich exakt auf: Auf der Höhe $z$ über der Mitte ist der Querschnitt ein Kreisring mit der Fläche
  $ pi (R^2 - z^2) - pi b^2 = pi (h^2/4 - z^2). $
  Darin kommt $R$ nicht mehr vor. Nach Cavalieri haben Körper mit gleichen Querschnitten auf jeder Höhe gleiches Volumen.

  Die Volumen sind gleich, die *Trägheitsmomente* nicht: In b) bleibt $R^2$ stehen.
  #mit[Grenzfälle sind die beste Kontrolle für Formeln mit Parametern. Eine Formel, die für $h = 2R$ nicht die Kugel liefert, ist sicher falsch.]
]),
)
