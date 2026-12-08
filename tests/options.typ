// Regression fixture for chapter-reset-per-part, ref-numbering and
// toc-fill: none. Asserted by tests/check-refs.sh.

#import "../src/lib.typ": *

#set page(paper: "a4", margin: 2cm)
#set text(size: 10pt)

#beautitled-setup(
  style: "minimal",
  toc-style: "simple",
  enable-parts: true,
  part-fullpage: false,
  chapter-reset-per-part: false,
  ref-numbering: "heading",
  toc-fill: none,
)

#show: beautitled-init

#beautitled-toc()

= Algèbre
== Équations
== Systèmes
=== A
=== B
=== C
=== D <d>
==== Détail <det>

= Géométrie
== Triangles <tri>

CHK-contchap: #beautitled-ref(<tri>)

CHK-nochapsec: #beautitled-ref(<d>, show-page: true)

CHK-nochapsub: #beautitled-ref(<det>)

CHK-atnochap: @d

#beautitled-setup(ref-numbering: "full")

CHK-fullsec: #beautitled-ref(<d>)

CHK-fullsub: #beautitled-ref(<det>)
