#import "@local/ieee-conference:0.1.0": ieee, appendix

#show: ieee.with(
  title: [Conference Paper Title],
  title-note: [Note: Sub-titles are not captured for https://ieeexplore.ieee.org and should not be used.],
  authors: (
    (
      name: "1st Given Name Surname",
      department: "dept. name of organization (of Aff.)",
      organization: "name of organization (of Aff.)",
      location: "City, Country",
      email: "email address or ORCID",
    ),
    (
      name: "2nd Given Name Surname",
      department: "dept. name of organization (of Aff.)",
      organization: "name of organization (of Aff.)",
      location: "City, Country",
      email: "email address or ORCID",
    ),
    (
      name: "3rd Given Name Surname",
      department: "dept. name of organization (of Aff.)",
      organization: "name of organization (of Aff.)",
      location: "City, Country",
      email: "email address or ORCID",
    ),
    (
      name: "4th Given Name Surname",
      department: "dept. name of organization (of Aff.)",
      organization: "name of organization (of Aff.)",
      location: "City, Country",
      email: "email address or ORCID",
    ),
    (
      name: "5th Given Name Surname",
      department: "dept. name of organization (of Aff.)",
      organization: "name of organization (of Aff.)",
      location: "City, Country",
      email: "email address or ORCID",
    ),
    (
      name: "6th Given Name Surname",
      department: "dept. name of organization (of Aff.)",
      organization: "name of organization (of Aff.)",
      location: "City, Country",
      email: "email address or ORCID",
    ),
  ),
  abstract: [
    This document is a model and instructions for Typst. This and the
    `ieee.typ` file define the components of your paper [title, text, heads,
    etc.]. *CRITICAL: Do Not Use Symbols, Special Characters, Footnotes, or
    Math in Paper Title or Abstract.*
  ],
  index-terms: ("component", "formatting", "style", "styling", "insert"),
  bib: bibliography("refs.bib", title: "References", style: "ieee"),
)

= Introduction
This document is a model and instructions for Typst. Please observe the
conference page limits. For more information about how to become an IEEE
Conference author or how to write your paper, please visit IEEE Conference
Author Center website: https://conferences.ieeeauthorcenter.ieee.org/.

== Maintaining the Integrity of the Specifications

The `ieee.typ` template formats your paper and styles the text. All margins,
column widths, line spaces, and text fonts are prescribed; please do not
alter them. You may note peculiarities. For example, the head margin
measures proportionately more than is customary. This measurement and
others are deliberate, using specifications that anticipate your paper as
one part of the entire proceedings, and not as an independent document.
Please do not revise any of the current designations.

= Prepare Your Paper Before Styling
Before you begin to format your paper, first write and save the content as
a separate text file. Complete all content and organizational editing
before formatting. Please note sections @sec:aa to @sec:fat below for more
information on proofreading, spelling and grammar.

Keep your text and graphic files separate until after the text has been
formatted and styled. Do not number text heads---Typst will do that for
you.

== Abbreviations and Acronyms <sec:aa>
Define abbreviations and acronyms the first time they are used in the
text, even after they have been defined in the abstract. Abbreviations
such as IEEE, SI, MKS, CGS, ac, dc, and rms do not have to be defined. Do
not use abbreviations in the title or heads unless they are unavoidable.

== Units
- Use either SI (MKS) or CGS as primary units. (SI units are encouraged.)
  English units may be used as secondary units (in parentheses). An
  exception would be the use of English units as identifiers in trade,
  such as "3.5-inch disk drive".
- Avoid combining SI and CGS units, such as current in amperes and
  magnetic field in oersteds. This often leads to confusion because
  equations do not balance dimensionally.
- Do not mix complete spellings and abbreviations of units: "Wb/m#super[2]"
  or "webers per square meter", not "webers/m#super[2]". Spell out units
  when they appear in text: ". . . a few henries", not ". . . a few H".
- Use a zero before decimal points: "0.25", not ".25". Use "cm#super[3]",
  not "cc".

== Equations
Number equations consecutively. To make your equations more compact, you
may use the solidus ( / ), the exp function, or appropriate exponents.
Italicize Roman symbols for quantities and variables, but not Greek
symbols. Use a long dash rather than a hyphen for a minus sign. Punctuate
equations with commas or periods when they are part of a sentence, as in:

$ a + b = gamma $ <eq:1>

Be sure that the symbols in your equation have been defined before or
immediately following the equation. Use "@eq:1", not "Eq. (1)" or
"equation (1)", except at the beginning of a sentence: "Equation @eq:1
is . . ."

== Some Common Mistakes <sec:scm>
- The word "data" is plural, not singular.
- The subscript for the permeability of vacuum $mu_0$, and other common
  scientific constants, is zero with subscript formatting, not a
  lowercase letter "o".
- A graph within a graph is an "inset", not an "insert".
- Do not use the word "essentially" to mean "approximately" or
  "effectively".
- Be aware of the different meanings of the homophones "affect" and
  "effect", "complement" and "compliment", "discreet" and "discrete",
  "principal" and "principle".
- The abbreviation "i.e." means "that is", and the abbreviation "e.g."
  means "for example".

An excellent style manual for science writers is @young1989.

== Authors and Affiliations <sec:aaa>
*The template is designed for, but not limited to, six authors.* A
minimum of one author is required for all conference articles. Author
names should be listed starting from left to right and then moving down
to the next line. Please keep your affiliations as succinct as possible.

== Identify the Headings <sec:ith>
Headings, or heads, are organizational devices that guide the reader
through your paper. There are two types: component heads and text heads.

== Figures and Tables <sec:fat>
=== Positioning
Place figures and tables at the top and bottom of columns. Avoid placing
them in the middle of columns. Large figures and tables may span across
both columns. Figure captions should be below the figures; table heads
should appear above the tables.

=== Captions
Use 8 point Times New Roman for figure labels.

==== Axis labels
Use words rather than symbols. Write "Magnetization (A/m)", not just
"A/m". This is a level-4 run-in paragraph heading.

==== Units
If including units in the label, present them within parentheses.

#figure(
  table(
    columns: 4,
    stroke: 0.5pt,
    align: center,
    table.header(
      [*Table Head*],
      table.cell(colspan: 3)[*Table Column Head*],
    ),
    [], [*_Table column subhead_*], [*_Subhead_*], [*_Subhead_*],
    [copy], [More table copy#super[a]], [], [],
    table.cell(colspan: 4, align: left)[#text(size: 7pt)[#super[a]Sample of a Table footnote.]],
  ),
  caption: [Table Type Styles],
) <tab:1>

#figure(
  image("fig1.png", width: 80%),
  caption: [Example of a figure caption.],
) <fig:1>

Figure Labels: Use 8 point Times New Roman for Figure labels. Use words
rather than symbols or abbreviations when writing Figure axis labels to
avoid confusing the reader.

#heading(numbering: none, level: 1)[Acknowledgment]

The preferred spelling of the word "acknowledgment" in America is
without an "e" after the "g". Avoid the stilted expression "one of us
(R. B. G.) thanks ...". Instead, try "R. B. G. thanks...". Put sponsor
acknowledgments in the unnumbered footnote on the first page.

#show: appendix

= Proof of the Main Theorem
This is the first appendix. Top-level numbering switches to letters and
prefixes "Appendix A", "Appendix B", etc.

== Lemma
Sub-headings inside an appendix use Arabic numerals (1., 2., ...).

=== Sub-lemma
Third level uses lowercase letters (a), b), ...).

= Additional Experiments
Second appendix.

== Setup
Sub-section under second appendix.
