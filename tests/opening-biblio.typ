// beautitled-opening-page, and the bibliography title when parts are enabled.
#import "/src/lib.typ": *

#set page(width: 12cm, height: 9cm, header: context if not beautitled-opening-page() [
  RUNNING #beautitled-header()
])
#set text(lang: "fr")
#beautitled-setup(style: "minimal", enable-parts: true, chapter-pagebreak: true)
#show: beautitled-init

#beautitled-toc()

= Analyse
== Limites
#lorem(20) @x
#pagebreak()
Suite.
=== Une section
Texte.
== Dérivées
Texte.

#bibliography("refs.bib")

// Reads the result: which pages open, and the outline entries.
#context {
  let titles = query(<_btl-internal>)
  let opening = titles.filter(h => h.level <= 2).map(h => h.location().page())
  assert.eq(opening, (2, 3, 5, 6), message: "opening pages: " + repr(opening))
  assert.eq(titles.last().level, 2, message: "the bibliography is not a chapter")
  assert.eq(titles.last().body, [Bibliographie], message: "the bibliography is numbered")
  assert.eq(part-counter.get().first(), 1, message: "the bibliography counts as a part")
  assert.eq(chapter-counter.get().first(), 2)
}
