import type { Meta } from '../registry';

const t = String.raw;

export const META: Meta[] = [
  /* Kapitel 1 – Bewegung eines materiellen Punktes */
  {
    id: 'm-koordinaten', chapter: 1, kind: 'interaktiv',
    title: 'Ein Punkt, drei Koordinatensysteme',
    lead: t`Derselbe Punkt $M$ kann kartesisch, zylindrisch oder sphärisch beschrieben werden. Die Regler zeigen, was jede Koordinate geometrisch bedeutet.`,
    look: [
      t`Ändert sich nur eine Koordinate, läuft $M$ auf der zugehörigen Koordinatenlinie.`,
      t`Beim Umschalten bleibt $M$ stehen, nur die drei Zahlen ändern sich.`,
      t`Auf der $z$-Achse ist der Winkel $\varphi$ nicht definiert.`,
    ],
    formula: t`x=\rho\cos\varphi,\qquad y=\rho\sin\varphi,\qquad z=z`,
  },
  {
    id: 'm-zylinderkoordinaten', chapter: 1, kind: 'schritt',
    title: 'Zylinderkoordinaten herleiten',
    lead: t`Die Umrechnung zwischen $(x,y,z)$ und $(\rho,\varphi,z)$ folgt aus einem einzigen rechtwinkligen Dreieck.`,
    look: [
      t`$\rho$ ist der Abstand von der $z$-Achse, nicht vom Ursprung.`,
      t`Beim Rückrechnen von $\varphi$ muss man den Quadranten prüfen.`,
    ],
    formula: t`\rho=\sqrt{x^2+y^2},\qquad \tan\varphi=\frac{y}{x}`,
  },
  {
    id: 'm-kugelkoordinaten', chapter: 1, kind: 'schritt',
    title: 'Kugelkoordinaten herleiten',
    lead: t`Zwei rechtwinklige Dreiecke nacheinander führen von $(r,\theta,\psi)$ zu $(x,y,z)$.`,
    look: [
      t`$\theta$ wird von der positiven $z$-Achse aus gemessen, $0\le\theta\le\pi$.`,
      t`$\rho=r\sin\theta$ verbindet die beiden Dreiecke.`,
    ],
    formula: t`x=r\sin\theta\cos\psi,\quad y=r\sin\theta\sin\psi,\quad z=r\cos\theta`,
  },
  {
    id: 'm-zylinderbasis', chapter: 1, kind: 'schritt',
    title: 'Die mitdrehende Basis',
    lead: t`Die Einheitsvektoren $\v e_\rho$ und $\v e_\varphi$ hängen davon ab, wo der Punkt gerade ist. Das ist der wichtigste Unterschied zur kartesischen Basis.`,
    look: [
      t`$\v e_\rho$ und $\v e_\varphi$ drehen sich mit $M$, $\v e_z$ nicht.`,
      t`Im Ortsvektor kommt kein $\v e_\varphi$ vor.`,
    ],
    formula: t`\v r=\rho\,\v e_\rho(\varphi)+z\,\v e_z`,
  },
  {
    id: 'm-lokale-basis', chapter: 1, kind: 'interaktiv',
    title: 'Lokale Basis in jedem Punkt',
    lead: t`Verschiebe $M$ und beobachte die drei Einheitsvektoren. Sie sind immer Tangenten an die Koordinatenlinien durch $M$.`,
    look: [
      t`Die drei Basisvektoren stehen immer paarweise senkrecht und haben Länge 1.`,
      t`Kartesisch sind sie überall gleich, zylindrisch und sphärisch nicht.`,
    ],
    formula: t`\v r_{\text{zyl}}=\rho\,\v e_\rho+z\,\v e_z,\qquad \v r_{\text{sph}}=r\,\v e_r`,
  },
  {
    id: 'm-ortsvektor', chapter: 1, kind: 'interaktiv',
    title: 'Ortsvektor und seine Komponenten',
    lead: t`Der Ortsvektor $\v r(t)$ zeigt von $O$ zum bewegten Punkt. Seine drei Komponenten ändern sich mit der Zeit.`,
    look: [
      t`Jede Komponente ist die Projektion von $\v r$ auf eine Achse.`,
      t`Die Spitze von $\v r$ zeichnet die Bahnkurve.`,
    ],
    formula: t`\v r(t)=x(t)\,\v e_x+y(t)\,\v e_y+z(t)\,\v e_z`,
  },
  {
    id: 'm-skalarprodukt', chapter: 1, kind: 'interaktiv',
    title: 'Skalarprodukt als Projektion',
    lead: t`Das Skalarprodukt misst, wie viel von $\v b$ in Richtung von $\v a$ zeigt. Ziehe die Spitze von $\v b$.`,
    look: [
      t`Stehen die Vektoren senkrecht, ist das Produkt null.`,
      t`Über $90^\circ$ wird die Projektion und damit das Produkt negativ.`,
    ],
    formula: t`\v a\cdot\v b=|\v a|\,|\v b|\cos\varphi`,
  },
  {
    id: 'm-kreuzprodukt', chapter: 1, kind: 'interaktiv',
    title: 'Kreuzprodukt als Fläche',
    lead: t`Das Kreuzprodukt ist ein Vektor senkrecht auf beiden Faktoren. Seine Länge ist die Fläche des Parallelogramms.`,
    look: [
      t`Parallele Vektoren spannen keine Fläche auf, das Produkt ist null.`,
      t`Vertauscht man die Reihenfolge, kehrt sich die Richtung um.`,
    ],
    formula: t`|\v a\times\v b|=|\v a|\,|\v b|\sin\varphi,\qquad \v a\times\v b=-\,\v b\times\v a`,
  },

  /* Kapitel 2 – Geschwindigkeit */
  {
    id: 'm-sekante', chapter: 2, kind: 'interaktiv',
    title: 'Von der Sekante zur Tangente',
    lead: t`Die mittlere Geschwindigkeit ist die Steigung der Sekante. Wird das Zeitintervall $\Delta t$ kleiner, dreht sich die Sekante in die Tangente.`,
    look: [
      t`Die beiden Punkte auf der Kurve rücken zusammen.`,
      t`Die Steigung der Tangente ist die Momentangeschwindigkeit.`,
    ],
    formula: t`\dot x(t)=\lim_{\Delta t\to 0}\frac{x(t+\Delta t)-x(t)}{\Delta t}`,
  },
  {
    id: 'm-geschwindigkeitsvektor', chapter: 2, kind: 'schritt',
    title: 'Der Geschwindigkeitsvektor entsteht',
    lead: t`Auf einer gekrümmten Bahn wird aus der Verschiebung $\Delta\v r$ im Grenzwert die Geschwindigkeit. Sie liegt tangential an der Bahn.`,
    look: [
      t`Sehne und Bogen werden gleich lang.`,
      t`$\v\tau$ gibt die Richtung, $\dot s$ die Schnelligkeit.`,
    ],
    formula: t`\v v=\dot{\v r}=\dot s\,\v\tau`,
  },
  {
    id: 'm-schraubenlinie', chapter: 2, kind: 'interaktiv',
    title: 'Geschwindigkeit auf einer Raumkurve',
    lead: t`Ein Punkt läuft auf einer Raumkurve. Die Geschwindigkeit bleibt dabei in jedem Augenblick tangential zur Bahn.`,
    look: [
      t`$\v\tau$ hat immer die Länge 1, $\v v$ ist $\dot s$-mal so lang.`,
      t`Die Schnelligkeit bleibt hier konstant, die Richtung nicht.`,
    ],
    formula: t`\v v=\dot x\,\v e_x+\dot y\,\v e_y+\dot z\,\v e_z,\qquad \dot s=|\v v|`,
  },
  {
    id: 'm-ableitung-basisvektor', chapter: 2, kind: 'schritt',
    title: 'Die Ableitung der mitdrehenden Basis',
    lead: t`$\v e_\rho$ hat feste Länge, nur seine Richtung ändert sich. Darum steht seine Ableitung senkrecht auf ihm.`,
    look: [
      t`Die Änderung eines Einheitsvektors steht senkrecht auf ihm.`,
      t`Für kleine Winkel gilt $|\Delta\v e_\rho|\approx\Delta\varphi$.`,
    ],
    formula: t`\dot{\v e}_\rho=\dot\varphi\,\v e_\varphi,\qquad \dot{\v e}_\varphi=-\dot\varphi\,\v e_\rho`,
  },
  {
    id: 'm-geschwindigkeit-zylindrisch', chapter: 2, kind: 'interaktiv',
    title: 'Geschwindigkeit in Zylinder- und Kugelkoordinaten',
    lead: t`Stelle die Raten der Koordinaten ein. Die Geschwindigkeit setzt sich aus drei zueinander senkrechten Anteilen zusammen.`,
    look: [
      t`Der Anteil in $\v e_\varphi$-Richtung ist $\rho\dot\varphi$, nicht $\dot\varphi$.`,
      t`$\v v$ liegt tangential an der Bahn, nicht an einer Koordinatenlinie.`,
    ],
    formula: t`\begin{gathered}\v v=\dot\rho\,\v e_\rho+\rho\dot\varphi\,\v e_\varphi+\dot z\,\v e_z\\ \v v=\dot r\,\v e_r+r\dot\theta\,\v e_\theta+r\sin\theta\,\dot\psi\,\v e_\psi\end{gathered}`,
  },
  {
    id: 'm-kreisbewegung-komponenten', chapter: 2, kind: 'interaktiv',
    title: 'Kreisbewegung und ihre Komponenten',
    lead: t`Ein Punkt läuft auf einem Kreis. Seine Koordinaten und Geschwindigkeitskomponenten sind über der Zeit aufgetragen.`,
    look: [
      t`Die Geschwindigkeitskomponente ist die Steigung der Ortskurve.`,
      t`Ist $x$ maximal, ist $\dot x=0$.`,
    ],
    formula: t`\begin{gathered}x=R\cos\varphi\\ \dot x=-R\dot\varphi\sin\varphi\end{gathered}`,
  },
  {
    id: 'm-winkelgeschwindigkeit', chapter: 2, kind: 'schritt',
    title: 'Der Vektor der Winkelgeschwindigkeit',
    lead: t`Die Kreisbewegung lässt sich mit einem Vektor $\v\omega$ auf der Drehachse schreiben. Dann ist die Geschwindigkeit ein Kreuzprodukt.`,
    look: [
      t`Die Richtung von $\v\omega$ folgt der Rechte-Hand-Regel.`,
      t`Der Ursprung darf irgendwo auf der Achse liegen.`,
    ],
    formula: t`\v v=\v\omega\times\v r`,
  },
  {
    id: 'm-drehfeld', chapter: 2, kind: 'interaktiv',
    title: 'Geschwindigkeiten bei einer Drehung',
    lead: t`Alle Punkte drehen mit derselben Winkelgeschwindigkeit um die Achse. Ihre Geschwindigkeiten sind trotzdem verschieden.`,
    look: [
      t`Doppelter Abstand zur Achse bedeutet doppelte Schnelligkeit.`,
      t`Jeder Pfeil ist tangential an den Kreis seines Punktes.`,
    ],
    formula: t`\v v=\v\omega\times\v r,\qquad |\v v|=|\v\omega|\,\rho`,
  },

  /* Kapitel 3 – Kinematik starrer Körper */
  {
    id: 'm-sdpg-beweis', chapter: 3, kind: 'schritt',
    title: 'Der Satz der projizierten Geschwindigkeiten',
    lead: t`Im starren Körper bleibt jeder Abstand gleich. Daraus folgt eine Bedingung für die Geschwindigkeiten zweier beliebiger Punkte.`,
    look: [
      t`Die Geschwindigkeiten selbst dürfen verschieden sein.`,
      t`Gleich sind nur ihre Projektionen auf die Verbindungsgerade.`,
    ],
    formula: t`\v v_M\cdot\v{MN}=\v v_N\cdot\v{MN}`,
  },
  {
    id: 'm-sdpg', chapter: 3, kind: 'interaktiv',
    title: 'Projizierte Geschwindigkeiten ausprobieren',
    lead: t`Verändere die Geschwindigkeit eines Punktes und prüfe, ob sie zu einem starren Körper passt.`,
    look: [
      t`Sind die Projektionen verschieden, müsste sich der Abstand ändern.`,
      t`Der Anteil quer zur Verbindung ist frei.`,
    ],
    formula: t`\v v_M\cdot\v{MN}=\v v_N\cdot\v{MN}`,
  },
  {
    id: 'm-leiter', chapter: 3, kind: 'interaktiv',
    title: 'Die gleitende Leiter',
    lead: t`Eine Leiter rutscht an Wand und Boden. Der Satz der projizierten Geschwindigkeiten liefert aus der einen Geschwindigkeit die andere.`,
    look: [
      t`Die Projektionen auf die Leiter sind immer gleich lang.`,
      t`Liegt die Leiter flach, ist $B$ viel schneller als $A$.`,
    ],
    formula: t`|\v v_B|=|\v v_A|\cot\alpha`,
  },
  {
    id: 'm-translation-beweis', chapter: 3, kind: 'schritt',
    title: 'Translation',
    lead: t`Verschiebt sich ein Körper ohne Drehung, haben alle Punkte dieselbe Geschwindigkeit.`,
    look: [
      t`Der Pfeil von $M$ nach $N$ ändert weder Länge noch Richtung.`,
      t`Alle Bahnen sind kongruent, nur verschoben.`,
    ],
    formula: t`\v v_M(t)=\v v_N(t)`,
  },
  {
    id: 'm-translation', chapter: 3, kind: 'interaktiv',
    title: 'Translation auf geraden und krummen Bahnen',
    lead: t`Eine Translation muss nicht geradlinig sein. Vergleiche die Bahnformen mit einer Drehung.`,
    look: [
      t`Auch auf Kreisbahnen dreht sich der Körper nicht, wie die Gondel eines Riesenrads.`,
      t`Bei der Drehung sind die Geschwindigkeiten verschieden.`,
    ],
    formula: t`\v v_M=\v v_N\quad\text{für alle }M,N`,
  },
  {
    id: 'm-kurbeltrieb', chapter: 3, kind: 'interaktiv',
    title: 'Momentane Translation am Kurbeltrieb',
    lead: t`Die Schubstange dreht sich im Allgemeinen. In bestimmten Lagen haben aber alle ihre Punkte für einen Augenblick dieselbe Geschwindigkeit.`,
    look: [
      t`Steht die Kurbel senkrecht, ist $\omega_{\text{Stange}}=0$.`,
      t`Einen Augenblick später sind die Pfeile wieder verschieden.`,
    ],
    formula: t`\omega=0\;\Rightarrow\;\v v_A=\v v_B`,
  },
  {
    id: 'm-ruhende-achse', chapter: 3, kind: 'schritt',
    title: 'Zwei ruhende Punkte ergeben eine Achse',
    lead: t`Ruhen zwei Punkte eines starren Körpers, dann ruht die ganze Gerade durch sie.`,
    look: [
      t`Der Anteil längs der Geraden verschwindet wegen der Projektionen.`,
      t`Der Anteil quer dazu würde die Gerade knicken.`,
    ],
    formula: t`\v v_A=\v v_B=\v 0\;\Rightarrow\;\v v_C=\v 0\quad(C\in AB)`,
  },
  {
    id: 'm-kreisbahn', chapter: 3, kind: 'schritt',
    title: 'Jeder Punkt läuft auf einem Kreis',
    lead: t`Bei einer Drehung um eine feste Achse bleibt jedem Punkt nur eine Kreisbahn um diese Achse.`,
    look: [
      t`Abstand zur Achse und Höhe können sich nicht ändern.`,
      t`Verwendet wird nur, dass Abstände und Winkel fest sind.`,
    ],
    formula: t`\dot\rho=0,\qquad \dot z=0`,
  },
  {
    id: 'm-gleiche-winkelgeschwindigkeit', chapter: 3, kind: 'schritt',
    title: 'Eine Winkelgeschwindigkeit für alle',
    lead: t`Alle Punkte eines rotierenden starren Körpers drehen gleich schnell. Sonst würden sich ihre Abstände ändern.`,
    look: [
      t`Die Radien dürfen verschieden sein, der Winkel pro Zeit nicht.`,
      t`Der Satz der projizierten Geschwindigkeiten erzwingt $\dot\varphi_P=\dot\varphi_Q$.`,
    ],
    formula: t`\dot\varphi_P=\dot\varphi_Q=\omega`,
  },
  {
    id: 'm-rotation', chapter: 3, kind: 'interaktiv',
    title: 'Rotation um eine feste Achse',
    lead: t`Drehe den Körper und beobachte Bahnen und Geschwindigkeiten seiner Punkte.`,
    look: [
      t`Punkte auf der Achse ruhen.`,
      t`Die Geschwindigkeit wächst linear mit dem Abstand von der Achse.`,
    ],
    formula: t`\v v_M=\v\omega\times\v{OM},\qquad O\in\mu`,
  },
  {
    id: 'm-bezugspunkt-achse', chapter: 3, kind: 'interaktiv',
    title: 'Der Bezugspunkt auf der Achse ist frei',
    lead: t`In $\v v_M=\v\omega\times\v{OM}$ darf $O$ irgendwo auf der Achse liegen. Verschiebe $O$ und prüfe die Parallelogrammfläche.`,
    look: [
      t`Das Parallelogramm wird schief, seine Fläche bleibt gleich.`,
      t`Es zählt nur der Abstand $|\v{AM}|$ von der Achse.`,
    ],
    formula: t`|\v v_M|=|\v\omega\times\v{OM}|=|\v\omega|\,|\v{AM}|`,
  },
  {
    id: 'm-wuerfel-rotation', chapter: 3, kind: 'schritt',
    title: 'Die Drehachse eines Würfels finden',
    lead: t`Aus wenigen bekannten Geschwindigkeiten folgen $\v\omega$ und die Drehachse.`,
    look: [
      t`Zuerst der Satz der projizierten Geschwindigkeiten, dann $\v v=\v\omega\times\v r$.`,
      t`Am Ende zeigt die Probe, welche Ecken ruhen.`,
    ],
    formula: t`\v v_A=\v\omega\times\v{EA}`,
  },
  {
    id: 'm-rollen-achse', chapter: 3, kind: 'schritt',
    title: 'Die momentane Drehachse beim Rollen',
    lead: t`Ein rollender Zylinder dreht sich in jedem Augenblick um seine Berührlinie mit dem Boden.`,
    look: [
      t`Der oberste Punkt ist doppelt so schnell wie die Zylinderachse.`,
      t`Die Momentanachse wandert mit dem Zylinder mit.`,
    ],
    formula: t`v_{\text{oben}}=2\,v_C`,
  },
  {
    id: 'm-rollen-gleiten', chapter: 3, kind: 'interaktiv',
    title: 'Rollen oder Gleiten',
    lead: t`Ein Rad berührt ein Band. Ob es rollt, entscheidet allein der Vergleich der beiden Geschwindigkeiten am Kontaktpunkt.`,
    look: [
      t`Rollen heisst gleiche Geschwindigkeit, nicht unbedingt null.`,
      t`Der Ring markiert den momentanen Drehpunkt des Rades.`,
    ],
    formula: t`v_C-\omega R=u`,
  },
  {
    id: 'm-kreiselung-beweis', chapter: 3, kind: 'schritt',
    title: 'Ein fester Punkt ergibt eine Momentanachse',
    lead: t`Ruht nur ein einziger Punkt, gibt es trotzdem in jedem Augenblick eine ganze ruhende Gerade durch ihn.`,
    look: [
      t`Die Achse ist der Schnitt zweier Ebenen senkrecht zu den Geschwindigkeiten.`,
      t`Sie gilt nur für diesen Augenblick.`,
    ],
    formula: t`\v v_M=\v\omega\times\v{OM}`,
  },
  {
    id: 'm-kreisel', chapter: 3, kind: 'interaktiv',
    title: 'Kreisel und wandernde Momentanachse',
    lead: t`Ein Kegel bewegt sich mit ruhender Spitze auf dem Boden. Seine Momentanachse wandert mit.`,
    look: [
      t`Beim Rollen ist die Berührlinie die Momentanachse.`,
      t`Jeder Punkt bleibt auf einer Kugel um $O$.`,
    ],
    formula: t`\v v=\v\omega(t)\times\v r`,
  },
  {
    id: 'm-allgemeine-bewegung', chapter: 3, kind: 'schritt',
    title: 'Translation plus Drehung',
    lead: t`Die Geschwindigkeit eines Punktes zerlegt sich in die eines Bezugspunktes und eine Drehung um diesen.`,
    look: [
      t`Der graue Anteil ist für alle Punkte gleich.`,
      t`Der violette Anteil steht senkrecht auf der Verbindung zum Bezugspunkt.`,
    ],
    formula: t`\v v_M=\v v_B+\v\omega\times\v{BM}`,
  },
  {
    id: 'm-mitfahren', chapter: 3, kind: 'interaktiv',
    title: 'Mit dem Bezugspunkt mitfahren',
    lead: t`Fährt die Kamera mit einem Punkt mit, bleibt von der Bewegung nur eine Drehung übrig. Das gilt für jeden gewählten Punkt.`,
    look: [
      t`Der Drehwinkel ist für $B$ und $C$ derselbe.`,
      t`Darum ist $\v\omega$ eine Eigenschaft des ganzen Körpers.`,
    ],
    formula: t`\v\omega_B=\v\omega_C=\v\omega`,
  },
  {
    id: 'm-geschwindigkeitsfeld', chapter: 3, kind: 'interaktiv',
    title: 'Das Geschwindigkeitsfeld einer Platte',
    lead: t`Alle Geschwindigkeiten der Platte folgen aus einem Punkt und $\omega$. Wechsle den Bezugspunkt.`,
    look: [
      t`Die Zerlegung hängt vom Bezugspunkt ab, das Ergebnis nicht.`,
      t`Ein Punkt der Ebene ist momentan in Ruhe.`,
    ],
    formula: t`\v v_M=\v v_B+\v\omega\times\v{BM}`,
  },
  {
    id: 'm-wuerfel-allgemein', chapter: 3, kind: 'schritt',
    title: 'Aus drei Geschwindigkeiten alles berechnen',
    lead: t`Drei bekannte Geschwindigkeiten an einem Würfel bestimmen $\v\omega$ und damit die Geschwindigkeit jeder Ecke.`,
    look: [
      t`Zwei gleiche Geschwindigkeiten verraten die Richtung von $\v\omega$.`,
      t`Danach genügt die Grundgleichung.`,
    ],
    formula: t`\v v_M=\v v_B+\v\omega\times\v{BM}`,
  },
  {
    id: 'm-invarianten', chapter: 3, kind: 'interaktiv',
    title: 'Was bei jedem Bezugspunkt gleich bleibt',
    lead: t`Verschiebe den Bezugspunkt $P$ durch den Körper. Zwei Grössen ändern sich dabei nicht.`,
    look: [
      t`$\v\omega$ ist überall dieselbe.`,
      t`Auch der Anteil von $\v v_P$ längs $\v\omega$ bleibt gleich.`,
    ],
    formula: t`\v v_P\cdot\v\omega=\v v_B\cdot\v\omega`,
  },
  {
    id: 'm-zentralachse', chapter: 3, kind: 'schritt',
    title: 'Die Zentralachse konstruieren',
    lead: t`Es gibt eine Gerade, auf der die Geschwindigkeit parallel zu $\v\omega$ ist. Um sie herum ist die Bewegung eine Schraubung.`,
    look: [
      t`Der Drehanteil hebt den senkrechten Teil von $\v v_B$ genau auf.`,
      t`Auf der Zentralachse ist $|\v v|$ am kleinsten.`,
    ],
    formula: t`\v v_P=\v v_\omega+\v\omega\times\v{ZP},\qquad Z\in\zeta`,
  },
  {
    id: 'm-schraubung', chapter: 3, kind: 'interaktiv',
    title: 'Drehen, Schieben, Schrauben',
    lead: t`Stelle $\v\omega$ und $\v v_B$ ein und sieh, welche Bewegungsart entsteht und wo die Zentralachse liegt.`,
    look: [
      t`Ist $\v v_\omega=\v 0$, ist es eine reine Drehung um $\zeta$.`,
      t`Ist $\v\omega=\v 0$, ist es eine Translation.`,
    ],
    formula: t`\v v_B=\v v_\omega+\v v_B^{\perp}`,
  },
  {
    id: 'm-wuerfel-schraubung', chapter: 3, kind: 'schritt',
    title: 'Zentralachse eines Würfels',
    lead: t`Aus der Kinemate in einer Ecke wird die Zentralachse Schritt für Schritt berechnet.`,
    look: [
      t`Längs $\v\omega$ verschoben bleibt die Geschwindigkeit gleich.`,
      t`Die Achse wird als Gerade mit Parameter $\lambda$ angegeben.`,
    ],
    formula: t`\v v_P=\v v_B+\v\omega\times\v{BP}=\v v_\omega`,
  },
  {
    id: 'm-ebene-bewegung', chapter: 3, kind: 'schritt',
    title: 'Ebene Bewegung',
    lead: t`Bleiben alle Punkte in ihrer Ebene, kann $\v\omega$ nur senkrecht zu dieser Ebene stehen.`,
    look: [
      t`Ein gekipptes $\v\omega$ würde Punkte aus der Ebene führen.`,
      t`Übrig bleibt eine einzige Zahl $\omega_z$.`,
    ],
    formula: t`\v\omega=\omega\,\v e_z`,
  },
  {
    id: 'm-momentanzentrum', chapter: 3, kind: 'interaktiv',
    title: 'Das Momentanzentrum konstruieren',
    lead: t`Zwei Geschwindigkeitsrichtungen genügen, um den momentan ruhenden Punkt $Z$ zu finden.`,
    look: [
      t`$Z$ liegt im Schnitt der Lote auf die Geschwindigkeiten.`,
      t`Parallele Lote bedeuten Translation. Fallen die Lote zusammen, braucht man auch die Beträge.`,
    ],
    formula: t`|\v v_A|=\omega\,|\v{ZA}|,\qquad \v v_A\perp\v{ZA}`,
  },
  {
    id: 'm-leiter-momentanzentrum', chapter: 3, kind: 'schritt',
    title: 'Die Leiter mit dem Momentanzentrum',
    lead: t`Eine gleitende Leiter, gelöst mit dem Momentanzentrum statt mit Projektionen.`,
    look: [
      t`$Z$ liegt ausserhalb der Leiter.`,
      t`$Z$ wandert auf einem Kreis um die Ecke zwischen Wand und Boden.`,
    ],
    formula: t`\omega=\frac{v_H}{L\sin\varphi}`,
  },
  {
    id: 'm-rad-momentanzentrum', chapter: 3, kind: 'interaktiv',
    title: 'Das rollende Rad als Drehung um den Boden',
    lead: t`Beim Rollen ist der Berührpunkt $Z$ momentan in Ruhe. Ziehe $P$ über das Rad.`,
    look: [
      t`$\v v_P$ steht senkrecht auf dem Strahl $ZP$.`,
      t`Die Schnelligkeit wächst mit der Länge des Strahls.`,
    ],
    formula: t`v_P=\omega\,|\v{ZP}|`,
  },
  {
    id: 'm-polbahnen', chapter: 3, kind: 'interaktiv',
    title: 'Feste und bewegliche Polbahn',
    lead: t`Das Momentanzentrum $Z$ wandert. Seine Spur im Raum ist die feste, seine Spur im Körper die bewegliche Polbahn. Die beiden rollen aufeinander ab.`,
    look: [
      t`Die beiden Kurven berühren sich immer in $Z$.`,
      t`Sie rollen ohne zu gleiten.`,
    ],
    formula: t`\v v_Z=\v 0`,
  },
  {
    id: 'm-planetengetriebe-herleitung', chapter: 3, kind: 'schritt',
    title: 'Planetengetriebe berechnen',
    lead: t`Aus zwei Rollbedingungen und dem Momentanzentrum des Planeten folgen seine Drehung und die des Arms.`,
    look: [
      t`An jedem Berührpunkt haben beide Körper dieselbe Geschwindigkeit.`,
      t`Die Geschwindigkeit wächst linear längs der Geraden durch $P$ und $Q$.`,
    ],
    formula: t`\omega_{\text{Arm}}=\frac{\omega_1R_1+\omega_2R_2}{R_1+R_2},\qquad \omega_3=\frac{\omega_2R_2-\omega_1R_1}{R_2-R_1}`,
  },
  {
    id: 'm-planetengetriebe', chapter: 3, kind: 'interaktiv',
    title: 'Planetengetriebe in Bewegung',
    lead: t`Stelle die Drehung von Sonne und Hohlrad ein. Planet und Arm folgen zwingend.`,
    look: [
      t`Die Zähne bleiben an beiden Berührpunkten im Eingriff.`,
      t`Bei $\omega_2R_2=\omega_1R_1$ dreht sich der Planet nicht um sich selbst.`,
    ],
    formula: t`\omega_3=\frac{\omega_2R_2-\omega_1R_1}{R_2-R_1}`,
  },
  {
    id: 'm-gelenkparallelogramm', chapter: 3, kind: 'interaktiv',
    title: 'Das Gelenkparallelogramm',
    lead: t`Vier Stäbe bilden ein Parallelogramm. Die Geschwindigkeit der Ecke $C$ muss über $B$ und über $D$ dieselbe sein.`,
    look: [
      t`Die Wege treffen sich nur, wenn gegenüberliegende Stäbe gleich schnell drehen.`,
      t`Gerechnet wird mit ruhendem Punkt $A$.`,
    ],
    formula: t`\omega_{AB}=\omega_{DC},\qquad \omega_{BC}=\omega_{AD}`,
  },
];
