#import "lib.typ": *
#show: skript

// ---------- Titel ----------
#page(header: none, footer: none, margin: 0pt)[
  #image("figs/cover.svg", width: 100%)
  #pad(x: 2.6cm, top: 0.5cm)[
    #text(font: sans, size: 46pt, weight: "bold")[Analysis I]
    #v(-0.35cm)
    #line(length: 100%, stroke: 0.8pt)
    #v(0.2cm)
    #text(font: sans, size: 14pt)[Maximilian Prym]
    #v(-0.15cm)
    #text(font: sans, size: 12pt, fill: luma(80))[Herbstsemester 2026]
  ]
]

// ---------- Inhalt ----------
#page(header: none)[
  #text(font: sans, size: 23pt, weight: "bold")[Inhaltsverzeichnis]
  #v(0.6cm)
  #show outline.entry.where(level: 1): it => { v(0.55em); text(weight: "bold", it) }
  #outline(title: none, depth: 2, indent: 1.4em)
]

#include "w01.typ"
#include "w02.typ"
#include "w03.typ"
#include "w04.typ"
#include "w05.typ"
#include "w06.typ"
#include "w07.typ"
#include "w08.typ"
#include "w09.typ"
#include "w10.typ"
#include "w11.typ"
#include "w12.typ"
#include "w13.typ"
#include "w14.typ"
#include "resuemee.typ"
#include "anhang.typ"
