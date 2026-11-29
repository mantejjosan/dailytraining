#import "variables.typ": *

// ------------------------------------------------------------
// Global page and typography settings
// ------------------------------------------------------------
#set document(title: reportTitle, author: candidateName)
#set page(
  paper: "a4",
  margin: (left: 3.5cm, top: 2.5cm, right: 1.25cm, bottom: 1.25cm),
  numbering: "1",
  number-align: center,
)
#set text(font: "Times New Roman", size: 12pt, lang: "en-GB", region: "GB")
#set par(justify: true, leading: 1em, spacing: 0.8em, first-line-indent: 0pt)
#set heading(numbering: none)
#set outline(indent: 1em, depth: 3)

// Chapter titles: 16 pt, bold, uppercase, centred.
#show heading.where(level: 1): it => {
  set text(size: 16pt, weight: "bold")
  v(0.6em)
  align(center, it)
  v(0.8em)
}
// Main headings: 14 pt bold. Subheadings: 12 pt bold.
#show heading.where(level: 2): it => {
  set text(size: 14pt, weight: "bold")
  block(above: 0.8em, below: 0.35em, it)
}
#show heading.where(level: 3): it => {
  set text(size: 12pt, weight: "bold")
  block(above: 0.55em, below: 0.25em, it)
}

// Tables: 10 pt, single-spaced. Use #report-table for a centred
// table caption above the table (see styles.typ for details).
#show figure.where(kind: table): set text(size: 10pt)

// Caption styling for figures and tables: Times New Roman, 10 pt italic.
#show figure.caption: set text(font: "Times New Roman", size: 10pt, style: "italic")

// Front matter is roman-numbered. Main chapters restart at Arabic 1.
#include "front-pages/title-page.typ"
#include "front-pages/certificate.typ"
#include "front-pages/declaration.typ"
#include "front-pages/abstract.typ"
#include "front-pages/acknowledgement.typ"
#include "front-pages/lists.typ"

#pagebreak()
= CONTENTS
#outline(title: none, depth: 3)
#pagebreak()

// Main report: four chapters required by the department guidelines.
#set heading(numbering: "1.")
#counter(page).update(1)
#set page(numbering: "1")
#include "chapters/chapter-1.typ"
#include "chapters/chapter-2.typ"
#include "chapters/chapter-3.typ"
#include "chapters/chapter-4.typ"

#set heading(numbering: none)
#include "references.typ"
#include "appendix.typ"
