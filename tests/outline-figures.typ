// typst compile --root . tests/outline-figures.typ /tmp/outline-figures.pdf
// Issue #7: lists of figures / tables in the TOC style (beautitled-figures,
// beautitled-tables), and a native #outline(...) that no longer turns into a
// numbered chapter under beautitled-init.
#import "/src/lib.typ": *
#show: beautitled-init
#set page(width: 14cm, height: auto, margin: 1cm)
#set text(lang: "fr")

#beautitled-toc()
// A native outline: its title heading used to become "Chapitre 1: Contents"
#outline(title: [Figures (outline natif)], target: figure.where(kind: image))
#beautitled-figures()
#beautitled-tables(style: "classic", level: "chapter")
#beautitled-figures(kind: raw, title: [Codes], separator: [ : ])
#beautitled-figures(target: figure.where(kind: image).or(figure.where(kind: table)),
  title: none)

= Introduction <intro>
#figure(rect(width: 2cm, height: 1cm), caption: [Un rectangle])
== Détails
#figure(table(columns: 2)[a][b], caption: [Une table])
#figure(circle(radius: 0.5cm), caption: [Un cercle])
#figure(```py
print(1)
```, caption: [Un programme])
#figure(rect(width: 1cm, height: 0.5cm))  // no caption: the number alone
= Suite

#context {
  // Two chapters, numbered 1 and 2: the outline titles are not chapters.
  assert.eq(chapter-counter.final().first(), 2)
  assert.eq(counter(heading).final().first(), 2)
  let chapters = query(heading.where(level: 1, outlined: true))
  assert.eq(chapters.len(), 2, message: repr(chapters.map(h => h.body)))
  // The first chapter is still the one labelled <intro>.
  assert(chapters.first().location().page() == query(<intro>).first().location().page())
  // Default titles follow the text language.
  assert.eq(_figures-title(image, beautitled-config.get()), "Table des figures")
  assert.eq(_figures-title(table, beautitled-config.get()), "Liste des tableaux")
  assert.eq(_figures-title(raw, beautitled-config.get()), none)
}
#beautitled-setup(lof-title: "Illustrations")
#context assert.eq(_figures-title(image, beautitled-config.get()), "Illustrations")
