#import "ueb.typ": *
#uebw(2, [Funktionen, Grenzwerte, Stetigkeit], [Definitionsbereich, Symmetrie, Grenzwerte von Funktionen, einseitige Grenzwerte, Stetigkeit mit Parametern.],
ex([Wahr oder falsch?], [
  #ta(
    [Existiert #dm[#dm[$display(lim_(x -> c) f(x))$]], dann ist $f$ in $c$ definiert.],
    [Existieren der linksseitige und der rechtsseitige Grenzwert in $c$, dann existiert #dm[#dm[$display(lim_(x -> c) f(x))$]].],
    [Sind $f$ und $g$ in $c$ unstetig, dann ist auch $f + g$ in $c$ unstetig.],
    [Ist $|f|$ stetig, dann ist auch $f$ stetig.],
    [Das Produkt von zwei ungeraden Funktionen ist gerade.],
    [Es gilt immer $f(g(x)) = g(f(x))$.],
  )
], [
  #te[a] *Falsch.* $f(x) = (sin x)\/x$ ist bei $0$ nicht definiert, der Grenzwert ist trotzdem $1$. Der Grenzwert beschreibt, wohin die Werte *in der Nähe* von $c$ laufen, nicht was in $c$ passiert.

  #te[b] *Falsch.* Sie müssen auch *gleich* sein. Bei $f(x) = x\/|x|$ ist der linksseitige Grenzwert in $0$ gleich $-1$, der rechtsseitige $+1$.

  #te[c] *Falsch.* Sei $f$ eine Funktion mit Sprung in $c$ und $g = -f$. Dann ist $f + g = 0$ überall stetig: Die Sprünge heben sich auf.

  #te[d] *Falsch.* $f(x) = 1$ für $x >= 0$ und $f(x) = -1$ für $x < 0$. Dann ist $|f| = 1$ stetig, $f$ springt aber bei $0$. (Umgekehrt gilt: $f$ stetig $=>$ $|f|$ stetig.)

  #te[e] *Wahr.* $f(-x) g(-x) = (-f(x))(-g(x)) = f(x) g(x)$. Beispiel: $x dot sin x$.

  #te[f] *Falsch.* $f(x) = x^2$, $g(x) = x + 1$: $f(g(x)) = (x + 1)^2$, aber $g(f(x)) = x^2 + 1$.
  #mit[Stetig in $c$ heisst drei Dinge gleichzeitig: $f(c)$ existiert, der Grenzwert existiert (links $=$ rechts), und beide sind gleich.]
]),
ex([Definitionsbereiche], [
  Bestimme den grösstmöglichen Definitionsbereich.
  #grid(columns: (1fr, 1fr, 1fr),
    [a) #dm[#dm[$display(f(x) = sqrt(x + 2)/(x^2 - 9))$]]], [b) #dm[#dm[$display(g(x) = ln((x + 1)/(3 - x)))$]]], [c) $h(x) = arcsin(2x - 3)$])
  Bestimme zusätzlich den Wertebereich von $g$ und von $h$.
], [
  #idea[Alle Bedingungen einzeln aufschreiben und am Schluss schneiden.]

  #te[a] Wurzel: $x + 2 >= 0$, also $x >= -2$. Nenner: $x^2 != 9$, also $x != 3$ und $x != -3$. Die $-3$ ist schon durch die Wurzel ausgeschlossen:
  $ D(f) = [-2, oo) without {3}. $
  #te[b] Das Argument des Logarithmus muss positiv sein. Ein Bruch ist positiv, wenn Zähler und Nenner dasselbe Vorzeichen haben.
  - Beide positiv: $x > -1$ und $x < 3$, also $-1 < x < 3$.
  - Beide negativ: $x < -1$ und $x > 3$. Das geht nicht.
  $ D(g) = (-1, 3). $
  *Wertebereich:* Für $x -> -1^+$ geht der Bruch gegen $0^+$, also $g -> -oo$. Für $x -> 3^-$ geht der Bruch gegen $+oo$, also $g -> +oo$. Da $g$ auf dem Intervall stetig ist, nimmt sie alles dazwischen an: $W(g) = RR$.

  #te[c] Der Arkussinus braucht ein Argument in $[-1, 1]$:
  $ -1 <= 2x - 3 <= 1 quad <=> quad 2 <= 2x <= 4 quad <=> quad 1 <= x <= 2. $
  $D(h) = [1, 2]$. Das Argument durchläuft ganz $[-1, 1]$, also ist $W(h) = [-pi/2, pi/2]$.
  #falle[In b) die Ungleichung mit $3 - x$ multiplizieren, ohne an das Vorzeichen zu denken. Ist $3 - x$ negativ, dreht sich das Ungleichheitszeichen.]
]),
ex([Grenzwerte ohne l'Hôpital], [
  Berechne ohne Ableitungen:
  #grid(columns: (1fr, 1fr), row-gutter: 12pt,
    [a) #dm[#dm[$display(lim_(x -> 2) (x^2 - 5x + 6)/(x^2 - 4))$]]], [b) #dm[#dm[$display(lim_(x -> 0) (sin 5x)/(tan 2x))$]]],
    [c) #dm[#dm[$display(lim_(x -> 0) (1 - cos 3x)/x^2)$]]], [d) #dm[#dm[$display(lim_(x -> -oo) sqrt(4x^2 + 3)/(x - 1))$]]])
], [
  #te[a] Form $0\/0$. Beide Polynome haben die Nullstelle $2$, also faktorisieren und kürzen:
  $ (x^2 - 5x + 6)/(x^2 - 4) = ((x - 2)(x - 3))/((x - 2)(x + 2)) = (x - 3)/(x + 2) --> (-1)/4 = -1/4. $
  #te[b] Auf den bekannten Grenzwert $(sin u)\/u -> 1$ zurückführen. Mit $tan 2x = (sin 2x)\/(cos 2x)$:
  $ (sin 5x)/(tan 2x) &= (sin 5x)/(sin 2x) dot cos 2x \
    &= (sin 5x)/(5x) dot (2x)/(sin 2x) dot (5x)/(2x) dot cos 2x \
    &--> 1 dot 1 dot 5/2 dot 1 = 5/2. $
  #te[c] Mit $u = 3x$ und dem bekannten Grenzwert $(1 - cos u)\/u^2 -> 1\/2$:
  $ (1 - cos 3x)/x^2 = 9 dot (1 - cos 3x)/(3x)^2 --> 9 dot 1/2 = 9/2. $
  #te[d] Für negatives $x$ ist $sqrt(x^2) = |x| = -x$. Also
  $ sqrt(4x^2 + 3)/(x - 1) = (|x| sqrt(4 + 3/x^2))/(x (1 - 1/x)) = (-x sqrt(4 + 3/x^2))/(x (1 - 1/x)) = -sqrt(4 + 3/x^2)/(1 - 1/x) --> -2. $
  #falle[In d) $sqrt(x^2) = x$ schreiben. Das gibt $+2$ und damit das falsche Vorzeichen. Kontrolle: Der Zähler ist positiv, der Nenner für grosse negative $x$ negativ, also muss das Resultat negativ sein.]
]),
ex([Stetig machen mit zwei Parametern], [
  Bestimme $a, b in RR$ so, dass $f$ auf ganz $RR$ stetig ist:
  $ f(x) = cases(display((sin a x)/x) & "für" x < 0, 2x + b & "für" 0 <= x <= 1, display((sqrt(x + 3) - 2)/(x - 1)) & "für" x > 1.) $
], [
  #idea[In den offenen Stücken ist $f$ aus stetigen Funktionen zusammengesetzt. Kritisch sind nur die Nahtstellen $x = 0$ und $x = 1$. Dort müssen linker Grenzwert, rechter Grenzwert und Funktionswert übereinstimmen.]

  *Nahtstelle $x = 1$* (nur $b$ kommt vor, also hier beginnen).
  $ f(1) = lim_(x -> 1^-) f(x) = 2 + b. $
  Von rechts steht $0\/0$, also mit $sqrt(x + 3) + 2$ erweitern:
  $ (sqrt(x + 3) - 2)/(x - 1) &= ((x + 3) - 4)/((x - 1)(sqrt(x + 3) + 2)) \
    &= (x - 1)/((x - 1)(sqrt(x + 3) + 2)) \
    &= 1/(sqrt(x + 3) + 2) --> 1/4. $
  Gleichsetzen: $2 + b = 1/4$, also $b = -7/4$.

  *Nahtstelle $x = 0$.* Rechts und im Punkt selbst: $f(0) = b = -7/4$. Von links, für $a != 0$:
  $ (sin a x)/x = a dot (sin a x)/(a x) --> a dot 1 = a. $
  (Für $a = 0$ ist der Ausdruck konstant $0$, die Formel stimmt also auch dann.) Gleichsetzen: $a = b = -7/4$.
  $ a = b = -7/4. $
  #mit[Mit der Nahtstelle beginnen, an der nur *ein* Parameter vorkommt. Dann ist es kein Gleichungssystem mehr, sondern zwei Einzeiler.]
]),
ex([Welche stetigen Funktionen sind «additiv»?], [
  Die Funktion $f: RR -> RR$ ist stetig und erfüllt $f(x + y) = f(x) + f(y)$ für alle $x, y in RR$. Setze $c = f(1)$.
  #ta(
    [Zeige $f(0) = 0$ und dass $f$ ungerade ist.],
    [Zeige $f(n) = c n$ für alle $n in NN$ und dann $f(p/q) = c dot p/q$ für alle Brüche ($p in ZZ$, $q in NN$, $q >= 1$).],
    [Zeige, dass $f(x) = c x$ für *alle* $x in RR$ gilt. Wo genau brauchst du die Stetigkeit?],
    [Welche stetigen Funktionen $g > 0$ erfüllen $g(x + y) = g(x) dot g(y)$?],
  )
  #tipp[In b) $q$ gleiche Summanden $p\/q$ addieren. In d) logarithmieren.]
], [
  #idea[Man kennt $f$ zuerst nur an einer Stelle, dann an allen ganzen Zahlen, dann an allen Brüchen. Die Stetigkeit füllt die Lücken.]

  #te[a] Setze $x = y = 0$: $f(0) = f(0) + f(0)$, also $f(0) = 0$. Setze $y = -x$:
  $ 0 = f(0) = f(x + (-x)) = f(x) + f(-x) quad => quad f(-x) = -f(x). $
  #te[b] Wiederholtes Anwenden der Regel:
  $ f(n) = f(underbrace(1 + 1 + dots + 1, n "mal")) = n dot f(1) = c n. $
  Genauso gilt $f(n x) = n f(x)$ für jedes $x$. Setze nun $x = p\/q$ mit $p in NN$ und $n = q$:
  $ q dot f(p/q) = f(q dot p/q) = f(p) = c p quad => quad f(p/q) = c dot p/q. $
  Für negatives $p$ folgt es aus a), weil $f$ ungerade ist.

  #te[c] Sei $x$ irgendeine reelle Zahl. Schneidet man ihre Dezimalentwicklung nach $n$ Stellen ab, erhält man Brüche $r_n$ mit $r_n -> x$. Dann ist
  $ f(x) = f(lim_(n -> oo) r_n) = lim_(n -> oo) f(r_n) = lim_(n -> oo) c r_n = c x. $
  Beim zweiten Gleichheitszeichen wird die *Stetigkeit* gebraucht: Man darf den Grenzwert aus $f$ herausziehen. Ohne sie wüsste man über irrationale Stellen wie $sqrt(2)$ gar nichts.

  #te[d] Setze $f(x) = ln g(x)$. Das ist erlaubt, weil $g > 0$ ist, und $f$ ist wieder stetig. Dann gilt
  $ f(x + y) = ln(g(x) g(y)) = ln g(x) + ln g(y) = f(x) + f(y). $
  Nach c) ist $f(x) = c x$, also $g(x) = e^(c x)$. Das sind genau die Exponentialfunktionen.
  #mit[Eine stetige Funktion ist durch ihre Werte auf den Brüchen vollständig festgelegt. Und die Exponentialfunktion ist die einzige stetige positive Funktion, die Addition in Multiplikation übersetzt.]
]),
)
