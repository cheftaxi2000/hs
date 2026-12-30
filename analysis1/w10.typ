#import "lib.typ": *

= Integrationsmethoden

#woche(10, [III.3–6 · Skript III.12–30])[Integrieren ist Ableiten rückwärts, aber ohne Rezept für jeden Fall. Die Werkzeuge: partielle Integration (Produktregel rückwärts), Substitution (Kettenregel rückwärts, Grenzen anpassen!), Potenzen von Sinus und Kosinus und die Partialbruchzerlegung für rationale Funktionen.]

== Integrationsmethoden

#idee[Ableiten ist Handwerk: Mit den Regeln bekommt man jede Ableitung. Integrieren ist eher Detektivarbeit: Man muss erkennen, aus welcher Regel ein Integrand «entstanden» ist. Die partielle Integration ist die Produktregel rückwärts, die Substitution die Kettenregel rückwärts, und für Brüche gibt es die Partialbruchzerlegung.]

=== Welche Methode? Der Entscheidungsweg

Beim Ableiten sagt die Form der Funktion, welche Regel gilt. Beim Integrieren muss man *ausprobieren*, und zwar in einer sinnvollen Reihenfolge:

#table(columns: (auto, 1fr, 1fr), stroke: none, inset: (x: 5pt, y: 6pt), align: (left, left, left),
  table.hline(stroke: 0.7pt),
  [], [*Frage*], [*Dann*],
  table.hline(stroke: 0.4pt),
  [1], [Steht es direkt in der Tabelle, eventuell nach Umformen (Bruch aufteilen, Potenz schreiben)?], [direkt integrieren],
  [2], [Ist irgendwo eine innere Funktion, deren Ableitung daneben steht? $x e^(x^2)$, $(ln x)\/x$], [Substitution],
  [3], [Ein Bruch aus zwei Polynomen?], [Partialbruchzerlegung],
  [4], [Nur Potenzen von $sin$ und $cos$?], [Umformen (weiter unten)],
  [5], [Ein Produkt zweier verschiedener Sorten? $x e^x$, $x^2 cos x$, $ln x$], [partielle Integration],
  [6], [Eine Wurzel wie $sqrt(1 - x^2)$?], [trigonometrische Substitution],
  table.hline(stroke: 0.7pt),
)

#merke[*Immer prüfen:* Die Ableitung des Ergebnisses muss wieder den Integranden ergeben. Damit findet man in der Prüfung fast jeden Fehler selbst.]

=== Partielle Integration

#satz[Partielle Integration][
  $ integral u'(x) v(x) dif x = u(x) v(x) - integral u(x) v'(x) dif x, wide integral_a^b u' v dif x = [u v]_a^b - integral_a^b u v' dif x. $
]

#warum[Produktregel rückwärts][$(u v)' = u' v + u v'$. Integrieren: $u v = integral u' v dif x + integral u v' dif x$. Umstellen gibt die Formel.]

#rezept[Wer wird abgeleitet ($v$), wer integriert ($u'$)?][
  Ziel: Das neue Integral $integral u v' dif x$ soll einfacher sein als das alte. Also den Faktor *ableiten*, der dadurch einfacher wird, und den *integrieren*, der dabei nicht schwieriger wird. Faustregel *LIATE*, in dieser Reihenfolge bevorzugt ableiten:
  #align(center)[#strong[L]ogarithmus #h(0.5em) > #h(0.5em) #strong[I]nverse Trig. ($arctan$, ...) #h(0.5em) > #h(0.5em) #strong[A]lgebraisch ($x^n$) #h(0.5em) > #h(0.5em) #strong[T]rigonometrisch #h(0.5em) > #h(0.5em) #strong[E]xponential]
]

#bsp[$integral x e^x dif x$][
  $x$ wird durch Ableiten einfacher, $e^x$ ändert sich beim Integrieren nicht. Also $v = x$, $u' = e^x$; damit $v' = 1$, $u = e^x$.
  $ integral x e^x dif x = x e^x - integral 1 dot e^x dif x = x e^x - e^x + C = (x - 1) e^x + C. $
  Probe: $((x-1) e^x)' = e^x + (x - 1) e^x = x e^x$. #sym.checkmark
]

#bsp[$integral ln x dif x$: der Trick mit dem Faktor $1$][
  Es gibt nur einen Faktor. Man schreibt $ln x = 1 dot ln x$ mit $u' = 1$, $v = ln x$:
  $ integral 1 dot ln x dif x = x ln x - integral x dot 1/x dif x = x ln x - x + C. $
  Genauso: $integral arctan x dif x = x arctan x - 1/2 ln(1 + x^2) + C$.
]

#bsp[Mehrfach: $integral x^2 cos x dif x$][
  Zweimal partiell, jedes Mal wird die Potenz von $x$ kleiner:
  $ integral x^2 cos x dif x &= x^2 sin x - integral 2x sin x dif x = x^2 sin x - (-2x cos x + integral 2 cos x dif x) \
  &= x^2 sin x + 2x cos x - 2 sin x + C. $
]

#bsp[Der Bumerang: $integral e^x sin x dif x$][
  Zweimal partiell integrieren (immer $e^x$ integrieren):
  $ I = integral e^x sin x dif x &= e^x sin x - integral e^x cos x dif x = e^x sin x - (e^x cos x + integral e^x sin x dif x) \
  &= e^x (sin x - cos x) - I. $
  Das gesuchte Integral $I$ taucht rechts wieder auf. Nach $I$ auflösen: $2I = e^x (sin x - cos x)$, also
  $ integral e^x sin x dif x = e^x/2 (sin x - cos x) + C. $
]

=== Substitution

#satz[Substitutionsregel][
  $ integral_a^b f(g(x)) g'(x) dif x = integral_(g(a))^(g(b)) f(u) dif u wide (u = g(x), quad dif u = g'(x) dif x). $
]

#intu[Die Kettenregel rückwärts. Man sucht im Integranden eine «innere Funktion» $g(x)$, deren Ableitung $g'(x)$ als Faktor danebensteht. Dann ersetzt man $g(x)$ durch eine neue Variable $u$, und $g'(x) dif x$ wird zu $dif u$.]

#warum[Weshalb man $dif x$ mit ersetzen muss][
  $dif x$ ist die Breite der schmalen Streifen, die das Integral aufsummiert. Mit $u = g(x)$ wird die Achse gedehnt oder gestaucht: Ein Stück der Breite $dif x$ wird zu einem Stück der Breite $dif u = g'(x) dif x$. Wer nur $g(x)$ durch $u$ ersetzt und $dif x$ stehen lässt, rechnet mit Streifen der falschen Breite.
]

#rezept[Substitution][
  + Substitution wählen: $u = g(x)$, meist die innere Funktion, ein Exponent oder ein Wurzelinhalt.
  + Ableiten: $(dif u)\/(dif x) = g'(x)$, nach $dif x$ auflösen: $dif x = (dif u)\/g'(x)$.
  + *Grenzen anpassen:* $x = a -> u = g(a)$, $x = b -> u = g(b)$. (Oder: am Schluss zurücksubstituieren und die alten Grenzen benutzen. Nie mischen!)
  + Alles ersetzen. Es darf kein $x$ übrig bleiben; sonst war die Substitution ungünstig oder man muss $x$ durch $u$ ausdrücken.
  + Integral in $u$ lösen.
]

#bsp[Substitution 1: $integral_0^(pi\/2) sin(x) e^(cos x) dif x$][
  + $u = cos x$ (der Exponent).
  + $(dif u)/(dif x) = -sin x$, also $dif x = -(dif u)\/sin x$.
  + Grenzen: $x = 0 -> u = 1$, $x = pi\/2 -> u = 0$.
  + Ersetzen: $sin(x) e^u dot (-(dif u)/(sin x)) = -e^u dif u$. Das $sin x$ kürzt sich, das ist das Zeichen, dass die Substitution passt.
  + $ integral_0^(pi\/2) sin(x) e^(cos x) dif x = integral_1^0 -e^u dif u = integral_0^1 e^u dif u = [e^u]_0^1 = e - 1. $
  Beim Vertauschen der Grenzen ist das Minuszeichen verschwunden.
]

#bsp[Substitution 2: $integral_0^2 x cos(x^2 + 1) dif x$][
  $u = x^2 + 1$, $dif u = 2x dif x$, also $x dif x = 1/2 dif u$. Grenzen: $u(0) = 1$, $u(2) = 5$.
  $ integral_0^2 x cos(x^2 + 1) dif x = 1/2 integral_1^5 cos u dif u = 1/2 [sin u]_1^5 = (sin 5 - sin 1)/2. $
  (Die Vorlage geht hier den Umweg über $x = sqrt(u - 1)$. Das ist nicht falsch, aber unnötig: Es genügt, $x dif x$ als Ganzes zu ersetzen.)
]

#bsp[Unbestimmtes Integral: am Schluss zurücksubstituieren][
  Gesucht ist $integral x\/sqrt(x^2 + 9) dif x$. Unter der Wurzel steht eine innere Funktion, ihre Ableitung $2x$ ist bis auf den Faktor $2$ vorhanden.
  $ u &= x^2 + 9, wide dif u = 2 x dif x, wide x dif x = 1/2 dif u \
    integral x/sqrt(x^2 + 9) dif x &= 1/2 integral u^(-1\/2) dif u \
    &= 1/2 dot 2 sqrt(u) + C \
    &= sqrt(x^2 + 9) + C $
  Ohne Grenzen muss man am Ende wieder $x$ schreiben. *Probe:* $(sqrt(x^2 + 9))' = (2x)/(2 sqrt(x^2 + 9)) = x\/sqrt(x^2 + 9)$.
]

#formel[Substitutionen, die man direkt sehen sollte][
  #table(columns: (1fr, 1fr), stroke: none, inset: (x: 4pt, y: 5pt),
    [*Linear:* $integral f(a x + b) dif x = 1/a F(a x + b) + C$], [z. B. $integral e^(3x - 1) dif x = 1/3 e^(3x - 1) + C$],
    [*Logarithmisch:* $integral (f'(x))/(f(x)) dif x = ln|f(x)| + C$], [z. B. $integral (2x)/(x^2 + 1) dif x = ln(x^2 + 1) + C$],
    [*Potenz:* $integral f'(x) f(x)^n dif x = (f(x)^(n+1))/(n+1) + C$], [z. B. $integral sin x cos^3 x dif x = -(cos^4 x)/4 + C$],
  )
]

#trick[Trigonometrische Substitution][Bei $sqrt(1 - x^2)$ substituiert man $x = sin u$, denn dann ist $sqrt(1 - sin^2 u) = cos u$. Ebenso bei $sqrt(1 + x^2)$: $x = sinh u$; bei $sqrt(x^2 - 1)$: $x = cosh u$.]

#bsp[Viertelkreis: $integral_0^1 sqrt(1 - x^2) dif x$][
  $x = sin u$, $dif x = cos u dif u$, Grenzen $u = 0$ bis $u = pi\/2$:
  $ integral_0^(pi\/2) cos u dot cos u dif u = integral_0^(pi\/2) (1 + cos 2u)/2 dif u = [u/2 + (sin 2u)/4]_0^(pi\/2) = pi/4. $
  Kein Zufall: Das ist die Fläche eines Viertels des Einheitskreises.
]

=== Potenzen von Sinus und Kosinus

#block(breakable: false)[
Entscheidend ist, ob ein Exponent *ungerade* ist. Gebraucht werden nur drei Formeln:
$ sin^2 x + cos^2 x = 1, wide sin^2 x = (1 - cos 2x)/2, wide cos^2 x = (1 + cos 2x)/2. $
]

#rezept[$integral sin^m x cos^n x dif x$][
  - *Ein Exponent ungerade:* Von dieser Funktion *einen* Faktor abspalten (er wird zu $dif u$). Den geraden Rest mit $sin^2 + cos^2 = 1$ in die andere Funktion umschreiben. Dann $u$ substituieren.
  - *Beide gerade:* Mit den Halbwinkelformeln die Potenz halbieren, so oft, bis nur noch erste Potenzen dastehen.
]

#bsp[Ungerader Exponent: $integral sin^3 x dif x$][
  Einen Sinus abspalten, den Rest in Kosinus schreiben:
  $ integral sin^3 x dif x &= integral (1 - cos^2 x) sin x dif x && quad | u = cos x, space dif u = -sin x dif x \
    &= -integral (1 - u^2) dif u \
    &= -u + u^3/3 + C \
    &= -cos x + (cos^3 x)/3 + C $
]

#bsp[Gemischt: $integral sin^2 x cos^3 x dif x$][
  Der Kosinus hat den ungeraden Exponenten. Also $u = sin x$, $dif u = cos x dif x$:
  $ integral sin^2 x cos^3 x dif x &= integral sin^2 x (1 - sin^2 x) cos x dif x \
    &= integral (u^2 - u^4) dif u \
    &= (sin^3 x)/3 - (sin^5 x)/5 + C $
]

#bsp[Beide gerade: $integral sin^4 x dif x$][
  Zuerst die Potenz halbieren:
  $ sin^4 x = ((1 - cos 2x)/2)^2 = 1/4 (1 - 2 cos 2x + cos^2 2x). $
  Das letzte Glied ist noch eine Potenz, also nochmals: $cos^2 2x = (1 + cos 4x)\/2$. Damit
  $ sin^4 x &= 3/8 - 1/2 cos 2x + 1/8 cos 4x \
    integral sin^4 x dif x &= (3x)/8 - (sin 2x)/4 + (sin 4x)/32 + C $
]

#warum[Die Reduktionsformel, für beliebig hohe Potenzen][
  Man schreibt $sin^n x = sin^(n-1) x dot sin x$ und integriert partiell:
  $ I_n &= -sin^(n-1) x cos x + (n - 1) integral sin^(n-2) x cos^2 x dif x \
    &= -sin^(n-1) x cos x + (n - 1) (I_(n-2) - I_n). $
  Wie beim Bumerang taucht $I_n$ rechts wieder auf. Auflösen:
  $ I_n = -(sin^(n-1) x cos x)/n + (n - 1)/n I_(n-2). $
  Für $n = 2$: $I_2 = -(sin x cos x)\/2 + x\/2$.
]

=== Integrale rationaler Funktionen

#idee[Jede rationale Funktion $p(x)\/q(x)$ lässt sich integrieren. Der Weg: erst durch Polynomdivision den Grad des Zählers unter den des Nenners drücken, dann den Rest in einfache Brüche zerlegen, deren Integrale man kennt ($ln$, $arctan$, Potenzen).]

#intu[Partialbruchzerlegung ist Bruchrechnen rückwärts. In der Schule rechnet man $1\/2 + 1\/3 = 5\/6$. Hier geht man den umgekehrten Weg: Gegeben ist ein komplizierter Bruch wie $5\/6$, gesucht sind die einfachen Brüche, aus denen er zusammengesetzt ist. Die Nenner der Bausteine sind die Faktoren des grossen Nenners, so wie $6 = 2 dot 3$.]

#rezept[Partialbruchzerlegung][
  + *Grad prüfen.* Ist $deg p >= deg q$: Polynomdivision, $p\/q = "Polynom" + r\/q$ mit $deg r < deg q$.
  + *Nenner faktorisieren* in Linearfaktoren $(x - x_0)$ und nicht weiter zerlegbare quadratische Faktoren $(x^2 + p x + q)$ mit $p^2 - 4q < 0$.
  + *Ansatz* je nach Faktor (siehe Tabelle).
  + *Koeffizienten bestimmen:* mit dem Hauptnenner multiplizieren, dann geeignete $x$-Werte einsetzen (die Nullstellen!) oder Koeffizientenvergleich.
  + *Jeden Teilbruch einzeln integrieren.*
]

#formel[Ansätze][
  *Einfache reelle Nullstellen:*
  $ (r(x))/((x - x_0)(x - x_1)) = A/(x - x_0) + B/(x - x_1) $
  *Mehrfache Nullstelle* (hier 3-fach):
  $ (r(x))/((x - x_0)^3 (x - x_1)) = A/(x - x_0) + B/(x - x_0)^2 + C/(x - x_0)^3 + D/(x - x_1) $
  *Quadratischer Faktor:*
  $ (r(x))/((x^2 + p x + q)(x - x_0)) = (A x + B)/(x^2 + p x + q) + C/(x - x_0) $
  *Mehrfacher quadratischer Faktor:*
  $ (A x + B)/(x^2 + p x + q) + (C x + D)/(x^2 + p x + q)^2 + dots $
  Merke: Über einem quadratischen Faktor steht ein linearer Zähler $A x + B$, über einem linearen Faktor eine Konstante.
]

#formel[Die Bausteine integrieren][
  #table(columns: (1fr, 1fr), stroke: none, inset: (x: 4pt, y: 5pt),
    [$integral 1/(x - a) dif x = ln|x - a| + C$], [$integral 1/(x - a)^s dif x = -1/((s-1)(x-a)^(s-1)) + C quad (s != 1)$],
    [$integral 1/(a^2 + x^2) dif x = 1/a arctan(x/a) + C$], [$integral 1/(a^2 - x^2) dif x = 1/a artanh(x/a) + C quad (|x| < a)$],
  )
  $ integral 1/(x^2 + 2 b x + c) dif x = 1/sqrt(c - b^2) arctan((x + b)/sqrt(c - b^2)) + C quad "für" c - b^2 > 0 $
  (quadratisch ergänzen: $x^2 + 2 b x + c = (x + b)^2 + (c - b^2)$, dann lineare Substitution)
]

#bsp[Polynomdivision und Partialbrüche: $integral (x^3 - 4x^2)/(x^2 - 4) dif x$][
  *1. Polynomdivision* (Zählergrad 3 > Nennergrad 2):
  $ (x^3 - 4x^2) : (x^2 - 4) = x - 4 quad "Rest" quad 4x - 16, wide (x^3 - 4x^2)/(x^2 - 4) = x - 4 + (4x - 16)/(x^2 - 4). $
  *2. Nenner faktorisieren:* $x^2 - 4 = (x - 2)(x + 2)$.

  *3. Ansatz:* $display((4x - 16)/((x - 2)(x + 2)) = A/(x - 2) + B/(x + 2))$. Mit dem Hauptnenner multiplizieren:
  $ 4x - 16 = A(x + 2) + B(x - 2). $
  *4a. Einsetzen (schnell):* $x = 2$: $-8 = 4A$, also $A = -2$. $x = -2$: $-24 = -4B$, also $B = 6$.

  *4b. Oder Koeffizientenvergleich:* $4x - 16 = (A + B) x + (2A - 2B)$, also $A + B = 4$ und $2A - 2B = -16$. Gleiches Ergebnis.

  *5. Integrieren:*
  $ integral (x - 4 - 2/(x - 2) + 6/(x + 2)) dif x = x^2/2 - 4x - 2 ln|x - 2| + 6 ln|x + 2| + C. $
]

#bsp[Doppelte Nullstelle, jeder Schritt][
  Gesucht: $display(integral (x + 5)/((x - 1)^2 (x + 1)) dif x)$

  Der Zählergrad ist kleiner als der Nennergrad, also keine Polynomdivision. Die doppelte Nullstelle $1$ bekommt *zwei* Brüche:
  $ (x + 5)/((x - 1)^2 (x + 1)) = A/(x - 1) + B/(x - 1)^2 + C/(x + 1). $
  Mit dem Hauptnenner $(x - 1)^2 (x + 1)$ multiplizieren:
  $ x + 5 = A (x - 1)(x + 1) + B (x + 1) + C (x - 1)^2. $
  - $x = 1$: $6 = 2B$, also $B = 3$.
  - $x = -1$: $4 = 4C$, also $C = 1$.
  - Für $A$ gibt es keine eigene Nullstelle. Koeffizient von $x^2$: $0 = A + C$, also $A = -1$.
  Jeden Bruch einzeln integrieren:
  $ integral dots dif x = -ln|x - 1| - 3/(x - 1) + ln|x + 1| + C. $
]

#bsp[Nenner ohne reelle Nullstellen][
  Gesucht: $display(integral (2x + 5)/(x^2 + 4x + 13) dif x)$

  $p^2 - 4q = 16 - 52 < 0$: Der Nenner lässt sich nicht zerlegen. Dann teilt man den *Zähler* in zwei Teile. Der erste ist die Ableitung des Nenners ($2x + 4$), der Rest ist eine Zahl:
  $ (2x + 5)/(x^2 + 4x + 13) = underbrace((2x + 4)/(x^2 + 4x + 13), "gibt" ln) + underbrace(1/(x^2 + 4x + 13), "gibt" arctan). $
  Für den zweiten Teil quadratisch ergänzen: $x^2 + 4x + 13 = (x + 2)^2 + 3^2$. Also
  $ integral (2x + 5)/(x^2 + 4x + 13) dif x = ln(x^2 + 4x + 13) + 1/3 arctan((x + 2)/3) + C. $
]

#bsp[Mit quadratischem Faktor][
  Gesucht: $display(integral 1/(x(x^2 + 1)) dif x)$

  Ansatz $display(1/(x(x^2+1)) = A/x + (B x + C)/(x^2 + 1))$, also $1 = A(x^2 + 1) + (B x + C) x$.
  - $x = 0$: $A = 1$.
  - Koeffizient von $x^2$: $0 = A + B$, also $B = -1$. Koeffizient von $x$: $0 = C$.
  $ integral (1/x - x/(x^2 + 1)) dif x = ln|x| - 1/2 ln(x^2 + 1) + C. $
  Den zweiten Teil löst die logarithmische Substitution: Im Zähler steht bis auf den Faktor $1\/2$ die Ableitung des Nenners.
]

#aufgaben()

#aufg[Partielle Integration und Substitution][
  Berechne (a) $display(integral_0^1 x e^(2x) dif x)$, (b) $display(integral_1^e (ln x)^2/x dif x)$, (c) $display(integral x^3 sqrt(1 + x^2) dif x)$.
][
  (a) $v = x$, $u' = e^(2x)$, $u = e^(2x)\/2$:
  $ [x e^(2x)/2]_0^1 - integral_0^1 e^(2x)/2 dif x = e^2/2 - [e^(2x)/4]_0^1 = e^2/2 - e^2/4 + 1/4 = (e^2 + 1)/4. $
  (b) $u = ln x$, $dif u = dif x \/ x$, Grenzen $0$ bis $1$: $integral_0^1 u^2 dif u = 1\/3$.

  (c) $u = 1 + x^2$, $dif u = 2x dif x$, $x^2 = u - 1$:
  $ integral x^2 sqrt(1 + x^2) dot x dif x &= 1/2 integral (u - 1) sqrt(u) dif u = 1/2 (2/5 u^(5\/2) - 2/3 u^(3\/2)) + C \
  &= (1 + x^2)^(5\/2)/5 - (1 + x^2)^(3\/2)/3 + C. $
]

#aufg[Partialbruchzerlegung][
  Berechne $display(integral (3x + 1)/((x - 1)^2 (x + 2)) dif x)$.
][
  Ansatz für die doppelte Nullstelle: $display(A/(x - 1) + B/(x - 1)^2 + C/(x + 2))$, also
  $ 3x + 1 = A(x - 1)(x + 2) + B(x + 2) + C(x - 1)^2. $
  - $x = 1$: $4 = 3B$, $B = 4\/3$.
  - $x = -2$: $-5 = 9C$, $C = -5\/9$.
  - Koeffizient von $x^2$: $0 = A + C$, $A = 5\/9$.
  $ integral dots dif x = 5/9 ln|x - 1| - 4/(3(x - 1)) - 5/9 ln|x + 2| + C. $
]

#kurz[
  - Partielle Integration: Produktregel rückwärts, nach LIATE ableiten. Bumerang-Integrale nach $I$ auflösen.
  - Substitution: Kettenregel rückwärts; Grenzen mitsubstituieren. $integral f'\/f = ln|f|$.
  - $sin^n$, $cos^n$: Reduktionsformel oder Additionstheoreme.
  - Rationale Funktionen: Polynomdivision, Nenner faktorisieren, Partialbrüche, integrieren ($ln$, $arctan$).
]
