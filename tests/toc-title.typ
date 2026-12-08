// Regression fixture for toc-title. Asserted by tests/check-refs.sh.
#import "../src/lib.typ": *
#set page(paper: "a5", margin: 1.5cm)
#set text(lang: "fr")
#beautitled-setup(style: "minimal", toc-style: "simple")

CHK-tocdefault-start
#beautitled-toc()
CHK-tocdefault-end

#beautitled-setup(toc-title: none)
CHK-tocnone-start
#beautitled-toc()
CHK-tocnone-end

#beautitled-setup(toc-title: "Sommaire")
#beautitled-toc()

#chapter[Un]
