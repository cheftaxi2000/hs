#import "ueb.typ": *
#uebw(5, [Fehlerrechnung, Mittelwertsatz, l'Hôpital, Extrema], [Fehlerfortpflanzung, Mittelwertsatz, Regel von Bernoulli–de l'Hôpital, Extremalaufgaben, komplexe Zahlen kartesisch.],
ex([Finde den Fehler], [
  #ta(
    [Jemand rechnet #dm[#dm[$display(lim_(x -> 0) (x^2 + 1)/(x + 2) = lim_(x -> 0) (2x)/1 = 0)$]]. Was ist falsch, und was ist der richtige Wert?],
    [Jemand sagt: «Bei #dm[#dm[$display(lim_(x -> oo) (x + sin x)/x)$]] liefert l'Hôpital #dm[#dm[$display(lim_(x -> oo) (1 + cos x)/1)$]]. Das existiert nicht, also existiert auch der ursprüngliche Grenzwert nicht.» Stimmt das?],
    [Für $f(x) = |x|$ auf $[-1, 1]$ ist die Sekantensteigung $0$. Gibt es eine Stelle mit $f'(x_0) = 0$? Widerspricht das dem Mittelwertsatz?],
    [Hat $f(x) = x^3$ in $x = 0$ ein Extremum, weil $f'(0) = 0$ ist?],
    [Für welche komplexen Zahlen $z$ gilt $z = overline(z)$, für welche $z = -overline(z)$?],
  )
], [
  #te[a] L'Hôpital gilt nur für $0\/0$ oder $plus.minus oo\/oo$. Hier ist der Zähler $1$ und der Nenner $2$. Man darf einfach einsetzen: Der Grenzwert ist $1/2$.

  #te[b] *Nein.* L'Hôpital sagt nur: *Wenn* der Grenzwert der Ableitungen existiert, ist er gleich dem gesuchten. Existiert er nicht, sagt die Regel gar nichts. Direkt:
  $ (x + sin x)/x = 1 + (sin x)/x --> 1 + 0 = 1. $
  #te[c] Es gibt keine solche Stelle: $f'(x)$ ist $-1$ für $x < 0$, $+1$ für $x > 0$ und existiert bei $0$ nicht. Kein Widerspruch, denn der Mittelwertsatz verlangt Differenzierbarkeit auf dem ganzen offenen Intervall $(-1, 1)$.

  #te[d] *Nein.* $x^3$ ist streng wachsend. $f'(x_0) = 0$ ist im Innern notwendig für ein Extremum, aber nicht hinreichend. Entscheidend ist, ob $f'$ das Vorzeichen *wechselt*. Hier ist $f'(x) = 3x^2 >= 0$ auf beiden Seiten.

  #te[e] Mit $z = x + i y$: $z = overline(z)$ heisst $y = -y$, also $y = 0$: $z$ ist *reell*. $z = -overline(z)$ heisst $x = -x$, also $x = 0$: $z$ ist *rein imaginär* (oder $0$).
  #mit[Vor jedem l'Hôpital die Form hinschreiben ($0\/0$ oder $oo\/oo$). Das kostet eine Sekunde und verhindert den häufigsten Fehler.]
]),
ex([Pendel und Division], [
  #ta(
    [Aus Länge und Schwingungsdauer eines Pendels berechnet man $g = 4 pi^2 L\/T^2$. Gemessen: $L = 1.000 "m"$ mit $plus.minus 2 "mm"$, $T = 2.00 "s"$ mit $plus.minus 0.01 "s"$. Wie gross ist der maximale relative und absolute Fehler von $g$? Welche Messung sollte man verbessern?],
    [Schreibe #dm[#dm[$display(z = (3 + 2i)/(1 - i))$]] in der Form $x + i y$ und berechne $|z|$ auf zwei Arten.],
  )
], [
  #te[a] $g$ ist ein Produkt von Potenzen. Relative Fehler werden mit dem Exponenten multipliziert und im schlimmsten Fall addiert:
  $ (Delta g)/g approx (Delta L)/L + 2 dot (Delta T)/T = 0.002/1 + 2 dot 0.01/2 = 0.2 % + 1 % = 1.2 %. $
  Mit $g = 4 pi^2 dot 1\/4 = 9.870 thin "m"\/"s"^2$ ist $Delta g approx 0.012 dot 9.87 approx 0.12 thin "m"\/"s"^2$. Also $g = (9.87 plus.minus 0.12) thin "m"\/"s"^2$.

  Der grösste Teil kommt von $T$. Abhilfe: $20$ Schwingungen messen und durch $20$ teilen, dann wird $Delta T$ zwanzigmal kleiner.

  #te[b] Mit dem konjugiert Komplexen des Nenners erweitern:
  $ z &= ((3 + 2i)(1 + i))/((1 - i)(1 + i)) \
    &= (3 + 3i + 2i + 2i^2)/(1 + 1) \
    &= (1 + 5i)/2 = 1/2 + 5/2 i. $
  *Betrag direkt:* #dm[#dm[$display(|z| = sqrt(1/4 + 25/4) = sqrt(26/4) = sqrt(26)/2)$]].

  *Betrag als Quotient:* #dm[#dm[$display(|z| = (|3 + 2i|)/(|1 - i|) = sqrt(13)/sqrt(2) = sqrt(26)/2)$]]. #sym.checkmark
  #mit[$|z\/w| = |z|\/|w|$ ist die schnellste Kontrolle für jede komplexe Division.]
]),
ex([Vier unbestimmte Formen], [
  Berechne:
  #grid(columns: (1fr, 1fr), row-gutter: 12pt,
    [a) #dm[#dm[$display(lim_(x -> 0) (e^x - 1 - x)/x^2)$]]], [b) #dm[#dm[$display(lim_(x -> 0^+) sqrt(x) ln x)$]]],
    [c) #dm[#dm[$display(lim_(x -> 1) (1/(ln x) - 1/(x - 1)))$]]], [d) #dm[#dm[$display(lim_(x -> 0) (cos x)^(1\/x^2))$]]])
], [
  #te[a] Form $0\/0$, nach einmal Ableiten wieder $0\/0$, also zweimal:
  $ lim_(x -> 0) (e^x - 1 - x)/x^2 = lim_(x -> 0) (e^x - 1)/(2x) = lim_(x -> 0) e^x/2 = 1/2. $
  #te[b] Form $0 dot (-oo)$. Als Bruch schreiben, der Logarithmus bleibt oben:
  $ lim_(x -> 0^+) (ln x)/x^(-1\/2) = lim_(x -> 0^+) (1/x)/(-1/2 x^(-3\/2)) = lim_(x -> 0^+) (-2 x^(1\/2)) = 0. $
  #te[c] Form $oo - oo$. Auf einen Bruch bringen, dann $0\/0$:
  $ 1/(ln x) - 1/(x - 1) &= (x - 1 - ln x)/((x - 1) ln x). $
  $ lim_(x -> 1) (x - 1 - ln x)/((x - 1) ln x) &= lim_(x -> 1) (1 - 1/x)/(ln x + (x - 1)/x) \
    &= lim_(x -> 1) (x - 1)/(x ln x + x - 1) quad ("mit" x "erweitert") \
    &= lim_(x -> 1) 1/(ln x + 1 + 1) = 1/2. $
  #te[d] Form $1^oo$. Mit $e^(ln dots)$ umschreiben und den Exponenten untersuchen:
  $ (cos x)^(1\/x^2) = e^((ln cos x)/x^2), quad
    lim_(x -> 0) (ln cos x)/x^2 = lim_(x -> 0) (-tan x)/(2x) = -1/2. $
  Der Grenzwert ist $e^(-1\/2) = 1\/sqrt(e)$.
  #falle[In d) am Schluss $-1/2$ als Antwort hinschreiben. Das ist nur der Exponent. Und bei l'Hôpital Zähler und Nenner *einzeln* ableiten, nicht mit der Quotientenregel.]
]),
ex([Der grösste Kegel in einer Kugel], [
  In eine Kugel mit Radius $R$ wird ein gerader Kreiskegel einbeschrieben (Spitze und Grundkreis liegen auf der Kugel).
  #ta(
    [Drücke das Kegelvolumen durch die Höhe $h$ aus. Welche $h$ sind möglich?],
    [Bestimme $h$ so, dass das Volumen maximal ist. Begründe, dass es ein globales Maximum ist.],
    [Welchen Anteil der Kugel füllt der Kegel dann?],
  )
], fig: "ue_w05", fw: 4.2cm, [
  #te[a] #idea[Zuerst das Volumen mit zwei Variablen $r$ und $h$, dann eine davon mit der Geometrie eliminieren.]
  Der Kugelmittelpunkt liegt im Abstand $h - R$ von der Grundfläche. Pythagoras im rechtwinkligen Dreieck (Mittelpunkt, Zentrum des Grundkreises, Randpunkt):
  $ r^2 + (h - R)^2 = R^2 quad => quad r^2 = 2 R h - h^2. $
  $ V(h) = 1/3 pi r^2 h = pi/3 (2 R h^2 - h^3), wide 0 <= h <= 2R. $
  #te[b] Ableiten und null setzen:
  $ V'(h) = pi/3 (4 R h - 3 h^2) = pi/3 h (4R - 3h) = 0 quad => quad h = 0 "oder" h = 4/3 R. $
  *Global:* $V$ ist stetig auf dem abgeschlossenen Intervall $[0, 2R]$, also gibt es ein Maximum. Kandidaten sind die Ränder und der kritische Punkt. Es ist $V(0) = 0$, $V(2R) = 0$ und $V(4R\/3) > 0$. Das Maximum liegt bei $h = 4/3 R$.

  #te[c] Mit $r^2 = 2R dot 4/3 R - 16/9 R^2 = 8/9 R^2$:
  $ V_max = 1/3 pi dot 8/9 R^2 dot 4/3 R = (32 pi)/81 R^3. $
  $ V_max/V_"Kugel" = ((32 pi)/81 R^3)/(4/3 pi R^3) = 32/81 dot 3/4 = 8/27 approx 29.6 %. $
  #mit[Die richtige Variable spart Arbeit. Mit $h$ ist $V$ ein Polynom. Mit $r$ hätte man eine Wurzel und zwei Fälle ($h = R plus.minus sqrt(R^2 - r^2)$).]
]),
ex([Eine Ungleichung und die Zahl $gamma$], [
  #ta(
    [Zeige mit dem Mittelwertsatz für alle $x > 0$: #dm[#dm[$display(x/(1 + x) < ln(1 + x) < x)$]].],
    [Folgere für alle $n in NN$, $n >= 1$: #dm[#dm[$display((1 + 1/n)^n < e < (1 + 1/n)^(n + 1))$]].],
    [Sei $c_n = 1 + 1/2 + 1/3 + dots + 1/n - ln n$. Zeige, dass $(c_n)$ monoton fällt und positiv ist. Was folgt daraus?],
    [Schätze ab, wie viele Glieder der harmonischen Reihe man braucht, bis die Summe $20$ übersteigt.],
  )
  #tipp[In a) $f(t) = ln(1 + t)$ auf $[0, x]$. In c) die Ungleichung aus a) mit $x = 1/n$ verwenden.]
], [
  #te[a] $f(t) = ln(1 + t)$ ist auf $[0, x]$ differenzierbar mit $f'(t) = 1\/(1 + t)$. Nach dem Mittelwertsatz gibt es ein $x_0 in (0, x)$ mit
  $ ln(1 + x) = f(x) - f(0) = f'(x_0) dot (x - 0) = x/(1 + x_0). $
  Aus $0 < x_0 < x$ folgt $1 < 1 + x_0 < 1 + x$, also
  $ x/(1 + x) < x/(1 + x_0) < x. $
  #te[b] Setze $x = 1/n$. Links steht $(1\/n)\/(1 + 1\/n) = 1\/(n + 1)$:
  $ 1/(n + 1) < ln(1 + 1/n) < 1/n. $
  Rechte Ungleichung mal $n$: $n ln(1 + 1/n) < 1$, also $(1 + 1/n)^n < e$. Linke Ungleichung mal $(n + 1)$: $1 < (n + 1) ln(1 + 1/n)$, also $e < (1 + 1/n)^(n + 1)$.

  #te[c] *Fallend:*
  $ c_(n + 1) - c_n = 1/(n + 1) - (ln(n + 1) - ln n) = 1/(n + 1) - ln(1 + 1/n) < 0 $
  nach der linken Ungleichung in b).

  *Positiv:* Addiere die rechte Ungleichung $ln(k + 1) - ln k < 1/k$ für $k = 1, dots, n$. Links ist es eine Teleskopsumme:
  $ ln(n + 1) - ln 1 < 1 + 1/2 + dots + 1/n. $
  Also $c_n > ln(n + 1) - ln n > 0$.

  Monoton fallend und nach unten beschränkt heisst *konvergent*. Der Grenzwert $gamma = lim c_n approx 0.5772$ heisst Euler-Mascheroni-Konstante. Bis heute weiss niemand, ob $gamma$ rational ist.

  #te[d] Für grosse $n$ ist die Summe ungefähr $ln n + gamma$:
  $ ln n + 0.577 approx 20 quad => quad n approx e^(19.423) approx 2.7 dot 10^8. $
  Die harmonische Reihe divergiert, aber extrem langsam: Für die Summe $20$ braucht es rund $270$ Millionen Glieder.
  #mit[Der Mittelwertsatz ist ein Werkzeug für *Ungleichungen*: Funktionsdifferenz als Ableitung an einer unbekannten Zwischenstelle schreiben und diese Ableitung abschätzen.]
]),
)
