// Regression fixture for beautitled-appendix with native headings.
//
// Chapters after #beautitled-appendix() are "Annexe A", "Annexe B" in their
// headings, the table of contents and references, wherever the reference
// stands; a custom pattern "1.1.1" reads A.1.1 there. Each check prints a
// CHK-<name> line asserted by tests/check-refs.sh.
//
// Run: typst compile --root .. tests/appendix.typ out.pdf && pdftotext out.pdf -

#import "../src/lib.typ": *

#set page(paper: "a4", margin: 2cm)
#set text(size: 10pt, lang: "fr")

#beautitled-setup(style: "minimal", subsection-numbering: "1.1.1")
#show: beautitled-init

#beautitled-toc()

= Premier chapitre <ch1>
CHK-before-app: @app-data

CHK-before-appsub: @app-sub

= Deuxième chapitre <ch2>
== Une section <ch2-sec>

#beautitled-appendix()

= Données brutes <app-data>
== Mesures <app-sec>
=== Détail <app-sub>

CHK-back-chapter: @ch2

CHK-back-section: @ch2-sec

CHK-app-section: @app-sec

CHK-app-page: #beautitled-ref(<app-data>, show-page: true)

= Code source <app-code>

CHK-app-second: @app-code

CHK-native-counter: #context counter(heading).display("1.1")
