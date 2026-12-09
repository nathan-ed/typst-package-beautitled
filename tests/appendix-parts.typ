// Regression fixture for beautitled-appendix with parts and direct calls.
//
// English preset, "technical" style (it prints the chapter in section
// numbers), a style of its own for the appendix, ref-numbering: "full" and a
// custom appendix numbering. Asserted by tests/check-refs.sh.
//
// Run: typst compile --root .. tests/appendix-parts.typ out.pdf && pdftotext out.pdf -

#import "../src/lib.typ": *

#set page(paper: "a4", margin: 2cm)
#set text(size: 10pt, lang: "en")

#preset-english()
#beautitled-setup(style: "technical", ref-numbering: "full", part-fullpage: false)

#beautitled-toc()

#part(label: <p1>)[Main matter]
#chapter(label: <intro>)[Introduction]
#section(label: <intro-sec>)[Scope]

CHK-p-before: #beautitled-ref(<proofs>)

#chapter[Results]
#section[First result]
#section(label: <res-sec>)[Second result]

#beautitled-appendix(style: "academic", numbering: "A.")

#chapter(label: <proofs>)[Proofs]
#section(label: <proofs-sec>)[Lemmas]
#subsection(label: <proofs-sub>)[A lemma]

CHK-p-appsec: #beautitled-ref(<proofs-sec>)

CHK-p-appsub: #beautitled-ref(<proofs-sub>)

CHK-p-back: #beautitled-ref(<res-sec>)

CHK-p-short: #beautitled-ref(<proofs>, short: true)

#chapter(label: <tables>)[Tables]

CHK-p-second: #beautitled-ref(<tables>)
