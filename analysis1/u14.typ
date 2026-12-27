#import "ueb.typ": *
#uebw(14, [Uneigentliche Integrale und gemischte Aufgaben], [Unbeschränkter Integrand, unendliches Intervall, Vergleichskriterium, Aufgaben über das ganze Semester.],
ex([Konvergent oder divergent?], [
  #ta(
    [Entscheide ohne lange Rechnung: #dm[#dm[$display(integral_0^1 1/sqrt(x) dif x)$]], #dm[#dm[$display(integral_1^oo 1/sqrt(x) dif x)$]], #dm[#dm[$display(integral_0^1 1/x^2 dif x)$]], #dm[#dm[$display(integral_1^oo 1/x^2 dif x)$]], #dm[#dm[$display(integral_0^oo 1/x^2 dif x)$]].],
    [Ist #dm[#dm[$display(integral_(-1)^1 1/x dif x = 0)$]], weil $1\/x$ ungerade ist?],
    [Folgt aus $f(x) -> 0$ für $x -> oo$, dass #dm[#dm[$display(integral_1^oo f(x) dif x)$]] konvergiert?],
    [Konvergiert #dm[#dm[$display(integral_2^oo 1/(ln x) dif x)$]]?],
  )
], [
  #te[a] #idea[$integral_0^1 x^(-p) dif x$ konvergiert für $p < 1$, $integral_1^oo x^(-p) dif x$ konvergiert für $p > 1$. Bei $p = 1$ divergieren beide.]
  - #dm[$integral_0^1 x^(-1\/2) dif x$]: $p = 1/2 < 1$, *konvergent* (Wert $2$).
  - #dm[$integral_1^oo x^(-1\/2) dif x$]: $p = 1/2 <= 1$, *divergent*.
  - #dm[$integral_0^1 x^(-2) dif x$]: $p = 2 >= 1$, *divergent*.
  - #dm[$integral_1^oo x^(-2) dif x$]: $p = 2 > 1$, *konvergent* (Wert $1$).
  - #dm[$integral_0^oo x^(-2) dif x$]: Beide Grenzen sind kritisch, also bei $1$ aufteilen. Der Teil bei $0$ divergiert, damit das ganze Integral. *Divergent.*

  #te[b] *Nein.* Bei $x = 0$ ist der Integrand unbeschränkt. Man muss dort aufteilen, und *beide* Teile müssen einzeln konvergieren. $integral_0^1 1\/x dif x$ divergiert, also divergiert das Integral. Das Symmetrie-Argument gilt nur, wenn das Integral überhaupt existiert.

  #te[c] *Nein.* $1\/x -> 0$, aber $integral_1^oo 1\/x dif x = oo$. Es kommt darauf an, *wie schnell* $f$ gegen $0$ geht.

  #te[d] Für $x >= 2$ ist $0 < ln x < x$, also $1/(ln x) > 1/x > 0$. Da schon $integral_2^oo 1\/x dif x$ divergiert, tut es das grössere Integral auch. *Divergent.*
  #mit[Bild im Kopf: $1\/x$ ist die Grenze. Im Unendlichen muss man *schneller* fallen als $1\/x$, bei $0$ *langsamer* explodieren als $1\/x$.]
]),
ex([Drei Werte berechnen], [
  Berechne mit sauberem Grenzwert:
  #grid(columns: (1fr, 1fr, 1fr),
    [a) #dm[#dm[$display(integral_0^oo x e^(-x) dif x)$]]], [b) #dm[#dm[$display(integral_0^2 1/sqrt(4 - x^2) dif x)$]]], [c) #dm[#dm[$display(integral_2^oo 1/(x^2 - 1) dif x)$]]])
], [
  #te[a] Bis $b$ integrieren (partiell), dann $b -> oo$:
  $ integral_0^b x e^(-x) dif x &= [-x e^(-x)]_0^b + integral_0^b e^(-x) dif x \
    &= -b e^(-b) - e^(-b) + 1 --> 0 - 0 + 1 = 1, $
  denn $b\/e^b -> 0$.

  #te[b] Kritisch ist $x = 2$. Mit $u = x\/2$ ist eine Stammfunktion $arcsin(x\/2)$:
  $ lim_(b -> 2^-) [arcsin(x/2)]_0^b = lim_(b -> 2^-) arcsin(b/2) = arcsin 1 = pi/2. $
  Der Integrand wird unendlich, die Fläche bleibt endlich.

  #te[c] Partialbrüche: #dm[#dm[$display(1/(x^2 - 1) = 1/2 (1/(x - 1) - 1/(x + 1)))$]].
  $ integral_2^b 1/(x^2 - 1) dif x &= 1/2 [ln(x - 1) - ln(x + 1)]_2^b \
    &= 1/2 ln((b - 1)/(b + 1)) - 1/2 ln(1/3) \
    &--> 1/2 ln 1 + 1/2 ln 3 = (ln 3)/2 approx 0.549. $
  #falle[In c) die Logarithmen einzeln gegen $oo$ laufen lassen und bei $oo - oo$ hängen bleiben oder «divergent» schreiben. Erst zu *einem* Logarithmus zusammenfassen, dann den Grenzwert nehmen.]
]),
ex([Parameter und zwei kritische Stellen], [
  #ta(
    [Für welche $p > 0$ konvergiert #dm[#dm[$display(integral_2^oo 1/(x (ln x)^p) dif x)$]]? Berechne den Wert im Konvergenzfall.],
    [Zeige, dass #dm[#dm[$display(integral_0^oo 1/(sqrt(x) (1 + x)) dif x)$]] konvergiert, und berechne es.],
  )
], [
  #te[a] Substitution $u = ln x$, $dif u = (dif x)\/x$. Grenzen: $ln 2$ und $oo$:
  $ integral_2^oo 1/(x (ln x)^p) dif x = integral_(ln 2)^oo u^(-p) dif u. $
  Das ist das bekannte Vergleichsintegral: konvergent genau für $p > 1$. Dann
  $ integral_(ln 2)^oo u^(-p) dif u = lim_(b -> oo) [u^(1-p)/(1 - p)]_(ln 2)^b = 0 - (ln 2)^(1-p)/(1 - p) = (ln 2)^(1-p)/(p - 1). $
  Für $p = 2$ ist das zum Beispiel $1\/(ln 2) approx 1.44$.

  #te[b] Kritisch sind $0$ (Integrand unbeschränkt) *und* $oo$. Aufteilen bei $1$ und vergleichen:
  - Auf $(0, 1]$: #dm[#dm[$display(1/(sqrt(x)(1 + x)) <= 1/sqrt(x))$]], konvergent ($p = 1/2 < 1$).
  - Auf $[1, oo)$: #dm[#dm[$display(1/(sqrt(x)(1 + x)) <= 1/(sqrt(x) dot x) = 1/x^(3\/2))$]], konvergent ($p = 3/2 > 1$).
  Wert mit $u = sqrt(x)$, $x = u^2$, $dif x = 2u dif u$:
  $ integral_0^oo 1/(u (1 + u^2)) dot 2u dif u = 2 integral_0^oo 1/(1 + u^2) dif u = 2 lim_(b -> oo) arctan b = 2 dot pi/2 = pi. $
  #mit[Bei jeder uneigentlichen Aufgabe zuerst *alle* kritischen Stellen notieren und dort aufteilen. Derselbe Term $sqrt(x)(1 + x)$ verhält sich bei $0$ wie $sqrt(x)$ und im Unendlichen wie $x^(3\/2)$.]
]),
ex([Alles in einer Aufgabe], [
  Sei $f(x) = x e^(-x^2\/2)$. Du darfst #dm[#dm[$display(integral_0^oo e^(-x^2\/2) dif x = sqrt(pi/2))$]] verwenden (Beweis in Aufgabe 14.5).
  #ta(
    [Bestimme Symmetrie, Asymptote, Extrema und Wendepunkte und skizziere den Graphen.],
    [Berechne den Inhalt der Fläche zwischen dem Graphen und der positiven #box[$x$-Achse].],
    [Diese unendlich lange Fläche rotiert um die #box[$y$-Achse]. Berechne das Volumen.],
    [Bestimme das Taylorpolynom vom Grad $5$ um $0$ und $f^((5))(0)$.],
    [Wie viele Lösungen hat $f(x) = 1/2$?],
  )
], [
  #te[a] *Symmetrie:* $f(-x) = -f(x)$, ungerade. *Asymptote:* $y = 0$ für $x -> plus.minus oo$, weil $e^(x^2\/2)$ schneller wächst als $x$.

  *Extrema:* Produkt- und Kettenregel:
  $ f'(x) = e^(-x^2\/2) + x dot (-x) e^(-x^2\/2) = (1 - x^2) e^(-x^2\/2). $
  Nullstellen $x = plus.minus 1$. Vorzeichenwechsel $+ -> -$ bei $1$: Maximum $(1, e^(-1\/2)) approx (1, 0.607)$. Aus der Symmetrie: Minimum $(-1, -e^(-1\/2))$.

  *Wendepunkte:*
  $ f''(x) = -2x e^(-x^2\/2) + (1 - x^2)(-x) e^(-x^2\/2) = x (x^2 - 3) e^(-x^2\/2). $
  Drei einfache Nullstellen, also drei Wendepunkte: $x = 0$ und $x = plus.minus sqrt(3)$ mit $f(sqrt(3)) = sqrt(3) e^(-3\/2) approx 0.386$.
  #bild("ue_w14", 8cm)
  #te[b] Die innere Ableitung steht schon da:
  $ integral_0^oo x e^(-x^2\/2) dif x = lim_(b -> oo) [-e^(-x^2\/2)]_0^b = 0 - (-1) = 1. $
  #te[c] Schalenmethode, dann partiell mit $x dot (x e^(-x^2\/2))$, denn die Stammfunktion des zweiten Faktors kennt man aus b):
  $ V &= 2 pi integral_0^oo x dot x e^(-x^2\/2) dif x \
    &= 2 pi (lim_(b -> oo) [-x e^(-x^2\/2)]_0^b + integral_0^oo e^(-x^2\/2) dif x) \
    &= 2 pi (0 + sqrt(pi/2)) = 2 pi sqrt(pi/2) approx 7.87. $
  #te[d] $e^u = 1 + u + u^2/2 + dots$ mit $u = -x^2\/2$, dann mal $x$:
  $ f(x) = x (1 - x^2/2 + x^4/8 - dots) quad => quad P_5(x) = x - x^3/2 + x^5/8. $
  $ f^((5))(0) = 5! dot 1/8 = 15. $
  #te[e] Das Maximum ist $0.607 > 1/2$. Auf $[0, 1]$ wächst $f$ von $0$ auf $0.607$, auf $[1, oo)$ fällt $f$ gegen $0$. Beide Male wird $1/2$ genau einmal angenommen (Zwischenwertsatz und Monotonie). Für $x < 0$ ist $f$ negativ. Also *zwei* Lösungen.
  #mit[So sehen offene Prüfungsaufgaben aus: eine Funktion, fünf Techniken. Die Teile helfen einander, hier liefert b) die Stammfunktion für c). Also immer zurückschauen, bevor man neu rechnet.]
]),
ex([Fakultäten für halbe Zahlen], [
  Für $s > 0$ sei #dm[#dm[$display(Gamma(s) = integral_0^oo t^(s-1) e^(-t) dif t)$]] (Gammafunktion).
  #ta(
    [Zeige, dass das Integral für jedes $s > 0$ konvergiert.],
    [Zeige $Gamma(s + 1) = s thin Gamma(s)$ und folgere $Gamma(n + 1) = n!$ für $n in NN$.],
    [Sei #dm[#dm[$display(G = integral_(-oo)^oo e^(-x^2) dif x)$]]. Berechne das Volumen unter der Glocke $z = e^(-(x^2 + y^2))$ auf zwei Arten: mit Schalen um die #box[$z$-Achse] und mit Querschnitten $y = "const"$. Folgere $G = sqrt(pi)$.],
    [Berechne $Gamma(1/2)$ und $Gamma(5/2)$. Leite auch $integral_0^oo e^(-x^2\/2) dif x = sqrt(pi/2)$ her.],
  )
  #tipp[a) Bei $1$ aufteilen. d) Substitution $t = x^2$.]
], [
  #te[a] Aufteilen bei $t = 1$:
  - Auf $(0, 1]$ ist $e^(-t) <= 1$, also $t^(s-1) e^(-t) <= t^(s-1) = 1\/t^(1-s)$. Wegen $s > 0$ ist $1 - s < 1$, also konvergent.
  - Auf $[1, oo)$: Die Exponentialfunktion schlägt jede Potenz, $t^(s-1) e^(-t\/2) -> 0$. Also gibt es eine Konstante $C$ mit $t^(s-1) e^(-t\/2) <= C$, und
  $ t^(s-1) e^(-t) <= C e^(-t\/2), quad integral_1^oo C e^(-t\/2) dif t = 2C e^(-1\/2) < oo. $
  #te[b] Partiell, $t^s$ ableiten und $e^(-t)$ integrieren:
  $ Gamma(s + 1) = integral_0^oo t^s e^(-t) dif t = underbrace([-t^s e^(-t)]_0^oo, 0) + s integral_0^oo t^(s-1) e^(-t) dif t = s thin Gamma(s). $
  Start: $Gamma(1) = integral_0^oo e^(-t) dif t = 1$. Dann $Gamma(2) = 1$, $Gamma(3) = 2 dot 1$, $Gamma(4) = 3 dot 2 dot 1$, allgemein $Gamma(n + 1) = n dot (n-1) dots.c 1 = n!$.

  #te[c] *Schalen:* Im Abstand $r$ von der #box[$z$-Achse] ist die Höhe $e^(-r^2)$:
  $ V = integral_0^oo 2 pi r e^(-r^2) dif r = pi lim_(b -> oo) [-e^(-r^2)]_0^b = pi. $
  *Querschnitte:* Für festes $y$ ist die Querschnittsfläche
  $ Q(y) = integral_(-oo)^oo e^(-x^2 - y^2) dif x = e^(-y^2) integral_(-oo)^oo e^(-x^2) dif x = e^(-y^2) dot G. $
  Nach Cavalieri ist $V = integral_(-oo)^oo Q(y) dif y = G dot integral_(-oo)^oo e^(-y^2) dif y = G^2$.

  Beide Rechnungen beschreiben denselben Körper: $G^2 = pi$, und weil $G > 0$ ist, $G = sqrt(pi)$.

  #te[d] Mit $t = x^2$, $dif t = 2x dif x$ und $t^(-1\/2) = 1\/x$:
  $ Gamma(1/2) = integral_0^oo t^(-1\/2) e^(-t) dif t = integral_0^oo 1/x e^(-x^2) dot 2x dif x = 2 integral_0^oo e^(-x^2) dif x = G = sqrt(pi). $
  Mit der Rekursion aus b):
  $ Gamma(5/2) = 3/2 dot Gamma(3/2) = 3/2 dot 1/2 dot Gamma(1/2) = (3 sqrt(pi))/4 approx 1.33. $
  Für das letzte Integral $x = sqrt(2) thin v$ setzen:
  $ integral_0^oo e^(-x^2\/2) dif x = sqrt(2) integral_0^oo e^(-v^2) dif v = sqrt(2) dot sqrt(pi)/2 = sqrt(pi/2). $
  #mit[$e^(-x^2)$ hat keine elementare Stammfunktion, trotzdem kennt man das Integral über ganz $RR$ exakt. Der Trick: Das Problem in eine Dimension höher heben, wo der Faktor $r$ der Schalenmethode die fehlende innere Ableitung liefert. Das ist die Glockenkurve der Statistik.]
]),
)
