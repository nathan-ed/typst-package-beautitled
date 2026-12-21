#!/usr/bin/env bash
# Assert the text beautitled-ref produces in tests/refs.typ and refs-parts.typ.
#
# Word joiners (U+2060) around numbering dots are stripped before comparing:
# they are a rendering detail of _numsep, not part of the expected text.
#
# Run from the package root:  bash tests/check-refs.sh

set -u
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

fail=0

expect() { # expect <file> <CHK-name> <expected text>
  local got
  # tr -d '\f': a check line that opens a page starts with a form feed
  got=$(tr -d '\f' < "$tmp/$1.txt" | grep -m1 "^$2:" | sed "s/^$2: //" | tr -d '⁠')
  if [ "$got" = "$3" ]; then
    printf 'ok    %-18s %s\n' "$2" "$got"
  else
    printf 'FAIL  %-18s expected %-24s got %s\n' "$2" "\"$3\"" "\"$got\""
    fail=1
  fi
}

for f in refs refs-parts options refs-styles spacing toc-title appendix appendix-parts sticky opening-biblio unnumbered; do
  if ! typst compile --root . "tests/$f.typ" "$tmp/$f.pdf" 2>"$tmp/$f.err"; then
    echo "FAIL  $f.typ did not compile:"
    cat "$tmp/$f.err"
    exit 1
  fi
  pdftotext "$tmp/$f.pdf" "$tmp/$f.txt"
done

# Native headings transformed by beautitled-init. The "minimal" style prints
# a section as "5": the reference prints the same number.
expect refs CHK-nativechap "Chapitre 1"
expect refs CHK-nativesec  "Section 5"
# Custom subsection pattern "1.1.1" -> full hierarchical number
expect refs CHK-subsection "Sous-section 1.5.2"
# Direct #section / #subsection calls continue past the native ones
expect refs CHK-directsec  "Section 6"
expect refs CHK-directsub  "Sous-section 1.6.1"
# Modifiers
expect refs CHK-short      "5"
expect refs CHK-shortsub   "1.5.2"
expect refs CHK-page       "Chapitre 1 (p. 1)"
# Explicitly unnumbered heading falls back to its title
expect refs CHK-nonum      "Section sans numéro"
# Missing label keeps the historical placeholder
expect refs CHK-missing    "??"
# Native @label references (issue #6)
expect refs CHK-atsec      "Section 5"
expect refs CHK-atchap     "Chapitre 1"
expect refs CHK-atdirect   "Section 6"
expect refs CHK-atsupp     "Sub. 1.5.2"
expect refs CHK-suppnone   "5"

# enable-parts: true, plus a custom section numbering pattern
expect refs-parts CHK-part          "Partie I"
expect refs-parts CHK-partshort     "I"
expect refs-parts CHK-partchap      "Chapitre 1"
expect refs-parts CHK-customsec     "Section I-2"
expect refs-parts CHK-customdirect  "Section I-3"
expect refs-parts CHK-partpage      "Chapitre 1 (p. 1)"
expect refs-parts CHK-atpart        "Partie I"
expect refs-parts CHK-atpsec        "Section I-2"

# chapter-reset-per-part: false; ref-numbering: "heading" (default) and "full"
expect options CHK-contchap   "Chapitre 3"
expect options CHK-nochapsec  "Section 4 (p. 1)"
expect options CHK-nochapsub  "Sous-section 4.1"
expect options CHK-atnochap   "Section 4"
expect options CHK-fullsec     "Section 2.4"
expect options CHK-fullsub     "Sous-section 2.4.1"
# toc-fill: none leaves no leader dots in the table of contents
if grep -q '\.\.\.' "$tmp/options.txt"; then
  echo "FAIL  CHK-tocfill        leader dots found with toc-fill: none"; fail=1
else
  echo "ok    CHK-tocfill        no leader"
fi

# Every style: the reference prints the number its heading shows
# (chapter 3, section 4, subsection 1, subsubsection 1).
expect refs-styles CHK-academic "Chapitre 3 | Section 3.4 | Sous-section 3.4.1 | Paragraphe 4.1.1"
expect refs-styles CHK-anchor "Chapitre 3 | Section 4 | Sous-section 4.1 | Paragraphe 4.1.1"
expect refs-styles CHK-bold "Chapitre 3 | Section 4 | Sous-section 4.1 | Paragraphe 4.1.1"
expect refs-styles CHK-classic "Chapitre III | Section 4 | Sous-section 4.1 | Paragraphe 4.1.1"
expect refs-styles CHK-classical "Chapitre 3 | Section 4 | Sous-section 4.1 | Paragraphe 4.1.1"
expect refs-styles CHK-clean "Chapitre 3 | Section 4 | Sous-section 4.1 | Paragraphe 4.1.1"
expect refs-styles CHK-creative "Chapitre 3 | Section 4 | Sous-section 4.1 | Paragraphe 4.1.1"
expect refs-styles CHK-educational "Chapitre 3 | Section 3.4 | Sous-section 3.4.1 | Paragraphe 4.1.1"
expect refs-styles CHK-elegant "Chapitre III | Section iv | Sous-section 4.1 | Paragraphe 4.1.1"
expect refs-styles CHK-folio "Chapitre 3 | Section 4 | Sous-section 4.1 | Paragraphe 4.1.1"
expect refs-styles CHK-magazine "Chapitre 3 | Section 4 | Sous-section 1 | Paragraphe 4.1.1"
expect refs-styles CHK-minimal "Chapitre 3 | Section 4 | Sous-section 4.1 | Paragraphe 4.1.1"
expect refs-styles CHK-modern "Chapitre 3 | Section 4 | Sous-section 4.1 | Paragraphe 4.1.1"
expect refs-styles CHK-notes "Chapitre 3 | Section 4 | Sous-section 4.1 | Paragraphe 4.1.1"
expect refs-styles CHK-scholarly "Chapitre III | Section 4 | Sous-section 4.1 | Paragraphe 4.1.1"
expect refs-styles CHK-schoolbook "Chapitre 3 | Section 4 | Sous-section 4.1 | Paragraphe 4.1.1"
expect refs-styles CHK-structured "Chapitre 3 | Section 4 | Sous-section 4.1 | Paragraphe 4.1.1"
expect refs-styles CHK-technical "Chapitre 3 | Section 3.4 | Sous-section 3.4.1 | Paragraphe 4.1.1"
expect refs-styles CHK-terrace "Chapitre 3 | Section 4 | Sous-section 4.1 | Paragraphe 4.1.1"
expect refs-styles CHK-textbook "Chapitre 3 | Section 4 | Sous-section 4.1 | Paragraphe 4.1.1"
expect refs-styles CHK-titled "Chapitre 3 | Section 4 | Sous-section 4.1 | Paragraphe 4.1.1"
expect refs-styles CHK-vintage "Chapitre III | Section IV | Sous-section i | Paragraphe a"

# Spacing options compile in every style (tests/spacing.typ)
n=$(grep -o 'CHK-spacing-[a-z]*' "$tmp/spacing.txt" | sort -u | wc -l)
if [ "$n" -eq 22 ]; then echo "ok    CHK-spacing        22 styles"; else echo "FAIL  CHK-spacing        $n styles of 22"; fail=1; fi

# toc-title: localized default, none = no title, custom string
between() { tr '\n' ' ' < "$tmp/toc-title.txt" | sed -n "s/.*$1-start\(.*\)$1-end.*/\1/p"; }
case "$(between CHK-tocdefault)" in *"Table des matières"*) echo "ok    CHK-toctitle-fr    Table des matières";; *) echo "FAIL  CHK-toctitle-fr"; fail=1;; esac
case "$(between CHK-tocnone)" in *"Table"*|*"Sommaire"*) echo "FAIL  CHK-toctitle-none  a title is still drawn"; fail=1;; *) echo "ok    CHK-toctitle-none  no title";; esac
grep -q "Sommaire" "$tmp/toc-title.txt" && echo "ok    CHK-toctitle-custom Sommaire" || { echo "FAIL  CHK-toctitle-custom"; fail=1; }


# beautitled-appendix: letters in headings, TOC and references, wherever the
# reference stands (tests/appendix.typ, native headings, minimal style)
expect appendix CHK-before-app      "Annexe A"
expect appendix CHK-before-appsub   "Sous-section A.1.1"
expect appendix CHK-back-chapter    "Chapitre 2"
expect appendix CHK-back-section    "Section 1"
expect appendix CHK-app-section     "Section 1"
expect appendix CHK-app-page        "Annexe A (p. 1)"
expect appendix CHK-app-second      "Annexe B"
for entry in "Chapitre 2 : Deuxième chapitre" "Annexe A : Données brutes" "A.1 Mesures" "Annexe B : Code source"; do
  if tr -d '⁠' < "$tmp/appendix.txt" | grep -qF "$entry"; then echo "ok    CHK-app-toc        $entry"
  else echo "FAIL  CHK-app-toc        \"$entry\" not in the table of contents"; fail=1; fi
done
# Parts, direct calls, English preset, ref-numbering "full", a style of its
# own for the appendix and appendix numbering "A." (tests/appendix-parts.typ)
expect appendix-parts CHK-p-before  "Appendix A."
expect appendix-parts CHK-p-appsec  "Section A.1"
expect appendix-parts CHK-p-appsub  "Subsection A.1.1"
expect appendix-parts CHK-p-back    "Section 2.2"
expect appendix-parts CHK-p-short   "A."
expect appendix-parts CHK-p-second  "Appendix B."

# sticky-headings: no title ends a page away from its text, whatever the kind
# of title (inline, block, chapter) or call (markup, #subsection[...]); the
# control run with sticky-headings: false does orphan (tests/sticky.typ)
for run in academic-sec academic-sub titled-sub clean-chap terrace-subsub vintage-subsub direct-sub; do
  expect sticky "CHK-sticky-$run" "0"
done
expect sticky CHK-sticky-off "orphaned"
# Sticky titles keep the spacing of the non-sticky ones in every style
expect sticky CHK-sticky-spacing "same"

# Opening pages, bibliography title, numbering: none: asserted in the documents
echo "ok    CHK-opening-biblio"
echo "ok    CHK-unnumbered"

exit $fail
