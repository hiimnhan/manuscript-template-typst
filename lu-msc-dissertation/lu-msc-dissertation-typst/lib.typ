// MSc Dissertation Typst Template
// School of Computing and Communications, Lancaster University
// Typst port of the LaTeX template by Lewis Newsham (2023).
// Conforms with Lancaster University MARP 2022-23 layout (PGR Regs Appendix 2).

#let month-year(d) = {
  let months = (
    "January", "February", "March", "April", "May", "June",
    "July", "August", "September", "October", "November", "December",
  )
  months.at(d.month() - 1) + ", " + str(d.year())
}

#let in-appendix = state("in-appendix", false)

#let label-word(loc) = {
  if in-appendix.at(loc) [Appendix] else [Chapter]
}

#let chap-num-style = "A"
#let main-num-style = "1"

#let main-header = context {
  let here-pos = here()
  let here-page = here-pos.page()

  // Suppress header on chapter-start pages
  let chap-here = query(heading.where(level: 1))
    .filter(c => c.location().page() == here-page)
  if chap-here.len() > 0 { return [] }

  let chaps = query(selector(heading.where(level: 1)).before(here-pos))
  let secs = query(selector(heading.where(level: 2)).before(here-pos))

  let chap-text = if chaps.len() > 0 {
    let c = chaps.last()
    let n = counter(heading).at(c.location()).first()
    let style = if in-appendix.at(c.location()) { chap-num-style } else { main-num-style }
    [#label-word(c.location()) #numbering(style, n). #c.body]
  } else { [] }

  let sec-text = if secs.len() > 0 {
    let s = secs.last()
    let last-chap-page = if chaps.len() > 0 { chaps.last().location().page() } else { 0 }
    if s.location().page() >= last-chap-page {
      let nums = counter(heading).at(s.location())
      let style = if in-appendix.at(s.location()) { "A.1" } else { "1.1" }
      [#numbering(style, ..nums) #s.body]
    } else { [] }
  } else { [] }

  stack(
    grid(
      columns: (1fr, 1fr),
      align(left, emph(chap-text)),
      align(right, emph(sec-text)),
    ),
    v(2pt),
    line(length: 100%, stroke: 1pt),
  )
}

#let title-page(
  title: none,
  author: none,
  degrees: none,
  degree: none,
  field: none,
  supervisor: none,
  date: none,
) = {
  set page(header: none, footer: none, numbering: none)
  align(center)[
    #v(1fr)
    #text(size: 24pt, weight: "bold")[#title]
    #v(1fr)
    #image("assets/lu-logo.svg", width: 60%)
    #v(1cm)
    #text(size: 14pt, weight: "bold")[#author]
    #v(1mm)
    #text(weight: "bold")[#degrees]
    #v(1fr)
    A dissertation submitted for the degree of \
    #emph(degree) in #field
    #v(1fr)
    Supervised by #emph(supervisor)
    #v(1fr)
    School of Computing and Communications \
    #v(1mm)
    Lancaster University
    #v(1fr)
    #month-year(date)
    #v(1fr)
  ]
  // Reset page counter so the first preamble page (declaration) becomes "i"
  counter(page).update(0)
}

// Preamble matter: roman numerals, no header.
// Title page is unnumbered; first numbered preamble page (declaration) shows "i".
#let preamble(body) = {
  set page(numbering: "i", header: none)
  body
}

// Main matter: arabic numerals, italic chapter/section header
#let mainmatter(body) = {
  set page(numbering: "1", header: main-header)
  counter(page).update(1)
  body
}

// Appendix: heading counter resets, "Chapter N" -> "Appendix A"
#let appendix(body) = {
  in-appendix.update(true)
  counter(heading).update(0)
  set heading(numbering: "A.1.1.1")
  body
}

#let dissertation(
  title: none,
  author: none,
  degrees: none,
  degree: none,
  field: none,
  supervisor: none,
  date: none,
  body,
) = {
  assert(title != none, message: "dissertation: `title` is required")
  assert(author != none, message: "dissertation: `author` is required")
  assert(degrees != none, message: "dissertation: `degrees` is required")
  assert(degree != none, message: "dissertation: `degree` is required")
  assert(field != none, message: "dissertation: `field` is required")
  assert(supervisor != none, message: "dissertation: `supervisor` is required")
  assert(date != none, message: "dissertation: `date` is required")

  set document(title: title, author: author)
  set text(size: 12pt, lang: "en", hyphenate: false, font: "New Computer Modern")
  show math.equation: set text(font: "New Computer Modern Math")
  set math.equation(numbering: "(1)")
  set par(justify: true, leading: 0.65em, first-line-indent: 0pt)

  // Numbering depth: 4 (matches LaTeX secnumdepth=4, tocdepth=4)
  set heading(numbering: "1.1.1.1", supplement: [Chapter])

  set page(
    paper: "a4",
    margin: (left: 25mm, right: 25mm, top: 25mm, bottom: 25mm),
    header: none,
    footer: context align(center, counter(page).display()),
  )

  // Chapter heading: new page, "Chapter N" / "Appendix A" line, then title
  show heading.where(level: 1): it => context {
    pagebreak(weak: true)
    v(60pt)
    if it.numbering != none {
      let word = label-word(it.location())
      let style = if in-appendix.get() { chap-num-style } else { main-num-style }
      let num = counter(heading).at(it.location()).first()
      text(size: 18pt, weight: "bold")[#word #numbering(style, num)]
      v(18pt)
    }
    text(size: 26pt, weight: "bold", it.body)
    v(28pt)
  }

  show heading.where(level: 2): it => {
    v(8pt)
    text(size: 14pt, weight: "bold", it)
    v(4pt)
  }

  show heading.where(level: 3): it => {
    v(6pt)
    text(size: 12pt, weight: "bold", it)
    v(2pt)
  }

  // Caption style
  show figure.caption: it => [
    #emph(it.supplement) #context it.counter.display(it.numbering): #it.body
  ]

  // TOC: bold chapter entries (level 1), extra spacing before each chapter
  show outline.entry.where(level: 1): it => {
    v(8pt, weak: true)
    strong(it)
  }

  // Cross-reference: heading -> "Chapter N" / "Appendix A"
  show ref: it => {
    let el = it.element
    if el != none and el.func() == heading and el.level == 1 {
      let word = label-word(el.location())
      let style = if in-appendix.at(el.location()) { chap-num-style } else { main-num-style }
      let n = counter(heading).at(el.location()).first()
      link(el.location())[#word #numbering(style, n)]
    } else if el != none and el.func() == heading and in-appendix.at(el.location()) {
      // Appendix sub-heading: "Appendix A.1" instead of default "Chapter A.1"
      let nums = counter(heading).at(el.location())
      link(el.location())[Appendix #numbering(el.numbering, ..nums)]
    } else {
      it
    }
  }

  title-page(
    title: title,
    author: author,
    degrees: degrees,
    degree: degree,
    field: field,
    supervisor: supervisor,
    date: date,
  )

  body
}
