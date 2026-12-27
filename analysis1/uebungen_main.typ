// Eigenständiges PDF: Übungsheft, 5 Aufgaben pro Vorlesungswoche mit Lösungen
#import "ueb.typ": *
#show: skript
#set page(margin: (x: 2.4cm, top: 2.6cm, bottom: 2.1cm))
#show heading.where(level: 2): it => block(sticky: true, above: 1.5em, below: 0.9em, text(font: sans, size: 14.5pt, weight: "bold", it.body))
#page(header: none, footer: none)[
  #v(1.2cm)
  #text(font: sans, size: 40pt, weight: "bold")[Übungen Analysis I]
  #v(-0.7cm)
  #line(length: 100%, stroke: 0.8pt)
  #text(font: sans, size: 13pt)[$14$ Wochen, $70$ Aufgaben, alle mit ausführlicher Lösung]
  #v(0.7cm)
  Pro Vorlesungswoche gibt es fünf Aufgaben, von der Verständnisfrage bis zu einer Aufgabe, die bewusst schwerer ist als die Prüfung:
  #v(0.2cm)
  #table(columns: (auto, 1fr), stroke: none, inset: (x: 4pt, y: 5pt), align: (left + horizon, left + horizon),
    _stufe(0), [Begriffe und Sätze. Kaum Rechnung, dafür Begründungen und Gegenbeispiele.],
    _stufe(1), [Grundtechnik der Woche. Das muss ohne Nachschlagen gehen.],
    _stufe(2), [Mehrere Schritte oder mehrere Techniken.],
    _stufe(3), [Etwa so anspruchsvoll wie eine schwierige Prüfungsaufgabe.],
    _stufe(4), [Zum Knobeln. Wer nur mit dem Tipp oder erst mit der Lösung durchkommt, ist trotzdem gut unterwegs.])
  #v(0.2cm)
  #rezept([So arbeitest du damit])[
    + Alle fünf Aufgaben ohne Skript versuchen. Die Lösungen beginnen immer auf einer neuen Seite.
    + Steckst du länger als $10$ Minuten fest: nur die ersten Zeilen der Lösung lesen (die «Idee»), dann selbst weiterrechnen.
    + Korrigieren und den Fehler benennen: Technik, Rechenfehler oder Satz falsch angewendet?
    + Falsche Aufgaben nach ein paar Tagen nochmals lösen, ohne Hilfe.
    Klappen die ersten vier Aufgaben einer Woche, sitzt der Stoff.
  ]
  #text(size: 9pt, style: "italic")[Die Aufgaben sind eigens für dieses Heft geschrieben, im Stil der Serien und der Basisprüfung. Es sind keine Originalaufgaben aus alten ETH-Prüfungen. Die Themen folgen den Wochen im Lernskript.]
]
#page(header: none)[
  #text(font: sans, size: 23pt, weight: "bold")[Inhalt]
  #v(0.6cm)
  #show outline.entry.where(level: 1): it => { v(0.7em); link(it.element.location(), it.indented(box(width: 1.7cm)[Woche #it.prefix()], it.inner())) }
  #outline(title: none, depth: 1, indent: 0em)
]
#for i in range(1, 15) { include "u" + (if i < 10 { "0" } else { "" }) + str(i) + ".typ" }
