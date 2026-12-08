// Compile check: every spacing option, in every heading style and with a TOC.
// Asserted by tests/check-refs.sh (the file must compile; the look is checked
// by eye). With every option left at auto, output is pixel-identical to the
// style's own spacing.

#import "../src/lib.typ": *

#set page(paper: "a4", margin: 1cm)
#set text(size: 7pt)

#beautitled-setup(
  part-fullpage: false, part-pagebreak: false, chapter-pagebreak: false,
  subsubsection-above: 1.5em, subsubsection-below: 0.8em,
  part-number-gap: 1em, chapter-number-gap: 1em, section-number-gap: 1em,
  subsection-number-gap: 1em, subsubsection-number-gap: 1em,
  toc-part-above: 1em, toc-chapter-above: 0.8em, toc-section-above: 0.4em,
  toc-subsection-above: 0.2em,
)

#beautitled-toc(depth: 4)

#for st in beautitled-styles.keys() {
  beautitled-setup(style: st)
  part[Partie #st]
  chapter[Chapitre]
  section[Section]
  subsection[Sous-section]
  subsubsection[Paragraphe]
  [CHK-spacing-#st]
  parbreak()
}
