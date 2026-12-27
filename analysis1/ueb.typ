// Bausteine für das Übungsheft (uebungen_main.typ)
#import "lib.typ": *
#let _st = (
  ([Verständnis], rgb("#2f86c0")), ([Leicht], rgb("#2a7f5a")), ([Mittel], rgb("#9a7a10")),
  ([Schwer], rgb("#c7641a")), ([Über Prüfungsniveau], rgb("#a3222e")))
#let _stufe(i) = box(fill: _st.at(i).at(1), radius: 2pt, inset: (x: 5pt, y: 2.5pt), baseline: 2.5pt,
  text(font: sans, size: 8pt, weight: "bold", fill: white, _st.at(i).at(0)))
// hohe Formel in der Zeile: Zeilenabstand nach der echten Höhe
#let dm(b) = text(top-edge: "bounds", bottom-edge: "bounds", b)
// Teilaufgaben a), b), c) ...
#let ta(..xs) = enum(numbering: "a)", spacing: 0.75em, ..xs.pos())
#let tipp(b) = text(size: 9.5pt)[#text(font: sans, size: 9pt, weight: "bold", fill: rgb("#2a7f5a"))[Tipp:] #b]
#let idea(b) = [#text(font: sans, size: 9.5pt, weight: "bold", fill: cbl)[Idee.] #b #parbreak()]
#let te(l) = text(font: sans, size: 9.5pt, weight: "bold")[#l)]
#let mit(b) = block(width: 100%, breakable: false, stroke: (left: 1.5pt + crd), inset: (left: 9pt, y: 4pt), spacing: 1.1em,
  [#text(font: sans, size: 9.5pt, weight: "bold", fill: crd)[Das nimmst du mit.] #b])
#let falle(b) = block(width: 100%, breakable: false, stroke: (left: 1.5pt + rgb("#c7641a")), inset: (left: 9pt, y: 4pt), spacing: 1.1em,
  [#text(font: sans, size: 9.5pt, weight: "bold", fill: rgb("#c7641a"))[Typischer Fehler.] #b])
#let ex(title, q, s, fig: none, fw: 5cm) = (title: title, q: q, s: s, fig: fig, fw: fw)
#let bild(name, w) = align(center, image("figs/" + name + ".svg", width: w))

#let uebw(n, title, themen, ..xs) = {
  heading(level: 1, title)
  text(size: 9.5pt, style: "italic")[Themen: #themen]
  heading(level: 2)[Aufgaben]
  for (i, e) in xs.pos().enumerate() {
    block(width: 100%, breakable: false, spacing: 1.25em, radius: 4pt, stroke: 0.6pt + luma(170), inset: (x: 10pt, top: 8pt, bottom: 10pt), {
      grid(columns: (1fr, auto), align: horizon, text(font: sans, size: 10.5pt, weight: "bold")[Aufgabe #n.#(i + 1): #e.title], _stufe(i))
      v(-2pt)
      if e.fig != none { grid(columns: (1fr, e.fw), column-gutter: 12pt, align: (top, center + horizon), e.q, image("figs/" + e.fig + ".svg", width: e.fw)) } else { e.q }
    })
  }
  pagebreak(weak: true)
  heading(level: 2)[Lösungen]
  for (i, e) in xs.pos().enumerate() {
    block(width: 100%, sticky: true, above: if i == 0 { 1em } else { 2.2em }, below: 0.9em, fill: _st.at(i).at(1), radius: 3pt, inset: (x: 9pt, y: 5pt),
      text(font: sans, size: 10pt, weight: "bold", fill: white)[Lösung #n.#(i + 1): #e.title])
    e.s
  }
}
