#import "@local/lu-msc-dissertation:0.1.0": dissertation, preamble, mainmatter, appendix

#show: dissertation.with(
  title: "Title of your dissertation",
  author: "First (Middle) Last name",
  degrees: "BSc (Hons)",
  degree: "Master of Science",
  field: "Cyber Security",
  supervisor: "Title, Supervisor Name",
  date: datetime.today(),
)

// =================== PREAMBLE (roman numerals) ===================
#preamble[
  #include "declaration.typ"
  #pagebreak()

  #include "abstract.typ"
  #pagebreak()

  #include "acknowledgements.typ"
  #pagebreak()

  #outline(title: [Contents], depth: 4, indent: auto)
  #pagebreak()

  #outline(title: [List of Figures], target: figure.where(kind: image))
  #pagebreak()

  #outline(title: [List of Tables], target: figure.where(kind: table))
]

// =================== MAIN MATTER (arabic numerals) ===================
#mainmatter[
  = Introduction
  #include "chapters/introduction.typ"

  = Middle chapters
  #include "chapters/middle.typ"

  = Conclusions
  #include "chapters/conclusion.typ"

  // ---------- Appendix ----------
  #appendix[
    = Introduction <appendix_introduction>
    #include "appendix/introduction.typ"
  ]

  // ---------- References ----------
  #pagebreak()
  #bibliography("ref.bib", title: "References", style: "chicago-author-date")
]
