#import "lib.typ": *
#set heading(numbering: none)
#show heading.where(level: 2): it => block(sticky: true, above: 1.8em, below: 0.9em, text(font: sans, size: 14.5pt, weight: "bold", it.body))

= Resümee für die Prüfung

#text(size: 9.5pt, style: "italic")[Das ganze Semester auf wenigen Seiten, Woche für Woche in der Reihenfolge der Vorlesung. Pro Woche: was man können muss, die Formeln, das Vorgehen und die typischen Fallen. Die Zahl in Klammern ist das Kapitel im Skript, in dem alles ausführlich steht. Wer dieses Resümee sicher beherrscht und die Basisprüfung in Kapitel 14 selbständig lösen kann, ist gut vorbereitet.]

#let rs(n, title, body) = block(width: 100%, breakable: true, spacing: 1.1em, {
  block(width: 100%, fill: cbl, inset: (x: 8pt, y: 4pt), radius: (top: 3pt), sticky: true, below: 0pt,
    text(font: sans, size: 9.5pt, weight: "bold", fill: white)[Woche #n · #title])
  block(width: 100%, stroke: 0.6pt + cbl, inset: (x: 9pt, top: 7pt, bottom: 8pt), radius: (bottom: 3pt), above: 0pt,
    { set text(size: 9.5pt); set par(spacing: 0.75em); body })
})
#let fall(t) = text(fill: crd, weight: "bold")[#t]

#rs(1, [Folgen, Reihen und Grenzwerte (1)])[
  - *Konvergenz:* $a_n -> L$, wenn für jedes $epsilon > 0$ ein $N$ existiert mit $|a_n - L| < epsilon$ für alle $n > N$.
  - Konvergent $=>$ beschränkt. Monoton *und* beschränkt $=>$ konvergent. Umkehrungen falsch ($(-1)^n$ ist beschränkt, aber divergent).
  - *Rechenregeln:* Grenzwerte von Summe, Produkt, Quotient (Nenner $!= 0$) sind Summe, Produkt, Quotient der Grenzwerte. Sandwich: $a_n <= b_n <= c_n$ und $a_n, c_n -> L$ $=>$ $b_n -> L$.
  - *Standardgrenzwerte:* $q^n -> 0$ ($|q| < 1$), $root(n, n) -> 1$, $root(n, a) -> 1$, $(1 + x\/n)^n -> e^x$, $ln n << n^a << q^n << n! << n^n$.
  - *Vorgehen bei Brüchen:* höchste Potenz von $n$ in Zähler und Nenner ausklammern. Bei $sqrt(dots) - sqrt(dots)$: mit der Summe erweitern (3. binomische Formel). Bei $f^g$: $e^(g ln f)$.
  - *Arithmetisch:* $a_n = a_0 + n d$, $sum_(k=1)^n k = n(n+1)\/2$. *Geometrisch:* $sum_(k=0)^(n-1) q^k = (1 - q^n)\/(1 - q)$, $sum_(k=0)^oo q^k = 1\/(1-q)$ für $|q| < 1$.
  - #fall[Falle:] $1^oo$ ist _nicht_ $1$: $(1 + 1\/n)^n -> e$. Unbestimmte Formen nie direkt «ausrechnen».
]

#rs(2, [Funktionen, Grenzwerte, Stetigkeit (2)])[
  - *Definitionsbereich:* Nenner $!= 0$, unter gerader Wurzel $>= 0$, im $ln$ $> 0$, $arcsin, arccos$: Argument in $[-1, 1]$.
  - *Wertebereich:* aus Graph, Monotonie, Extrema und Grenzwerten an den Rändern.
  - *Trigonometrie:* $sin^2 + cos^2 = 1$, $sin 2x = 2 sin x cos x$, $cos 2x = cos^2 x - sin^2 x$, $cos^2 x = (1 + cos 2x)\/2$. Werte bei $0, pi\/6, pi\/4, pi\/3, pi\/2$ auswendig.
  - *Symmetrie:* gerade $f(-x) = f(x)$, ungerade $f(-x) = -f(x)$. Ungerade über $[-a, a]$ integriert gibt $0$.
  - *Wichtige Grenzwerte:* $display(lim_(x->0) (sin x)/x = 1)$, $display(lim_(x->0) (e^x - 1)/x = 1)$, $display(lim_(x->0) (ln(1+x))/x = 1)$, $display(lim_(x->0) (1 - cos x)/x^2 = 1/2)$.
  - *Stetig in $c$:* $lim_(x -> c^-) f = lim_(x -> c^+) f = f(c)$. Bei abschnittsweise definierten Funktionen mit Parameter: beide einseitigen Grenzwerte gleichsetzen.
  - #fall[Falle:] Ein Grenzwert kann existieren, obwohl $f(c)$ nicht definiert ist (hebbare Lücke).
]

#rs(3, [Zwischenwertsatz, Transformationen, Umkehrfunktion, Asymptoten (3)])[
  - *Zwischenwertsatz:* $f$ stetig auf $[a, b]$ nimmt jeden Wert zwischen $f(a)$ und $f(b)$ an. Vorzeichenwechsel $=>$ Nullstelle. Typisch: «Wie viele Lösungen hat $f(x) = g(x)$?» $->$ $h = f - g$ betrachten.
  - *Extremwertsatz:* stetig auf abgeschlossenem, beschränktem $[a, b]$ $=>$ Maximum und Minimum werden angenommen.
  - *Transformationen:* $f(x - a)$ verschiebt nach rechts, $f(x) + b$ nach oben, $f(k x)$ staucht in $x$-Richtung um $1\/k$, $d dot f(x)$ streckt in $y$-Richtung. Innen wirkt umgekehrt, aussen direkt.
  - *Definitionsbereich einer Verkettung:* $D(f compose h) = {x in D(h) | h(x) in D(f)}$.
  - *Injektiv* (jeder Wert höchstens einmal, streng monoton genügt), *surjektiv* (jeder Wert der Zielmenge wird getroffen), *bijektiv* = beides = umkehrbar.
  - *Umkehrfunktion:* $y = f(x)$ nach $x$ auflösen, dann $x$ und $y$ tauschen. $D(f^(-1)) = W(f)$. Graph an $y = x$ spiegeln.
  - *Asymptoten:* vertikal bei Nennernullstellen (die nicht wegkürzen); waagrecht/schief über Polynomdivision: $f = g + r\/q$ mit $r\/q -> 0$ $=>$ $g$ ist Asymptote.
]

#rs(4, [Die Ableitung (4)])[
  - $display(f'(x_0) = lim_(h -> 0) (f(x_0 + h) - f(x_0))/h)$: Steigung der Tangente, momentane Änderungsrate.
  - *Regeln:* $(u v)' = u' v + u v'$, $(u\/v)' = (u' v - u v')\/v^2$, $(f(g(x)))' = f'(g(x)) g'(x)$, $(f^(-1))'(y) = 1\/f'(f^(-1)(y))$.
  - *Tabelle:* $(x^n)' = n x^(n-1)$, $(e^x)' = e^x$, $(ln x)' = 1\/x$, $(sin x)' = cos x$, $(cos x)' = -sin x$, $(tan x)' = 1 + tan^2 x$, $(arctan x)' = 1\/(1 + x^2)$, $(arcsin x)' = 1\/sqrt(1 - x^2)$, $(a^x)' = a^x ln a$.
  - *$f(x)^(g(x))$:* immer als $e^(g ln f)$ schreiben, dann Kettenregel.
  - *Tangente / lineare Ersatzfunktion:* $t(x) = f(x_0) + f'(x_0)(x - x_0)$. Näherungen: $sin x approx x$, $e^x approx 1 + x$, $(1 + x)^r approx 1 + r x$.
  - #fall[Falle:] Nicht differenzierbar an Knicken ($|x|$ bei $0$) und an senkrechten Tangenten ($root(3, x)$ bei $0$).
]

#rs(5, [Differentiale, Extremwerte, komplexe Zahlen (5)])[
  - *Fehlerrechnung:* $Delta f approx f'(x) Delta x$. Relativer Fehler von $x^n$: $n$-mal der relative Fehler von $x$.
  - *Mittelwertsatz:* $f'(xi) = (f(b) - f(a))\/(b - a)$ für ein $xi in (a, b)$. Folgerung: $f' = 0$ auf einem Intervall $=>$ $f$ konstant; $f' = g'$ $=>$ $f - g$ konstant.
  - *Bernoulli–de l'Hôpital:* nur bei $0\/0$ oder $oo\/oo$: $lim f\/g = lim f'\/g'$. $0 dot oo$ als Bruch schreiben, $oo - oo$ auf einen Bruch bringen, $1^oo, 0^0, oo^0$ über $e^(g ln f)$.
  - *Globale Extrema auf $[a, b]$:* Kandidaten sind $f' = 0$, Stellen ohne Ableitung und die Ränder; alle einsetzen und vergleichen.
  - *Extremalaufgabe:* Zielgrösse aufschreiben, Nebenbedingung nach einer Variablen auflösen und einsetzen, ableiten, Ränder prüfen.
  - *Komplexe Zahlen:* $z = x + i y$, $i^2 = -1$, $Re z = x$, $Im z = y$ (ohne $i$). $overline(z) = x - i y$, $z overline(z) = |z|^2$. Division: mit $overline(z_2)$ erweitern. Gleichungen: Real- und Imaginärteil vergleichen.
]

#rs(6, [Polarform, Eulerformel, Wurzeln (6)])[
  - $z = r e^(i phi) = r (cos phi + i sin phi)$, $r = |z| = sqrt(x^2 + y^2)$, $tan phi = y\/x$ *mit Quadrantenkorrektur* (Skizze!). $x = r cos phi$, $y = r sin phi$.
  - *Euler:* $e^(i phi) = cos phi + i sin phi$, $e^(i pi) = -1$, $cos phi = (e^(i phi) + e^(-i phi))\/2$, $sin phi = (e^(i phi) - e^(-i phi))\/(2i)$.
  - *Multiplizieren:* Beträge multiplizieren, Winkel addieren. *Dividieren:* Beträge dividieren, Winkel subtrahieren.
  - *Potenz (Moivre):* $z^n = r^n e^(i n phi)$. Trick: $cos 3 phi$, $sin 3 phi$ aus $(cos phi + i sin phi)^3$.
  - *$n$-te Wurzeln:* $z_k = root(n, r) e^(i (phi + 2 pi k)\/n)$, $k = 0, dots, n - 1$: $n$ Punkte auf einem regelmässigen $n$-Eck.
  - *Gebiete:* $|z - z_0| = r$ Kreis, $|z - a| = |z - b|$ Mittelsenkrechte, $arg z = alpha$ Strahl.
  - #fall[Falle:] $arctan(y\/x)$ liefert nur Winkel in $(-pi\/2, pi\/2)$; für $x < 0$ muss man $pi$ addieren.
]

#rs(7, [Polynome, $exp$, $ln$, Grössenordnungen (7)])[
  - *Fundamentalsatz:* Grad $n$ $=>$ genau $n$ komplexe Nullstellen mit Vielfachheit. Reelle Koeffizienten: nicht reelle Nullstellen kommen in konjugierten Paaren, ihre Anzahl ist gerade; ungerader Grad $=>$ mindestens eine reelle Nullstelle.
  - *Quadratische Gleichung* (auch komplex): $z = (-b plus.minus sqrt(b^2 - 4 a c))\/(2a)$; komplexe Wurzel aus der Diskriminante über Polarform oder $(u + i v)^2 = D$.
  - *Polynomdivision:* bekannte Nullstelle $x_1$ abspalten: $p(x) = (x - x_1) q(x)$. Ganzzahlige Nullstellen teilen das Absolutglied.
  - *$exp$ und $ln$:* $e^(a + b) = e^a e^b$, $ln(a b) = ln a + ln b$, $ln(a^r) = r ln a$, $a^x = e^(x ln a)$.
  - *Hyperbelfunktionen:* $cosh x = (e^x + e^(-x))\/2$, $sinh x = (e^x - e^(-x))\/2$, $cosh^2 - sinh^2 = 1$, $(sinh)' = cosh$, $(cosh)' = sinh$.
  - *Landau:* $f = o(g)$ heisst $f\/g -> 0$ ($g$ wächst wesentlich schneller), $f = O(g)$ heisst $f\/g$ beschränkt. Für $x -> oo$: $ln x << x^a << e^x$; Ersetzungen wie $t = sqrt(x)$ helfen.
]

#rs(8, [Kurvendiskussion und ebene Kurven (8)])[
  - *Rezept Kurvendiskussion:* $D$, Symmetrie, Nullstellen, Pole und Asymptoten, $f'$ (Monotonie, Extrema), $f''$ (Krümmung, Wendepunkte), Skizze.
  - $f' > 0$ wachsend. $f'' > 0$ konvex (Linkskurve, Minimum), $f'' < 0$ konkav. Wendepunkt: $f''$ wechselt das Vorzeichen.
  - Ist $f'(xi) = dots = f^((n-1))(xi) = 0 != f^((n))(xi)$: $n$ gerade $=>$ Extremum, $n$ ungerade $=>$ Terrassenpunkt.
  - *Darstellungsformen:* explizit $y = f(x)$, implizit $F(x, y) = 0$, parametrisch $(x(t), y(t))$, polar $r = r(phi)$ mit $x = r cos phi$, $y = r sin phi$.
  - *Umwandeln:* Parameter eliminieren ($cos^2 + sin^2 = 1$ benutzen), Polar $->$ kartesisch über $r^2 = x^2 + y^2$.
  - *Wichtige Kurven:* Kreis $(x_0 + R cos t, y_0 + R sin t)$, Ellipse $(a cos t, b sin t)$, Zykloide $(R(t - sin t), R(1 - cos t))$, Spiralen $r = a phi$.
]

#rs(9, [Krümmung und das bestimmte Integral (9)])[
  - *Parameterkurve:* Tangentenvektor $(dot(x), dot(y))$, Normalenvektor $(-dot(y), dot(x))$, Steigung $dot(y)\/dot(x)$. Explizit: Tangente $(1, f')$, Normale $(-f', 1)$.
  - *Krümmung:* $display(k = (dot(x) dot.double(y) - dot.double(x) dot(y))/(dot(x)^2 + dot(y)^2)^(3\/2))$, explizit $display(k = (f'')/(1 + f'^2)^(3\/2))$. $k > 0$ Linkskurve. Radius $R = 1\/|k|$, Mittelpunkt (Evolute) $= "Punkt" + R dot "Einheitsnormale"$ zur Innenseite.
  - Streckung der Kurve um $lambda$ $=>$ Krümmung $k\/lambda$.
  - *Integral:* Grenzwert von Riemann-Summen, Fläche mit Vorzeichen. $integral_a^b (alpha f + beta g) = alpha integral f + beta integral g$, $integral_a^b = - integral_b^a$.
  - *Mittelwertsatz der Integralrechnung:* $integral_a^b f dif x = f(xi)(b - a)$ für ein $xi in [a, b]$ ($f$ stetig).
  - *Hauptsatz:* $integral_a^b f dif x = F(b) - F(a)$ mit $F' = f$, und $display(dif/(dif x) integral_(h(x))^(g(x)) f(t) dif t = f(g(x)) g'(x) - f(h(x)) h'(x))$.
  - Zwei Stammfunktionen unterscheiden sich um eine Konstante; $F - G$ mit $f - g = c$ ist linear: $c x + d$.
]

#rs(10, [Integrationsmethoden (10)])[
  - *Partielle Integration:* $integral u' v = u v - integral u v'$. Abzuleiten wählt man nach LIATE (Log, inverse Trig, algebraisch, Trig, Exponential). Bumerang ($e^x sin x$): zweimal, dann nach $I$ auflösen. Wenn der zweite Schritt den ersten rückgängig macht, entsteht nur $I = I$.
  - *Substitution:* $integral f(g(x)) g'(x) dif x = integral f(u) dif u$ mit $u = g(x)$. #fall[Grenzen mitsubstituieren!] Muster $integral f'\/f = ln|f|$, $integral x e^(-x^2) = -1/2 e^(-x^2)$.
  - *Potenzen von $sin$, $cos$:* ungerade Potenz $->$ ein Faktor abspalten und $u = cos x$ bzw. $u = sin x$; gerade $->$ $cos^2 x = (1 + cos 2x)\/2$; zwischen Vielfachen von $pi\/2$: $integral sin^n = (n-1)\/n integral sin^(n-2)$.
  - *Rationale Funktionen:* (1) Zählergrad $>=$ Nennergrad: Polynomdivision. (2) Nenner faktorisieren. (3) Partialbrüche $A\/(x - a)$, $B\/(x - a)^2$, $(C x + D)\/(x^2 + p x + q)$. (4) Integrieren: $ln$, $-1\/(x-a)$, $arctan$.
  - *Standard:* $integral 1\/(1 + x^2) = arctan x$, $integral 1\/sqrt(1 - x^2) = arcsin x$, $integral ln x = x ln x - x$, $integral tan x = -ln|cos x|$.
]

#rs(11, [Flächen, Bogenlängen, Reihen und Potenzreihen (11)])[
  - *Flächen:* zwischen Graphen $integral |f - g| dif x$ (Schnittpunkte suchen, Vorzeichen!). Parameterform $integral y dot(x) dif t$ bzw. $integral x dot(y) dif t$. Sektorformel $display(1/2 integral (x dot(y) - y dot(x)) dif t = 1/2 integral r^2 dif phi)$.
  - *Bogenlänge:* $display(integral sqrt(dot(x)^2 + dot(y)^2) dif t = integral sqrt(1 + f'^2) dif x = integral sqrt(r^2 + r'^2) dif phi)$. Oft wird der Radikand ein vollständiges Quadrat.
  - *Reihen:* $a_k -> 0$ ist notwendig, nicht hinreichend ($sum 1\/k = oo$). $sum 1\/k^p$ konvergiert genau für $p > 1$.
  - *Kriterien:* Vergleich (Majorante/Minorante), Quotient $|a_(k+1)\/a_k| -> L$, Wurzel $root(k, |a_k|) -> L$: $L < 1$ konvergent, $L > 1$ divergent, $L = 1$ keine Aussage. Leibniz: alternierend, monoton fallende Nullfolge $=>$ konvergent.
  - *Potenzreihe* $sum a_k (x - x_0)^k$: $display(rho = lim |a_k/a_(k+1)| = 1/(lim root(k, |a_k|)))$. Konvergent für $|x - x_0| < rho$, divergent für $|x - x_0| > rho$, Randpunkte einzeln prüfen.
  - #fall[Falle:] Bei $sum c_k (4x)^k$ gehört $4^k$ zu $a_k$. Bei $sum c_k x^(2k)$ ist der Radius $sqrt(rho_c)$. Summe zweier Reihen: sicher nur im Durchschnitt der offenen Intervalle.
]

#rs(12, [Taylorpolynome und Taylorreihen (12)])[
  - *Taylorpolynom:* $display(T_n (x) = sum_(k=0)^n (f^((k))(x_0))/(k!) (x - x_0)^k)$, Restglied $display(R_n = (f^((n+1))(xi))/((n+1)!) (x - x_0)^(n+1))$.
  - *Bekannte Reihen um 0:* $e^x = sum x^k\/k!$, $sin x = sum (-1)^k x^(2k+1)\/(2k+1)!$, $cos x = sum (-1)^k x^(2k)\/(2k)!$, $1\/(1-x) = sum x^k$ ($|x| < 1$), $ln(1 + x) = sum_(k>=1) (-1)^(k+1) x^k\/k$ ($-1 < x <= 1$), $arctan x = sum (-1)^k x^(2k+1)\/(2k+1)$.
  - *Binomialreihe:* $(1 + z)^alpha = sum binom(alpha, k) z^k$ für $|z| < 1$, $binom(alpha, k) = alpha (alpha-1) dots.c (alpha-k+1)\/k!$. Beispiel: $a_6$ von $sqrt(1 + 4x^3)$ ist $binom(1\/2, 2) 4^2 = -2$.
  - *Reihen bauen:* einsetzen ($x -> -x^2$), multiplizieren (nur bis zur gesuchten Ordnung), gliedweise ableiten/integrieren. $a_k$ ablesen und $f^((k))(0) = k! a_k$.
  - *Grenzwerte:* Taylor einsetzen, die niedrigste nicht verschwindende Potenz entscheidet.
  - Konvergenzradius = Abstand von $x_0$ zur nächsten (auch komplexen) Singularität: $1\/(1 + x^2)$ hat $rho = 1$ wegen $plus.minus i$.
]

#rs(13, [Volumen, Oberflächen, Schwerpunkte, Trägheitsmomente (13)])[
  - *Muster:* kleines Stück skizzieren, seinen Beitrag aufschreiben, integrieren. Welches Gebiet dreht sich, um welche Achse?
  - *Volumen:* Cavalieri $V = integral A(z) dif z$. Scheiben $V_x = pi integral f^2 dif x = pi integral y^2 dot(x) dif t$, $V_y = pi integral x^2 dif y$. Schalen $V_y = 2 pi integral x f(x) dif x$, $V_x = 2 pi integral y x dif y$.
  - *Oberfläche:* $O_x = 2 pi integral |y| dif s$, $O_y = 2 pi integral |x| dif s$, $dif s = sqrt(dot(x)^2 + dot(y)^2) dif t$. #fall[Nicht $dif x$!] Kugelkappe: $2 pi r h$.
  - *Schwerpunkt:* $display(x_S = 1/A integral x H(x) dif x)$, $display(y_S = 1/A integral y B(y) dif y)$; unter einem Graphen $y_S = 1\/(2A) integral f^2 dif x$. Teilflächen $x_S = sum A_i x_i \/ sum A_i$. Mit Dichte: $x_S = 1\/M integral x dif m$, $dif m = rho dif V$. Symmetrie zuerst!
  - *Trägheitsmoment:* $I_y = integral x^2 dif A$ ($"m"^4$) bzw. $integral x^2 dif m$ ($"kg m"^2$), $I_x = integral y^2 dif A$, polar $I_0 = I_x + I_y$. Rotationskörper um die eigene Achse: $Theta_x = (pi rho)\/2 integral f^4 dif x$. Energie $E = 1/2 I omega^2$.
  - Rechteck $b h^3\/12$ (Schwerachse), Vollzylinder $1/2 m R^2$, Ring $m R^2$, Quadrat um Diagonale $m s^2\/12$.
]

#rs(14, [Uneigentliche Integrale (14)])[
  - Erst mit endlicher Grenze rechnen, dann den Grenzwert: $display(integral_a^oo f = lim_(R -> oo) integral_a^R f)$, $display(integral_a^b f = lim_(t -> b^-) integral_a^t f)$ bei Pol in $b$.
  - Pol im Inneren oder zwei unendliche Grenzen: aufteilen, *jeder Teil muss einzeln konvergieren*. Nicht symmetrisch $lim integral_(-R)^R$ rechnen.
  - $integral_1^oo x^(-a) dif x < oo <=> a > 1$, $integral_0^1 x^(-a) dif x < oo <=> a < 1$. Vergleichskriterium: $0 <= f <= g$ und $integral g < oo$ $=>$ $integral f < oo$; $f >= g >= 0$ und $integral g = oo$ $=>$ $integral f = oo$.
  - Oszillation ($integral_0^oo sin x$): Grenzwert existiert nicht, also divergent, obwohl nichts unendlich wird.
  - Gabriels Horn: Volumen $pi$, Oberfläche unendlich.
]

== Typische Prüfungsaufgaben und der erste Schritt

#table(columns: (1.1fr, 2fr), stroke: (x, y) => (bottom: 0.4pt + luma(190)), inset: (x: 5pt, y: 5pt), align: (left, left),
  table.header([*Aufgabe*], [*Erster Schritt*]),
  [Grenzwert einer Folge], [Höchste Potenz ausklammern; Wurzeldifferenz erweitern; $f^g = e^(g ln f)$.],
  [Grenzwert $x -> 0$], [Taylor einsetzen oder l'Hôpital (nur $0\/0$, $oo\/oo$).],
  [Definitionsbereich], [Nenner, Wurzel, $ln$ einzeln; bei Verkettungen $h(x) in D(f)$.],
  [Asymptote für $x -> oo$], [Polynomdivision oder $u = x + 1$ substituieren.],
  [Tangente an Polarkurve], [$x = r cos phi$, $y = r sin phi$, $m = y'\/x'$, $y = m(x - x_P) + y_P$.],
  [Bogenlänge polar], [$sqrt(r^2 + r'^2)$ vereinfachen ($sqrt(phi^2) = phi$ für $phi >= 0$), dann substituieren.],
  [Koeffizient einer Reihe], [Bekannte Reihe einsetzen (Binomialreihe), Exponent vergleichen.],
  [Konvergenzradius], [$a_k$ inklusive aller Konstanten vor $x^k$, dann Quotient.],
  [Nullstellen von Polynomen], [Konjugierte Partner ergänzen, Plätze zählen.],
  [Rotationsvolumen], [Skizze; Scheiben oder Schalen; Radius im Quadrat.],
  [Oberfläche], [$2 pi dot "Abstand zur Achse" dot dif s$.],
  [Schwerpunkt, Trägheitsmoment], [Streifen parallel zur Achse wählen; Symmetrie ausnutzen.],
  [Uneigentliches Integral], [Problemstellen finden, endliche Grenze, Grenzwert.],
  [Single Choice mit «sicher», «immer»], [Gegenbeispiel suchen; Randpunkte und Spezialfälle prüfen.],
)

== Checkliste vor der Abgabe

#grid(columns: (1fr, 1fr), column-gutter: 14pt,
  [
    - Bei der Substitution beide Grenzen angepasst?
    - Bei Flächen auf Vorzeichen und Schnittpunkte geachtet?
    - $+C$ bei unbestimmten Integralen?
    - Polarwinkel mit Quadrantenkorrektur?
  ],
  [
    - Probe gemacht (ableiten, Spezialfall, Grössenordnung)?
    - Einheiten und Zahlenwerte plausibel ($V > 0$, $I > 0$)?
    - Randpunkte bei Konvergenzbereichen einzeln geprüft?
    - Bei Single Choice jedes Wort gelesen?
  ])
