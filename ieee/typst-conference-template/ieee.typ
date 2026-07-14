// IEEE conference paper template (Typst port of IEEEtran conference class)
// Mirrors layout of IEEE-conference-template-062824.tex

#let ieee(
  title: [Paper Title],
  title-note: none,
  authors: (),
  abstract: none,
  index-terms: (),
  bib: none,
  paper-size: "us-letter",
  body,
) = {
  set document(title: title, author: authors.map(a => a.name).join(", "))

  set page(
    paper: paper-size,
    margin: (left: 0.625in, right: 0.625in, top: 0.75in, bottom: 1.0in),
    columns: 2,
    footer: context {
      set align(center)
      set text(size: 8pt)
      counter(page).display("1")
    },
  )

  set par(justify: true, leading: 0.5em, first-line-indent: 1em)
  set text(font: ("Times New Roman", "TeX Gyre Termes", "Liberation Serif"), size: 10pt)

  // Equation numbering
  set math.equation(numbering: "(1)")
  show math.equation: set block(spacing: 0.65em)

  // Figures: Arabic. Tables: Roman. Captions positioned per IEEE.
  show figure.where(kind: image): set figure(numbering: "1", supplement: [Fig.])
  show figure.where(kind: image): set figure.caption(position: bottom)
  show figure.where(kind: table): set figure(numbering: "I", supplement: [TABLE])
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.caption: it => {
    set text(size: 8pt)
    if it.kind == table {
      align(center)[#smallcaps[#it.supplement #context it.counter.display(it.numbering)] \ #it.body]
    } else {
      [#it.supplement #context it.counter.display(it.numbering).#h(0.5em)#it.body]
    }
  }

  // Section headings.
  // Level 1: I. (Roman, smallcaps, centered, body in title case)
  // Level 2: A. Italic, left
  // Level 3: 1) Italic, left
  // Level 4: a) Italic, run-in paragraph
  // Numbering resolved per-level so each heading shows only its own counter.
  set heading(numbering: (..nums) => {
    let parts = nums.pos()
    let level = parts.len()
    if level == 1 { numbering("I.", parts.last()) }
    else if level == 2 { numbering("A.", parts.last()) }
    else if level == 3 { numbering("1)", parts.last()) }
    else if level == 4 { numbering("a)", parts.last()) }
    else { numbering("1.", parts.last()) }
  })
  show heading: it => {
    set text(weight: "regular")
    let n = if it.numbering != none { [#counter(heading).display() #h(0.3em)] }
    if it.level == 1 {
      set block(above: 1.5em, below: 1em)
      set align(center)
      set text(size: 10pt)
      smallcaps[#n#it.body]
    } else if it.level == 2 {
      set block(above: 1.2em, below: 0.6em)
      set align(left)
      set text(size: 10pt, style: "italic")
      [#n#it.body]
    } else if it.level == 3 {
      set block(above: 1em, below: 0.5em)
      set align(left)
      set text(size: 10pt, style: "italic")
      [#n#it.body]
    } else if it.level == 4 {
      // Run-in paragraph heading
      set text(size: 10pt, style: "italic")
      box[#n#it.body:] + h(0.5em)
    } else {
      set text(size: 10pt, style: "italic")
      box[#it.body:] + h(0.5em)
    }
  }

  // ---- Title + author block (spans both columns) ----
  place(top, scope: "parent", float: true, clearance: 1em)[
    #set align(center)
    #block(text(size: 24pt, title))
    #if title-note != none {
      set text(size: 8pt)
      block(title-note)
    }
    #v(1em)
    #let author-cell(a) = block[
      #set align(center)
      #text(size: 11pt, a.name) \
      #if "department" in a [
        #text(style: "italic", size: 10pt, a.department) \
      ]
      #if "organization" in a [
        #text(style: "italic", size: 10pt, a.organization) \
      ]
      #if "location" in a [
        #text(size: 10pt, a.location) \
      ]
      #if "email" in a [
        #text(size: 10pt, a.email)
      ]
    ]
    #let n = authors.len()
    #let cols = if n <= 1 { 1 } else if n == 2 { 2 } else { 3 }
    #grid(
      columns: cols,
      column-gutter: 1.5em,
      row-gutter: 1em,
      ..authors.map(author-cell)
    )
    #v(1em)
  ]

  // ---- Abstract + index terms ----
  if abstract != none {
    text(size: 9pt, weight: "bold", style: "italic")[Abstract]
    text(size: 9pt, weight: "bold")[---]
    text(size: 9pt)[#abstract]
    parbreak()
  }
  if index-terms.len() > 0 {
    text(size: 9pt, weight: "bold", style: "italic")[Index Terms]
    text(size: 9pt, weight: "bold")[---]
    text(size: 9pt)[#index-terms.join(", ").]
    parbreak()
  }

  // ---- Body ----
  body

  // ---- References ----
  // Caller passes a configured `bibliography(...)` element so the .bib path
  // resolves relative to the caller's file, not this template file.
  if bib != none {
    set text(size: 8pt)
    show bibliography: set heading(numbering: none)
    bib
  }
}

// Appendix block. Switches level-1 numbering to letters (Appendix A, B, ...)
// and resets the heading counter. Wrap appendix sections in this.
//   #show: appendix
//   = First Appendix
//   = Second Appendix
#let appendix(body) = {
  counter(heading).update(0)
  set heading(numbering: (..nums) => {
    let parts = nums.pos()
    let level = parts.len()
    if level == 1 { numbering("A.", parts.last()) }
    else if level == 2 { numbering("1.", parts.last()) }
    else if level == 3 { numbering("a)", parts.last()) }
    else { numbering("i.", parts.last()) }
  })
  show heading.where(level: 1): it => {
    set block(above: 1.5em, below: 1em)
    set align(center)
    set text(size: 10pt, weight: "regular")
    let n = if it.numbering != none { [#counter(heading).display() #h(0.3em)] }
    smallcaps[Appendix #n#it.body]
  }
  body
}
