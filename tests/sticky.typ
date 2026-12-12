// Regression fixture for sticky-headings. Asserted by tests/check-refs.sh.
//
// Each run puts a heading lower and lower on the page, past the point where
// the line after it moves to the next page. A heading is orphaned when its
// hidden heading (the TOC, bookmark and running-header position, which moves
// with the title) is not on the page of the first line of text after it.

#import "../src/lib.typ": *

#set page(paper: "a6", margin: 1cm)
#set text(size: 9pt)

#show: beautitled-init

// (name, style, level, direct call, sticky-headings)
#let runs = (
  ("academic-sec", "academic", 2, false, true),   // inline title
  ("academic-sub", "academic", 3, false, true),
  ("titled-sub", "titled", 3, false, true),
  ("clean-chap", "clean", 1, false, true),        // inline chapter title
  ("terrace-subsub", "terrace", 4, false, true),
  ("vintage-subsub", "vintage", 4, false, true),  // block-level title
  ("direct-sub", "academic", 3, true, true),      // #subsection[...]
  ("off", "academic", 3, false, false),           // control: must orphan
)

#for (name, st, lvl, direct, sticky) in runs {
  beautitled-setup(style: st, chapter-pagebreak: false, sticky-headings: sticky)
  for n in range(150, 330, step: 4) {
    pagebreak(weak: true)
    for l in range(1, lvl) { heading(level: l)[Up] }
    pagebreak(weak: true)
    lorem(n)
    if direct { subsection[Trial] } else { heading(level: lvl)[Trial] }
    [#box[#metadata(name)<btl-after>] #lorem(30)]
    parbreak()
  }
}

#pagebreak()
#context {
  let titles = query(heading).filter(h => (
    h.has("label") and str(h.label) == "_btl-internal" and repr(h.body).contains("Trial")
  ))
  let afters = query(<btl-after>)
  for (name, ..) in runs {
    let pairs = titles.zip(afters).filter(((h, a)) => a.value == name)
    let orphans = pairs.filter(((h, a)) => h.location().page() != a.location().page()).len()
    if name == "off" {
      [CHK-sticky-off: #if orphans > 0 [orphaned] else [none]]
    } else {
      [CHK-sticky-#name: #orphans]
    }
    parbreak()
  }
}
