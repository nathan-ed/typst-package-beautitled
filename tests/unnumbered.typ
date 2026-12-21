// heading(numbering: none) under beautitled-init: no number, none consumed.
#import "/src/lib.typ": *
#import "/src/typography.typ": _two-digits
#assert.eq((1, 9, 10, 11).map(_two-digits), ("01", "09", "10", "11"))
#set page(height: auto)
#set text(lang: "fr")
#let bodies() = query(<_btl-internal>)

#show: beautitled-init

#heading(level: 1, numbering: none)[Préface]
#context assert.eq(chapter-counter.get().first(), 0)
= Introduction
#context assert.eq(counter(heading).get().first(), 1)
#outline(title: [Plan])
#context assert.eq(counter(heading).get().first(), 1, message: "the outline title stepped the counter")
#heading(level: 2, numbering: none)[Avant-propos]
== Contexte
#context assert.eq(section-counter.get().first(), 1)
#heading(level: 3, numbering: none)[Note]
=== Détail
#context assert.eq(subsection-counter.get().first(), 1)
#heading(level: 4, numbering: none)[Remarque]
==== Point
#context assert.eq(subsubsection-counter.get().first(), 1)
#context { let before = counter(heading).get(); assert.eq(before.len(), 4) }
===== Niveau natif
#context assert.eq(counter(heading).get().len(), 4)

#beautitled-setup(enable-parts: true)
#heading(level: 1, numbering: none)[Partie libre]
#context assert.eq(part-counter.get().first(), 0)
#heading(level: 5, numbering: none)[Paragraphe libre]
#context assert.eq(subsubsection-counter.get().first(), 0)

#context for t in ([Préface], [Avant-propos], [Note], [Remarque], [Partie libre], [Paragraphe libre]) {
  assert(bodies().any(h => h.body == t), message: "numbered: " + repr(t))
}
