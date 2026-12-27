#import "ueb.typ": *
#uebw(8, [Kurvendiskussion und ebene Kurven], [Extrema, Wendepunkte, Verhalten am Rand, explizite, implizite, parametrische und polare Darstellung.],
ex([Vom Graphen der Ableitung zur Funktion], [
  Das Bild zeigt den Graphen der *Ableitung* $f'$, nicht von $f$. Er berührt die #box[$x$-Achse] bei $x = 3$.
  #ta(
    [Wo wächst $f$, wo fällt $f$?],
    [Wo hat $f$ lokale Extrema?],
    [Wo hat $f$ Wendepunkte?],
    [Hat $f$ bei $x = 3$ ein Extremum?],
    [Folgt aus $f''(x_0) = 0$ immer, dass $x_0$ ein Wendepunkt ist?],
  )
], fig: "ue_w08a", fw: 5.4cm, [
  #te[a] $f$ wächst, wo $f' > 0$ ist: für $x > 0$ (bei $x = 3$ ist die Steigung kurz null, das stört das Wachsen nicht). $f$ fällt für $x < 0$.

  #te[b] Nur bei $x = 0$: Dort wechselt $f'$ von $-$ nach $+$, also ein lokales *Minimum*.

  #te[c] Wendepunkte von $f$ sind die Stellen, an denen $f'$ ein lokales Extremum hat (dann wechselt $f''$ das Vorzeichen). Das ist bei $x = 1$ (Maximum von $f'$) und bei $x = 3$ (Minimum von $f'$).

  #te[d] *Nein.* $f'(3) = 0$, aber $f'$ ist links und rechts davon positiv. Es ist ein *Sattelpunkt*: Wendepunkt mit waagrechter Tangente.

  #te[e] *Nein.* $f(x) = x^4$ hat $f''(0) = 0$, aber $f''(x) = 12x^2 >= 0$ wechselt das Vorzeichen nicht. Bei $0$ liegt ein Minimum.
  #mit[Nullstelle von $f'$ *mit* Vorzeichenwechsel: Extremum. Nullstelle *ohne* Vorzeichenwechsel: Sattelpunkt. Extremum von $f'$: Wendepunkt.]
]),
ex([Klassische Kurvendiskussion], [
  Untersuche $f(x) = x^3 - 6x^2 + 9x$: Nullstellen, Extrema, Wendepunkt, Gleichung der Wendetangente, Verhalten für $x -> plus.minus oo$. Skizziere den Graphen. Wie viele Lösungen hat $f(x) = 2$?
], [
  *Nullstellen:* $f(x) = x(x^2 - 6x + 9) = x(x - 3)^2$, also $x = 0$ (einfach, Graph schneidet) und $x = 3$ (doppelt, Graph berührt).

  *Extrema:* $f'(x) = 3x^2 - 12x + 9 = 3(x - 1)(x - 3)$, $f''(x) = 6x - 12$.
  - $x = 1$: $f''(1) = -6 < 0$, lokales Maximum $(1, 4)$.
  - $x = 3$: $f''(3) = 6 > 0$, lokales Minimum $(3, 0)$.

  *Wendepunkt:* $f''(x) = 0$ bei $x = 2$ mit Vorzeichenwechsel: $(2, 2)$.

  *Wendetangente:* $f'(2) = 12 - 24 + 9 = -3$, also $y = 2 - 3(x - 2) = -3x + 8$.

  *Ränder:* $x^3$ dominiert, also $f -> oo$ für $x -> oo$ und $f -> -oo$ für $x -> -oo$. Es gibt lokale, aber keine globalen Extrema.
  #bild("ue_w08b", 6.4cm)
  *Lösungen von $f(x) = 2$:* Die Gerade $y = 2$ liegt zwischen Minimalwert $0$ und Maximalwert $4$, sie schneidet den Graphen dreimal. Es gibt $3$ Lösungen (eine davon ist $x = 2$).
  #mit[Der Wendepunkt einer kubischen Funktion liegt immer genau in der Mitte zwischen Maximum und Minimum. Das ist eine gute Kontrolle: $(1 + 3)\/2 = 2$, $(4 + 0)\/2 = 2$.]
]),
ex([Darstellungen umwandeln], [
  #ta(
    [Bestimme Form und Lage der Kurve $r = 4 cos phi$.],
    [Welche Kurve ist $x = 2 cos t$, $y = 3 sin t$ mit $t in [0, 2 pi]$? In welcher Richtung wird sie durchlaufen?],
    [Schreibe die Gerade $x + y = 2$ in Polarkoordinaten und gib den Bereich von $phi$ an.],
    [Schreibe $x = t^2$, $y = t^3$ implizit. Was passiert bei $t = 0$?],
  )
], [
  #te[a] #idea[Mit $r$ multiplizieren, damit $r^2 = x^2 + y^2$ und $r cos phi = x$ entstehen.]
  $ r^2 &= 4 r cos phi \
    x^2 + y^2 &= 4x \
    (x - 2)^2 + y^2 &= 4. $
  Kreis mit Mittelpunkt $(2, 0)$ und Radius $2$. Er geht durch den Ursprung und wird für $phi in [-pi/2, pi/2]$ genau einmal durchlaufen.

  #te[b] $cos t = x\/2$, $sin t = y\/3$, eingesetzt in $cos^2 t + sin^2 t = 1$:
  $ x^2/4 + y^2/9 = 1. $
  Ellipse mit Halbachsen $2$ (in #box[$x$-Richtung]) und $3$ (in #box[$y$-Richtung]). Start $t = 0$: $(2, 0)$, dann $t = pi\/2$: $(0, 3)$. Also *gegen den Uhrzeigersinn*.

  #te[c] $x = r cos phi$, $y = r sin phi$ einsetzen:
  $ r (cos phi + sin phi) = 2 quad => quad r = 2/(cos phi + sin phi). $
  Es muss $r > 0$ sein, also $cos phi + sin phi = sqrt(2) sin(phi + pi/4) > 0$. Das gilt für $-pi/4 < phi < (3 pi)/4$. An den Grenzen geht $r -> oo$: Das sind die beiden Richtungen der Geraden.

  #te[d] $x^3 = t^6 = y^2$, also $y^2 = x^3$ mit $x >= 0$. Bei $t = 0$ ist der Geschwindigkeitsvektor $(2t, 3t^2) = (0, 0)$: Die Bewegung hält an. Der Punkt kommt von unten rechts, kehrt um und geht nach oben rechts weg. Die Kurve hat dort eine *Spitze*.
  #falle[Bei c) den Bereich von $phi$ vergessen. Zu einer Polardarstellung gehört immer, für welche Winkel sie gilt.]
]),
ex([Wie viele Lösungen hat $ln x = k x^2$?], [
  Sei #dm[#dm[$display(f(x) = (ln x)/x^2)$]].
  #ta(
    [Führe eine vollständige Kurvendiskussion durch (Definitionsbereich, Nullstellen, Ränder, Extrema, Wendepunkte, Skizze).],
    [Bestimme in Abhängigkeit von $k in RR$, wie viele Lösungen $ln x = k x^2$ hat.],
    [Für welches $k$ berühren sich die Graphen von $ln x$ und $k x^2$, und in welchem Punkt?],
  )
], [
  #te[a] *Definitionsbereich:* $x > 0$. *Nullstelle:* $ln x = 0$, also $x = 1$.

  *Ränder:* Für $x -> 0^+$ geht $ln x -> -oo$ und $1\/x^2 -> oo$, also $f -> -oo$. Das ist keine unbestimmte Form. Für $x -> oo$ gewinnt die Potenz: $f -> 0^+$. Asymptoten: $x = 0$ und $y = 0$.

  *Extrema:* Quotientenregel:
  $ f'(x) = (1/x dot x^2 - ln x dot 2x)/x^4 = (x - 2x ln x)/x^4 = (1 - 2 ln x)/x^3. $
  $f' = 0$ bei $ln x = 1/2$, also $x = sqrt(e) approx 1.65$. Davor ist $f' > 0$, danach $f' < 0$: Maximum mit
  $ f(sqrt(e)) = (1\/2)/e = 1/(2e) approx 0.184. $
  Wegen des Vorzeichens von $f'$ ist es das globale Maximum.

  *Wendepunkt:*
  $ f''(x) = (-2/x dot x^3 - (1 - 2 ln x) dot 3x^2)/x^6 = (-2 - 3 + 6 ln x)/x^4 = (6 ln x - 5)/x^4. $
  $f'' = 0$ bei $x = e^(5\/6) approx 2.30$ mit Vorzeichenwechsel von $-$ nach $+$. Wert: $(5\/6) e^(-5\/3) approx 0.157$.
  #bild("ue_w08c", 8.2cm)

  #te[b] #idea[Weil $x > 0$ ist, darf man durch $x^2$ teilen: $ln x = k x^2 <=> f(x) = k$. Man zählt also Schnittpunkte des Graphen mit der waagrechten Geraden $y = k$.]
  - $k > 1/(2e)$: *keine* Lösung.
  - $k = 1/(2e)$: *eine* Lösung ($x = sqrt(e)$).
  - $0 < k < 1/(2e)$: *zwei* Lösungen, eine links und eine rechts vom Maximum.
  - $k <= 0$: *eine* Lösung. Der Graph kommt von $-oo$ und bleibt nach $x = 1$ positiv, also wird jeder Wert $<= 0$ genau einmal angenommen.

  #te[c] Berühren entspricht dem Grenzfall $k = 1/(2e)$ im Punkt $(sqrt(e), 1/2)$. *Probe der Steigungen:* $(ln x)' = 1\/sqrt(e)$ und $2 k x = 2 dot 1/(2e) dot sqrt(e) = 1\/sqrt(e)$. #sym.checkmark
  #mit[«Wie viele Lösungen in Abhängigkeit von $k$?» löst man, indem man den Parameter *isoliert* und eine einzige Funktion diskutiert.]
]),
ex([Eine Münze rollt um eine Münze], [
  Ein Kreis mit Radius $1$ rollt aussen auf einem festen Kreis mit Radius $1$ um den Ursprung ab. Verfolgt wird der Punkt $P$ auf dem rollenden Kreis, der zu Beginn im Punkt $(1, 0)$ den festen Kreis berührt. $t$ ist der Winkel, unter dem man vom Ursprung aus den Mittelpunkt $M$ des rollenden Kreises sieht.
  #ta(
    [Zeige: $x(t) = 2 cos t - cos 2t$, $y(t) = 2 sin t - sin 2t$.],
    [Zeige, dass die Kurve vom Punkt $(1, 0)$ aus gesehen die Polardarstellung $r = 2(1 - cos phi)$ hat.],
    [Bestimme alle Punkte mit waagrechter und mit senkrechter Tangente. Was passiert bei $t = 0$?],
    [Wie oft hat sich die rollende Münze um sich selbst gedreht, wenn sie wieder am Start ist?],
  )
  #tipp[Rollen ohne Gleiten: Die abgerollten Bögen auf beiden Kreisen sind gleich lang.]
], fig: "ue_w08d", fw: 5.4cm, [
  #te[a] #idea[Die Bewegung zerlegen: Bahn des Mittelpunkts plus Lage von $P$ relativ zum Mittelpunkt.]
  Der Abstand der Mittelpunkte ist $1 + 1 = 2$, also $M = (2 cos t, 2 sin t)$.

  Auf dem festen Kreis ist der Bogen $1 dot t$ abgerollt, also auch auf dem rollenden. Von $M$ aus zeigt der Berührpunkt in Richtung $t + pi$. Der Punkt $P$ ist von dort um den Winkel $t$ weitergedreht (gleicher Drehsinn), zeigt also in Richtung $t + pi + t = 2t + pi$:
  $ vec(x, y) = vec(2 cos t, 2 sin t) + vec(cos(2t + pi), sin(2t + pi)) = vec(2 cos t - cos 2t, 2 sin t - sin 2t). $
  Probe: $t = 0$ gibt $(1, 0)$. #sym.checkmark

  #te[b] Ursprung nach $(1, 0)$ verschieben und $cos 2t = 2 cos^2 t - 1$, $sin 2t = 2 sin t cos t$ verwenden:
  $ x - 1 &= 2 cos t - 2 cos^2 t = 2(1 - cos t) cos t, \
    y &= 2 sin t - 2 sin t cos t = 2(1 - cos t) sin t. $
  Das hat genau die Form $r cos phi$, $r sin phi$ mit $phi = t$ und $r = 2(1 - cos phi)$. Die Kurve heisst *Kardioide* (Herzkurve).

  #te[c] Ableiten:
  $ dot(x) &= -2 sin t + 2 sin 2t = 2 sin t (2 cos t - 1), \
    dot(y) &= 2 cos t - 2 cos 2t = -4 cos^2 t + 2 cos t + 2 = -2 (2 cos t + 1)(cos t - 1). $
  *Waagrecht* ($dot(y) = 0$, $dot(x) != 0$): $cos t = -1/2$, also $t = (2 pi)/3, (4 pi)/3$. Punkte $(-1/2, plus.minus (3 sqrt(3))/2)$.

  *Senkrecht* ($dot(x) = 0$, $dot(y) != 0$): $cos t = 1/2$, also $t = pi/3, (5 pi)/3$ mit den Punkten $(3/2, plus.minus sqrt(3)/2)$, und $sin t = 0$ mit $t = pi$: Punkt $(-3, 0)$.

  *Bei $t = 0$* sind beide Ableitungen null, die Kurve hat dort eine *Spitze*. $P$ berührt den festen Kreis und steht einen Moment still. (Allgemein ist beim Rollen der Berührpunkt momentan in Ruhe.)

  #te[d] Die Richtung von $M$ nach $P$ ist $2t + pi$. Während $t$ von $0$ bis $2 pi$ läuft, dreht sie sich um $4 pi$: *zweimal*, obwohl beide Umfänge gleich lang sind. Eine Umdrehung kommt vom Abrollen, die zweite vom Umrunden.
  #mit[Rollkurven: Mittelpunktsbahn $+$ Drehung. Mit derselben Zerlegung bestimmst du in der Dynamik Geschwindigkeiten starrer Körper.]
]),
)
