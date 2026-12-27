#import "ueb.typ": *
#uebw(10, [Integrationsmethoden], [Partielle Integration, Substitution, Potenzen von $sin$ und $cos$, rationale Funktionen und Partialbrüche.],
ex([Welche Methode?], [
  #ta(
    [Nenne für jedes Integral die passende Methode, ohne es auszurechnen:
      #grid(columns: (1fr, 1fr, 1fr), row-gutter: 11pt,
        [(1) #dm[#dm[$display(integral x cos x dif x)$]]], [(2) #dm[#dm[$display(integral x cos(x^2) dif x)$]]], [(3) #dm[#dm[$display(integral 1/(x^2 - 1) dif x)$]]],
        [(4) #dm[#dm[$display(integral sin^2 x dif x)$]]], [(5) #dm[#dm[$display(integral sin^3 x dif x)$]]], [(6) #dm[#dm[$display(integral 1/(x^2 + 4x + 5) dif x)$]]],
        [(7) #dm[#dm[$display(integral ln x dif x)$]]], [(8) #dm[#dm[$display(integral (2x)/(x^2 + 1) dif x)$]]], [(9) #dm[#dm[$display(integral x^3/(x - 1) dif x)$]]])],
    [Jemand rechnet mit $u = x^2 + 1$: #dm[#dm[$display(integral_0^2 2x (x^2 + 1)^3 dif x = integral_0^2 u^3 dif u = 4)$]]. Finde den Fehler und rechne richtig.],
  )
], [
  #te[a]
  + *Partiell* ($x$ ableiten, $cos x$ integrieren).
  + *Substitution* $u = x^2$. Die innere Ableitung $2x$ steht bis auf den Faktor $2$ schon da.
  + *Partialbrüche*, denn $x^2 - 1 = (x - 1)(x + 1)$.
  + *Halbwinkelformel* $sin^2 x = (1 - cos 2x)\/2$ (gerade Potenz).
  + *Substitution* $u = cos x$ mit $sin^3 x = (1 - cos^2 x) sin x$ (ungerade Potenz).
  + *Quadratisch ergänzen:* $(x + 2)^2 + 1$, dann $arctan(x + 2)$. Der Nenner hat keine reellen Nullstellen.
  + *Partiell* mit dem Faktor $1$.
  + *Zähler $=$ Ableitung des Nenners:* $ln(x^2 + 1)$.
  + *Polynomdivision*, weil der Zählergrad nicht kleiner als der Nennergrad ist.

  #te[b] Die Grenzen wurden nicht umgerechnet. Aus $x = 0$ wird $u = 1$, aus $x = 2$ wird $u = 5$. Mit $dif u = 2x dif x$:
  $ integral_0^2 2x (x^2 + 1)^3 dif x = integral_1^5 u^3 dif u = [u^4/4]_1^5 = (625 - 1)/4 = 156. $
  #mit[Reihenfolge beim Suchen: 1. vereinfachen, 2. steht die innere Ableitung da (Substitution), 3. Produkt aus Polynom und $e^x$, $sin$, $cos$, $ln$ (partiell), 4. rationale Funktion (Division, Partialbrüche, quadratisch ergänzen).]
]),
ex([Grundtechnik], [
  Berechne:
  #grid(columns: (1fr, 1fr, 1fr),
    [a) #dm[#dm[$display(integral_0^1 x e^(-2x) dif x)$]]], [b) #dm[#dm[$display(integral_1^e (ln x)^2/x dif x)$]]], [c) #dm[#dm[$display(integral tan x dif x)$]]])
], [
  #te[a] Partiell mit $f = x$ (wird beim Ableiten einfacher) und $g' = e^(-2x)$, $g = -1/2 e^(-2x)$:
  $ integral_0^1 x e^(-2x) dif x &= [-x/2 e^(-2x)]_0^1 + 1/2 integral_0^1 e^(-2x) dif x \
    &= -1/2 e^(-2) + 1/2 [-1/2 e^(-2x)]_0^1 \
    &= -1/2 e^(-2) - 1/4 e^(-2) + 1/4 \
    &= 1/4 - 3/4 e^(-2) approx 0.149. $
  #te[b] Substitution $u = ln x$, $dif u = (dif x)\/x$. Grenzen: $x = 1 -> u = 0$, $x = e -> u = 1$:
  $ integral_1^e (ln x)^2/x dif x = integral_0^1 u^2 dif u = 1/3. $
  #te[c] $tan x = (sin x)\/(cos x)$, und der Zähler ist bis aufs Vorzeichen die Ableitung des Nenners:
  $ integral (sin x)/(cos x) dif x = -integral (-sin x)/(cos x) dif x = -ln|cos x| + C. $
  *Probe* durch Ableiten: $-1/(cos x) dot (-sin x) = tan x$. #sym.checkmark
  #falle[In a) die Rollen vertauschen ($x$ integrieren). Dann entsteht $x^2 e^(-2x)$, und das Integral wird schwieriger statt einfacher.]
]),
ex([Potenzen von Sinus und ein Partialbruch], [
  Berechne:
  #grid(columns: (1fr, 1fr, 1fr),
    [a) #dm[#dm[$display(integral_0^(pi\/2) sin^3 x cos^2 x dif x)$]]], [b) #dm[#dm[$display(integral_0^pi sin^2 x dif x)$]]], [c) #dm[#dm[$display(integral (3x + 5)/(x^2 + 2x - 3) dif x)$]]])
], [
  #te[a] Ungerade Potenz von $sin$: Einen Faktor $sin x$ abspalten, den Rest in $cos$ schreiben, $u = cos x$, $dif u = -sin x dif x$:
  $ integral_0^(pi\/2) (1 - cos^2 x) cos^2 x sin x dif x &= -integral_1^0 (1 - u^2) u^2 dif u \
    &= integral_0^1 (u^2 - u^4) dif u \
    &= 1/3 - 1/5 = 2/15. $
  #te[b] Gerade Potenz, also Halbwinkelformel:
  $ integral_0^pi (1 - cos 2x)/2 dif x = [x/2 - (sin 2x)/4]_0^pi = pi/2. $
  Merkhilfe: $sin^2$ hat über eine ganze Anzahl Halbperioden den Mittelwert $1/2$.

  #te[c] Nenner faktorisieren: $x^2 + 2x - 3 = (x + 3)(x - 1)$. Ansatz:
  $ (3x + 5)/((x + 3)(x - 1)) = A/(x + 3) + B/(x - 1) quad => quad 3x + 5 = A(x - 1) + B(x + 3). $
  Nullstellen einsetzen:
  - $x = 1$: $8 = 4B$, also $B = 2$.
  - $x = -3$: $-4 = -4A$, also $A = 1$.
  $ integral (3x + 5)/(x^2 + 2x - 3) dif x = ln|x + 3| + 2 ln|x - 1| + C. $
  #falle[Das Minus von $dif u = -sin x dif x$ vergessen. Es dreht genau die Grenzen um, die nach der Substitution «falsch herum» stehen.]
]),
ex([Drei Integrale auf Prüfungsniveau], [
  Berechne:
  #grid(columns: (1fr, 1fr, 1fr),
    [a) #dm[#dm[$display(integral (x + 4)/(x^2 + 2x + 5) dif x)$]]], [b) #dm[#dm[$display(integral_0^1 arctan x dif x)$]]], [c) #dm[#dm[$display(integral_0^4 e^(sqrt(x)) dif x)$]]])
], [
  #te[a] #idea[Der Nenner hat keine reellen Nullstellen ($4 - 20 < 0$), also keine Partialbrüche. Den Zähler aufteilen: ein Teil wird zur Ableitung des Nenners (gibt $ln$), der Rest ist eine Konstante (gibt $arctan$).]
  Die Ableitung des Nenners ist $2x + 2$, und $x + 4 = 1/2 (2x + 2) + 3$:
  $ integral (x + 4)/(x^2 + 2x + 5) dif x = 1/2 integral (2x + 2)/(x^2 + 2x + 5) dif x + 3 integral 1/((x + 1)^2 + 4) dif x. $
  Zweites Integral mit $u = (x + 1)\/2$, $dif x = 2 dif u$:
  $ 3 integral 1/(4 u^2 + 4) dot 2 dif u = 3/2 arctan u. $
  $ integral (x + 4)/(x^2 + 2x + 5) dif x = 1/2 ln(x^2 + 2x + 5) + 3/2 arctan((x + 1)/2) + C. $
  #te[b] Partiell mit dem Faktor $1$ (wie bei $ln x$), $arctan$ ableiten:
  $ integral_0^1 1 dot arctan x dif x &= [x arctan x]_0^1 - integral_0^1 x/(1 + x^2) dif x \
    &= pi/4 - [1/2 ln(1 + x^2)]_0^1 \
    &= pi/4 - 1/2 ln 2 approx 0.439. $
  #te[c] Die Wurzel stört, also $u = sqrt(x)$, $x = u^2$, $dif x = 2u dif u$, Grenzen $0$ und $2$. Danach partiell:
  $ integral_0^4 e^(sqrt(x)) dif x &= integral_0^2 2u thin e^u dif u \
    &= [2u thin e^u]_0^2 - integral_0^2 2 e^u dif u \
    &= 4e^2 - 2(e^2 - 1) \
    &= 2e^2 + 2 approx 16.8. $
  #mit[Schwere Integrale sind meistens zwei einfache hintereinander: hier Aufteilen und Ergänzen in a), Substitution und dann partiell in c).]
]),
ex([Das Wallis-Produkt für $pi$], [
  Sei #dm[#dm[$display(I_n = integral_0^(pi\/2) sin^n x dif x)$]].
  #ta(
    [Zeige für $n >= 2$ die Rekursion #dm[#dm[$display(I_n = (n - 1)/n thin I_(n-2))$]].],
    [Berechne $I_5$ und $I_6$.],
    [Berechne #dm[#dm[$display(integral_0^(pi\/2) (sin^n x)/(sin^n x + cos^n x) dif x)$]] für beliebiges $n in NN$.],
    [Zeige $I_(2m+1) <= I_(2m) <= I_(2m-1)$ und folgere
      $ pi/2 = lim_(m -> oo) (2 dot 2 dot 4 dot 4 dot 6 dot 6 dots.c (2m)(2m))/(1 dot 3 dot 3 dot 5 dot 5 dot 7 dots.c (2m-1)(2m+1)). $],
  )
  #tipp[a) $sin^n x = sin^(n-1) x dot sin x$, partiell. c) Substitution $u = pi\/2 - x$ und beide Integrale addieren.]
], [
  #te[a] Partiell mit $f = sin^(n-1) x$, $g' = sin x$, $g = -cos x$:
  $ I_n &= [-sin^(n-1) x cos x]_0^(pi\/2) + (n - 1) integral_0^(pi\/2) sin^(n-2) x cos^2 x dif x \
    &= 0 + (n - 1) integral_0^(pi\/2) sin^(n-2) x (1 - sin^2 x) dif x \
    &= (n - 1) I_(n-2) - (n - 1) I_n. $
  Das gesuchte Integral taucht rechts wieder auf. Auflösen: $n I_n = (n - 1) I_(n-2)$.

  #te[b] Startwerte: $I_0 = pi/2$ und $I_1 = 1$.
  $ I_5 &= 4/5 dot 2/3 dot I_1 = 8/15, \
    I_6 &= 5/6 dot 3/4 dot 1/2 dot I_0 = 15/48 dot pi/2 = (5 pi)/32. $
  Bei ungeradem $n$ kommt $pi$ nicht vor, bei geradem immer.

  #te[c] Nenne das Integral $J$. Mit $u = pi/2 - x$ vertauschen sich $sin$ und $cos$, und die Grenzen bleiben (nach dem Umdrehen) gleich:
  $ J = integral_0^(pi\/2) (cos^n u)/(cos^n u + sin^n u) dif u. $
  Beide Darstellungen addieren:
  $ 2J = integral_0^(pi\/2) (sin^n x + cos^n x)/(sin^n x + cos^n x) dif x = integral_0^(pi\/2) 1 dif x = pi/2 quad => quad J = pi/4. $
  Das Ergebnis hängt gar nicht von $n$ ab.

  #te[d] Auf $[0, pi/2]$ ist $0 <= sin x <= 1$, höhere Potenzen sind also kleiner. Damit gilt $I_(2m+1) <= I_(2m) <= I_(2m-1)$. Teile durch $I_(2m+1)$ und benutze a) mit $n = 2m + 1$:
  $ 1 <= I_(2m)/I_(2m+1) <= I_(2m-1)/I_(2m+1) = (2m + 1)/(2m) --> 1. $
  Nach dem Sandwich-Satz geht $I_(2m)\/I_(2m+1) -> 1$. Wiederholte Rekursion liefert
  $ I_(2m) = (1 dot 3 dot 5 dots.c (2m-1))/(2 dot 4 dot 6 dots.c (2m)) dot pi/2, wide
    I_(2m+1) = (2 dot 4 dot 6 dots.c (2m))/(3 dot 5 dot 7 dots.c (2m+1)). $
  Quotient bilden, gegen $1$ gehen lassen und nach $pi\/2$ auflösen:
  $ I_(2m)/I_(2m+1) = pi/2 dot (1 dot 3 dot 3 dot 5 dot 5 dots.c (2m-1)(2m+1))/(2 dot 2 dot 4 dot 4 dots.c (2m)(2m)) --> 1. $
  Das ist die Behauptung.
  #mit[Zwei Tricks, die man immer wieder braucht: Taucht das Integral rechts wieder auf, nach ihm auflösen (Bumerang). Und bei symmetrischen Grenzen $u = a + b - x$ probieren.]
]),
)
