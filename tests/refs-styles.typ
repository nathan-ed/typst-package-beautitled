// Regression fixture: in every style, beautitled-ref prints the number the
// heading shows (ref-numbering: "heading", the default). Asserted by
// tests/check-refs.sh, one CHK-<style> line per style.

#import "../src/lib.typ": *

#set page(paper: "a4", margin: 1cm)
#set text(size: 7pt)

#let styles = ("academic", "anchor", "bold", "classic", "classical", "clean", "creative", "educational", "elegant", "folio", "magazine", "minimal", "modern", "notes", "scholarly", "schoolbook", "structured", "technical", "terrace", "textbook", "titled", "vintage")

#for st in styles {
  beautitled-setup(style: st, chapter-pagebreak: false, part-pagebreak: false)
  chapter-counter.update(2)
  chapter(label: label("ch-" + st))[Chapitre]
  section-counter.update(3)
  section(label: label("sec-" + st))[Section]
  subsection(label: label("sub-" + st))[Sous-section]
  subsubsection(label: label("ssub-" + st))[Paragraphe]
  [CHK-#st: #beautitled-ref(label("ch-" + st)) | #beautitled-ref(label("sec-" + st)) | #beautitled-ref(label("sub-" + st)) | #beautitled-ref(label("ssub-" + st))]
  parbreak()
}
