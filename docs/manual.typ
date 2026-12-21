// beautitled - User Manual
// ============================================================================
#import "@preview/beautitled:0.5.2": *

#set page(margin: 2.5cm)
#set text(font: "Libertinus Serif", size: 11pt)
#set par(justify: true)

#beautitled-setup(
  style: "anchor",
  chapter-prefix: "Chapter",
  section-prefix: "Section",
)
#show: beautitled-init

#align(center)[
  #text(size: 32pt, weight: "bold")[beautitled]
  #v(0.5em)
  #text(size: 16pt, fill: gray)[User Manual]
  #v(0.3em)
  #text(size: 11pt, fill: gray)[Version 0.5.2]
  #v(0.5em)
  #text(size: 11pt)[Nathan Scheinmann]
]

#v(2em)

#beautitled-toc(title: "Table of Contents", style: "simple", title-align: left)

#pagebreak()

// ============================================================================
= Introduction

*beautitled* is a Typst package that provides 22 beautiful, print-friendly title styles for documents. Three next-generation styles offer a calmer, sleeker direction while all 19 original renderers remain available unchanged.

== Features

- *3 next-generation styles* - A focused contemporary collection for new documents
- *19 legacy styles* - Existing style names and rendering remain compatible
- *Print-friendly* - All styles use minimal ink (no heavy backgrounds)
- *Fully configurable* - Colors, sizes, spacing, and numbering
- *Multilingual* - Customizable prefixes for any language
- *Native Typst support* - Works with `= Heading` syntax
- *Optional parts* - LaTeX-like parts above chapters
- *Four heading levels* - Chapter, section, subsection, subsubsection
- *Cross-references* - `beautitled-ref` for labelled heading refs with optional page numbers
- *Lists of figures and tables* - `beautitled-figures` / `beautitled-tables` in the look of the table of contents

// ============================================================================
= Quick Start

== Installation

```typst
#import "@preview/beautitled:0.5.2": *
```

== Basic Usage

```typst
#import "@preview/beautitled:0.5.2": *

#beautitled-setup(style: "anchor")
#show: beautitled-init

= My Chapter Title
== My Section Title
=== My Subsection Title
==== My Subsubsection Title
```

== Parts

Typst has arbitrary heading levels, but no dedicated LaTeX-style `\part`.
*beautitled* adds `#part[...]` and can also remap native headings when parts are enabled.
Using `#part[...]` automatically makes parts the highest outline level for the
rest of the document. Without parts, chapters remain the highest level.

By default (`part-fullpage: true`), each part occupies its own dedicated page with
the title vertically and horizontally centered — matching LaTeX's default `\part` behavior.
Every style has its own coherent part renderer.

```typst
#beautitled-setup(style: "modern")
#show: beautitled-init

#part[Foundations]
#chapter[Numbers]
#section[Integers]
```

=== Part with Image

An optional image can be placed above or below the title on the part page.
The caption uses Typst's native `figure` rendering:

```typst
#part(
  image: image("cover.png", width: 70%),
  image-caption: [A conceptual overview],
  image-position: "below",  // "above" or "below" (default: "below")
)[Advanced Topics]
```

=== Disabling Full-Page Parts

To use inline parts (no dedicated page), set `part-fullpage: false` globally
or override per call:

```typst
#beautitled-setup(part-fullpage: false)

// Or per call:
#part(fullpage: false)[Appendices]
```

=== Native Headings as Parts

With `enable-parts: true`, native headings become:

```typst
#beautitled-setup(style: "modern", enable-parts: true)
#show: beautitled-init

= Foundations
== Numbers
=== Integers
==== Arithmetic
===== Divisibility
```

// ============================================================================
= Configuration

All configuration is done through the `beautitled-setup` function. You can call it multiple times to change settings at any point in your document.

== Complete Parameter Reference

#table(
  columns: (auto, auto, 1fr),
  inset: 8pt,
  stroke: 0.4pt + gray,
  fill: (col, row) => if row == 0 { luma(230) } else { none },
  [*Parameter*], [*Default*], [*Description*],

  // Style
  [`style`], [`"titled"`], [The visual style to use (see Available Styles)],

  // Colors
  [`primary-color`], [`rgb("#2c3e50")`], [Main color for titles],
  [`secondary-color`], [`rgb("#7f8c8d")`], [Secondary color for labels and decorations],
  [`accent-color`], [`rgb("#2980b9")`], [Accent color for highlights],
  [`background-color`], [`white`], [Background color (rarely used)],

  // Font sizes
  [`part-size`], [`24pt`], [Font size for part titles],
  [`chapter-size`], [`18pt`], [Font size for chapter titles],
  [`section-size`], [`14pt`], [Font size for section titles],
  [`subsection-size`], [`12pt`], [Font size for subsection titles],
  [`subsubsection-size`], [`11pt`], [Font size for subsubsection titles],
  [`sticky-headings`], [`true`], [Keep each chapter, section, subsection and subsubsection title on the same page as the text that follows it; `false` lets a title end a page],

  // Numbering
  [`enable-parts`], [`false`], [`false`: `= Heading` is a chapter; `true`: `= Heading` is a part and `== Heading` is a chapter],
  [`show-part-number`], [`true`], [Show part numbers],
  [`show-chapter-number`], [`true`], [Show chapter numbers],
  [`show-section-number`], [`true`], [Show section numbers],
  [`show-subsection-number`], [`true`], [Show subsection numbers],
  [`show-chapter-in-section`], [`true`], [Show chapter info in section labels (titled style)],
  [`ref-numbering`], [`"heading"`], [References print the number as the style shows it; `"full"`: hierarchical, "Section 3.4"],
  [`part-numbering`], [`auto`], [Typst numbering pattern for parts, or `auto` for the style default],
  [`chapter-numbering`], [`auto`], [Typst numbering pattern for chapters, or `auto` for the style default],
  [`section-numbering`], [`auto`], [Typst numbering pattern for sections, or `auto` for the style default],
  [`subsection-numbering`], [`auto`], [Typst numbering pattern for subsections, or `auto` for the style default],
  [`subsubsection-numbering`], [`auto`], [Typst numbering pattern for subsubsections, or `auto` for the style default],

  // Prefixes
  [`part-prefix`], [`"Partie"`], [Text before part number],
  [`chapter-prefix`], [`"Chapitre"`], [Text before chapter number],
  [`section-prefix`], [`"Section"`], [Text before section number],
  [`subsection-prefix`], [`"Sous-section"`], [Text before subsection number (used by `beautitled-ref`)],
  [`subsubsection-prefix`], [`"Paragraphe"`], [Text before subsubsection number (used by `beautitled-ref`)],
  [`appendix-prefix`], [`auto`], [Word for appendix chapters (see Appendices); `auto` follows the chapter prefix or the text language],
  [`appendix-numbering`], [`"A"`], [Numbering of appendix chapters],

  // Spacing
  [`part-above`], [`2em`], [Space above parts],
  [`part-below`], [`1.2em`], [Space below parts],
  [`chapter-above`], [`1.5em`], [Space above chapters],
  [`chapter-below`], [`0.8em`], [Space below chapters],
  [`section-above`], [`1em`], [Space above sections],
  [`section-below`], [`0.5em`], [Space below sections],
  [`subsection-above`], [`0.8em`], [Space above subsections],
  [`subsection-below`], [`0.4em`], [Space below subsections],
  [`subsubsection-above`], [`auto`], [Space above paragraphs (`auto`: same as `subsection-above`)],
  [`subsubsection-below`], [`auto`], [Space below paragraphs (`auto`: same as `subsection-below`)],
  [`part-number-gap`], [`auto`], [Space between the part number and its title (`auto`: the style's own)],
  [`chapter-number-gap`], [`auto`], [Same for chapters],
  [`section-number-gap`], [`auto`], [Same for sections],
  [`subsection-number-gap`], [`auto`], [Same for subsections],
  [`subsubsection-number-gap`], [`auto`], [Same for paragraphs],
  [`part-fullpage`], [`true`], [Give each part its own vertically-centred page (LaTeX default)],
  [`chapter-reset-per-part`], [`true`], [`false`: chapter numbers continue across parts],
  [`part-pagebreak`], [`true`], [Page break before parts after the first (inline mode only)],
  [`chapter-pagebreak`], [`false`], [Page break before chapters after the first],
  [`toc-part-size`], [`14pt`], [Font size for part entries in the table of contents],
)

== Custom Numbering Patterns

Set `*-numbering` options to Typst numbering patterns. `auto` preserves the
selected style's default number rendering.

```typst
#beautitled-setup(
  part-numbering: "A",
  chapter-numbering: "I",
  section-numbering: "I.1",
  subsection-numbering: "I.1.a",
  subsubsection-numbering: "I.1.a.i",
)
```

The same rendered numbers are used in headings, the table of contents, and
`beautitled-ref`.

// ============================================================================
= Available Styles

== Style Categories

=== Next Generation (Recommended)
- *folio* - Quiet contemporary editorial typography
- *terrace* - Tight number-and-title grid with generous top spacing
- *anchor* - One axis and one rail bind the label-number tag to the title

`terrace` and `anchor` include curated vertical-spacing profiles and start
chapters on a new page by default. Explicit spacing and page-break settings
still override the profile.

These styles also honor `heading-font`, allowing display typography to be
changed independently from the body font:

```typst
#beautitled-setup(style: "anchor", heading-font: "Your Sans Font")
```

=== Legacy Collection (Unchanged)

==== Original
- *titled* - Boxed sections with floating labels showing chapter info (DEFAULT)

==== General Purpose
- *classic* - Traditional academic with underlines
- *modern* - Clean geometric with accent colors
- *elegant* - Refined with decorative ornaments
- *bold* - Strong left border emphasis
- *creative* - Student portfolio style
- *minimal* - Ultra-clean with maximum whitespace
- *vintage* - Classic book ornamental style

==== Educational
- *schoolbook* - Textbook style for lessons
- *notes* - Course notes and study materials
- *clean* - Maximum simplicity

==== Academic
- *technical* - Engineering documentation style
- *academic* - Professional academic with underlined chapters
- *textbook* - Bold numbers with clear hierarchy
- *scholarly* - Centered chapters with thin rules
- *classical* - Small caps, refined and minimal
- *educational* - Left border with large colored numbers
- *structured* - Boxed chapter numbers
- *magazine* - Editorial/magazine style

// ============================================================================
= Examples

== Example 1: Basic Document with Chapter

#image("/gallery/examples/example-1.png", width: 100%)

*Code:*
```typst
#beautitled-setup(style: "titled", show-chapter-in-section: true)
#show: beautitled-init

= Vector Geometry
== Vector Space
Lorem ipsum dolor sit amet...
=== Basic Definitions
Ut enim ad minim veniam...
```

== Example 2: Without Chapter (Sections Only)

#image("/gallery/examples/example-2.png", width: 100%)

*Code:*
```typst
#beautitled-setup(style: "titled", show-chapter-in-section: false)
#show: beautitled-init

== Vectors
Lorem ipsum dolor sit amet...
=== Vector Addition
Ut enim ad minim veniam...
```

== Example 3: Academic Style with Custom Colors

#image("/gallery/examples/example-3.png", width: 100%)

*Code:*
```typst
#beautitled-setup(
  style: "academic",
  primary-color: rgb("#1a5276"),
  secondary-color: rgb("#5dade2"),
  chapter-size: 20pt,
  section-size: 15pt,
)
#show: beautitled-init

= Introduction to Analysis
== Limits and Continuity
...
```

== Example 4: English Document

#image("/gallery/examples/example-4.png", width: 100%)

*Code:*
```typst
#beautitled-setup(
  style: "scholarly",
  chapter-prefix: "Chapter",
  section-prefix: "Section",
)
#show: beautitled-init

= Theoretical Framework
== Literature Review
...
```

== Example 5: Without Numbering

#image("/gallery/examples/example-5.png", width: 100%)

*Code:*
```typst
#beautitled-setup(
  style: "elegant",
  show-chapter-number: false,
  show-section-number: false,
  show-subsection-number: false,
)
#show: beautitled-init

= Poetry
== Flowers of Evil
...
```

== Example 6: Different Styles Comparison

#image("/gallery/examples/example-6.png", width: 100%)

// ============================================================================
= Table of Contents

beautitled provides a styled table of contents that matches your heading style.

== Basic Usage

```typst
#beautitled-toc()
```

== Custom Title

```typst
#beautitled-toc(title: "Contents")
#beautitled-toc(title: "Table of Contents")
#beautitled-toc(title: "Sommaire")
#beautitled-toc(title: none)  // no title
```

Without a title, the TOC uses `toc-title` from `beautitled-setup`: by default
"Table of Contents" in the text language ("Table des matières" with
`#set text(lang: "fr")`).

== Parameters

#table(
  columns: (auto, auto, 1fr),
  inset: 8pt,
  stroke: 0.4pt + gray,
  fill: (col, row) => if row == 0 { luma(230) } else { none },
  [*Parameter*], [*Default*], [*Description*],
  [`title`], [`auto`], [Title displayed above the TOC; `auto` = `toc-title` from the setup, `none` = no title],
  [`depth`], [`3`], [Maximum heading level to include (1=chapters, 2=+sections, 3=+subsections)],
  [`style`], [`none`], [Override style for TOC (none = use heading style)],
  [`title-align`], [`center`], [Title alignment: `center`, `left`, or `right`],
)

== Lists of Figures and Tables

`beautitled-figures` lists the figures of the document in the look of the table
of contents: the same title treatment, one entry per figure with its number,
caption and page. `beautitled-tables` does the same for tables.

```typst
#beautitled-toc()
#beautitled-figures()   // "List of Figures" ("Table des figures" in French)
#beautitled-tables()    // "List of Tables" ("Liste des tableaux")

// Listings, or any custom figure kind, with an explicit title
#beautitled-figures(kind: raw, title: [Listings])

// Several kinds in one list, entries in the chapter look of the "classic" TOC
#beautitled-figures(
  target: figure.where(kind: image).or(figure.where(kind: table)),
  title: [Illustrations], style: "classic", level: "chapter",
)
```

#table(
  columns: (auto, auto, 1fr),
  inset: 8pt,
  stroke: 0.4pt + gray,
  fill: (col, row) => if row == 0 { luma(230) } else { none },
  [*Parameter*], [*Default*], [*Description*],
  [`kind`], [`image`], [Figure kind to list: `image`, `table`, `raw` or a custom kind],
  [`target`], [`auto`], [A selector instead of `kind`, as for `outline` (`auto` = `figure.where(kind: kind)`)],
  [`title`], [`auto`], [`auto` = `lof-title` / `lot-title` from the setup (default: "List of Figures" / "List of Tables" in the text language: en, fr, de, it, es); `none` = no title. Other kinds have no default title],
  [`style`], [`none`], [TOC style to borrow (none = `toc-style`, else the heading style)],
  [`title-align`], [`center`], [Title alignment],
  [`level`], [`"section"`], [Which TOC level the entries look like: `"chapter"`, `"section"` or `"subsection"`],
  [`separator`], [`[ -- ]`], [Between the figure number and its caption],
)

A native `#outline(...)` works too under `beautitled-init`: its title is set as
a TOC title in the current style, and it is no longer turned into a numbered
chapter.

== Simple Style with Sections Only

For a clean, flat TOC showing only sections (no chapters):

```typst
#beautitled-toc(
  title: "Table of Contents",
  style: "simple",
  title-align: left,
  depth: 2,  // Show chapters and sections only
)
```

== Mixing Styles

You can use different styles for your headings and TOC:

```typst
#beautitled-setup(style: "titled")
#show: beautitled-init

// TOC uses "scholarly" style
#beautitled-toc(title: "Contents", style: "scholarly")

= First Chapter
...
```

== TOC Configuration Options

These options can be set via `beautitled-setup`:

#table(
  columns: (auto, auto, 1fr),
  inset: 8pt,
  stroke: 0.4pt + gray,
  fill: (col, row) => if row == 0 { luma(230) } else { none },
  [*Parameter*], [*Default*], [*Description*],
  [`toc-style`], [`none`], [Different style for TOC (overrides heading style)],
  [`toc-title`], [`auto`], [TOC title; `auto` = "Table of Contents" in the text language ("Table des matières" in French), `none` = no title],
  [`toc-indent`], [`1em`], [Indentation per level],
  [`toc-part-size`], [`14pt`], [Font size for parts in TOC],
  [`toc-chapter-size`], [`14pt`], [Font size for chapters in TOC],
  [`toc-section-size`], [`11.5pt`], [Font size for sections in TOC],
  [`toc-subsection-size`], [`10pt`], [Font size for subsections in TOC],
  [`toc-fill`], [`repeat[.]`], [Fill between title and page number (`none`: no leader)],
  [`toc-show-subsections`], [`true`], [Include subsections in TOC],
  [`toc-part-above`], [`auto`], [Space before each part entry (`auto`: the TOC style's own)],
  [`toc-chapter-above`], [`auto`], [Space before each chapter entry],
  [`toc-section-above`], [`auto`], [Space before each section entry],
  [`toc-subsection-above`], [`auto`], [Space before each subsection entry],
)

== Available TOC Styles (11)

The next-generation TOCs are complete page systems: *folio* uses an editorial
measure and a fixed folio column, *terrace* uses a strict leader-free grid, and
*anchor* keeps each chapter and its children attached to a common visual rail.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  [
    #text(size: 9pt, weight: "bold")[folio]
    #v(0.3em)
    #image("/gallery/toc/toc-folio.png", width: 100%)
  ],
  [
    #text(size: 9pt, weight: "bold")[terrace] #text(size: 8pt, fill: gray)[spacing-first]
    #v(0.3em)
    #image("/gallery/toc/toc-terrace.png", width: 100%)
  ],
  [
    #text(size: 9pt, weight: "bold")[anchor] #text(size: 8pt, fill: gray)[clarity-first]
    #v(0.3em)
    #image("/gallery/toc/toc-anchor.png", width: 100%)
  ],
  [
    #text(size: 9pt, weight: "bold")[titled] #text(size: 8pt, fill: gray)[(default)]
    #v(0.3em)
    #image("/gallery/toc/toc-titled.png", width: 100%)
  ],
  [
    #text(size: 9pt, weight: "bold")[classic]
    #v(0.3em)
    #image("/gallery/toc/toc-classic.png", width: 100%)
  ],
  [
    #text(size: 9pt, weight: "bold")[modern]
    #v(0.3em)
    #image("/gallery/toc/toc-modern.png", width: 100%)
  ],
  [
    #text(size: 9pt, weight: "bold")[elegant]
    #v(0.3em)
    #image("/gallery/toc/toc-elegant.png", width: 100%)
  ],
  [
    #text(size: 9pt, weight: "bold")[bold]
    #v(0.3em)
    #image("/gallery/toc/toc-bold.png", width: 100%)
  ],
  [
    #text(size: 9pt, weight: "bold")[minimal]
    #v(0.3em)
    #image("/gallery/toc/toc-minimal.png", width: 100%)
  ],
  [
    #text(size: 9pt, weight: "bold")[scholarly]
    #v(0.3em)
    #image("/gallery/toc/toc-scholarly.png", width: 100%)
  ],
  [
    #text(size: 9pt, weight: "bold")[simple]
    #v(0.3em)
    #image("/gallery/toc/toc-simple.png", width: 100%)
  ],
)

// ============================================================================
= Cross-References

beautitled provides `beautitled-ref` (alias: `btl-ref`) to create clickable,
numbered references to any labelled heading — part, chapter, section, subsection,
or subsubsection.

== Labelling a Heading

Pass a `label:` named argument to any heading function:

```typst
#part(label: <part-found>)[Foundations]
#chapter(label: <ch-intro>)[Introduction]
#section(label: <sec-overview>)[Overview]
```

Or with native headings when using `beautitled-init`. The label goes where it
would on any ordinary Typst heading, and the reference resolves through
beautitled's own counters and numbering configuration — you never read
`counter(heading)` yourself:

```typst
#beautitled-setup(enable-parts: false)
#show: beautitled-init

= Introduction <ch-intro>
== Overview <sec-overview>
```

Both forms are interchangeable: a native `== Overview <sec-overview>` and a
direct `#section(label: <sec-overview>)[Overview]` produce the same reference.

== Referencing

```typst
See #beautitled-ref(<ch-intro>)          // → "Chapitre 1"
See #beautitled-ref(<sec-overview>)       // → "Section 1"
See #btl-ref(<ch-intro>)                  // short alias
See #beautitled-ref(<ch-intro>, show-page: true)  // → "Chapitre 1 (p. 2)"
See #beautitled-ref(<sec-overview>, short: true)  // → "1"
See #beautitled-ref(<sec-overview>, supplement: [Sec.])  // → "Sec. 1"
```

A reference prints the number in the form the heading shows in the current
style: "Section 1" in most styles, "Section 1.1" in `academic`, `educational`
and `technical`, "Chapitre III" in `classic`, `scholarly`, `elegant` and
`vintage`. The reader finds the number they were sent to. For hierarchical
numbers in every style, the LaTeX way, set `ref-numbering: "full"`:

```typst
#beautitled-setup(ref-numbering: "full")
See #beautitled-ref(<sec-overview>)  // → "Section 1.1"
```

`show-page: true` adds the page, which helps from another chapter.

Under `beautitled-init`, Typst's own reference syntax works too and produces
the same text:

```typst
See @sec-overview        // → "Section 1"
See @sec-overview[Sec.]  // → "Sec. 1"
```

Documents that use only direct heading calls, without `beautitled-init`, can
enable `@label` with `#show ref: beautitled-show-ref`.

== Numbering Depth

A reference always prints exactly what its heading prints — same counters, same
numbering pattern. Subsections therefore follow `subsection-numbering`: with the
default `auto` they read `5.2`, and a pattern that includes the chapter gives the
full hierarchical number:

```typst
#beautitled-setup(subsection-numbering: "1.1.1")
// Subsection 2 of section 5 of chapter 1:
#beautitled-ref(<sub>)             // → "Sous-section 1.5.2"
#beautitled-ref(<sub>, short: true) // → "1.5.2"
```

The same holds for `section-numbering` and `subsubsection-numbering`.

== Parameters

#table(
  columns: (auto, auto, auto, 1fr),
  inset: 8pt,
  stroke: 0.4pt + gray,
  fill: (col, row) => if row == 0 { luma(230) } else { none },
  [*Parameter*], [*Type*], [*Default*], [*Description*],
  [`target`], [`label`], [—], [The label attached to the heading],
  [`show-page`], [`bool`], [`false`], [Append a page number in parentheses],
  [`page-prefix`], [`str`], [`"p. "`], [Prefix before page number],
  [`short`], [`bool`], [`false`], [Omit prefix word; show number only (e.g. `1.1` instead of `Section 1.1`)],
  [`supplement`], [`auto`, `none`, `content`], [`auto`], [Replaces the prefix word; `auto` keeps the configured prefix, `none` drops it],
)

== Notes

- The displayed prefix (`"Chapitre"`, `"Section"`, `"Sous-section"`, `"Paragraphe"`, etc.) respects the active language preset, and can be overridden per level with `part-prefix`, `chapter-prefix`, `section-prefix`, `subsection-prefix` and `subsubsection-prefix`.
- When `show-part-number: false` (or the heading was called with `numbered: false`), the heading's title is shown instead of a number.
- The reference is a clickable hyperlink to the heading's location in the document.

// ============================================================================
= Appendices

`#beautitled-appendix()` starts the appendix, as `\appendix` does in LaTeX.
The chapters that follow are numbered A, B, C… and named with the appendix
word ("Annexe A", "Appendix A") in their headings, the table of contents, the
running headers and references. Chapter numbering starts again from A.

```typst
#show: beautitled-init

= Results
== Measurements

#beautitled-appendix()

= Raw data         // Appendix A: Raw data
== Protocol        // A.1 where the style shows the chapter in section numbers
= Source code      // Appendix B: Source code
```

It works the same with direct calls (`#chapter[Raw data]` after the switch),
and with parts enabled, where the appendix chapters are the `==` headings; add
a `#part[Appendices]` before them for a part page.

== Numbers and References

- Sections read A.1, A.2… wherever the chapter appears in section numbers:
  the `academic`, `educational` and `technical` styles,
  `ref-numbering: "full"`, and custom patterns (`section-numbering: "1.1"`
  gives A.1).
- A reference says "Appendix A" from anywhere in the document, and a reference
  from the appendix back to a regular chapter still says "Chapter 2".
- The `titled` style's section label names the appendix ("Appendix A : Raw
  data") instead of "Ch.".

== Parameters

#table(
  columns: (auto, auto, 1fr),
  stroke: 0.5pt + gray,
  inset: 6pt,
  [*Parameter*], [*Default*], [*Description*],
  [`prefix`], [`auto`], [Word before the letter. `auto`: `appendix-prefix` if set, otherwise "Annexe", "Appendix", "Anhang"… following the chapter prefix ("Chapitre" → "Annexe") or the text language. `none`: the letter alone],
  [`numbering`], [`auto`], [Numbering of the appendix chapters: `auto` keeps `appendix-numbering` (`"A"`); `"I"`, `"A."` or a function],
  [`..setup`], [], [Any `beautitled-setup` option, applied from here on: a style or colours of their own, e.g. `style: "minimal"`],
)

The same defaults can be set ahead with `appendix-prefix` and
`appendix-numbering` in `beautitled-setup`; the language presets set the
appendix word.

// ============================================================================
= Page Breaks

Enable automatic page breaks before chapters:

```typst
#beautitled-setup(
  style: "textbook",
  chapter-pagebreak: true,
)
#show: beautitled-init

= First Chapter
// Content...

= Second Chapter  // Automatic page break here
// Content...
```

Note: The first chapter does not trigger a page break.

// ============================================================================
= Built-in Presets

beautitled includes several presets for common configurations. Presets are called *before* `beautitled-init`:

== Complete Example

```typst
#import "@preview/beautitled:0.5.2": *

// 1. Choose a style
#beautitled-setup(style: "scholarly")

// 2. Apply language preset
#preset-english()

// 3. Apply color theme
#theme-ocean()

// 4. Initialize
#show: beautitled-init

= My Chapter
== My Section
```

== Language Presets

```typst
#preset-french()      // "Chapitre", "Section"
#preset-english()     // "Chapter", "Section"
#preset-german()      // "Kapitel", "Abschnitt"
#preset-no-numbers()  // Hide all numbering
```

== Color Themes

```typst
#theme-ocean()   // Blue tones
#theme-forest()  // Green tones
#theme-royal()   // Purple tones
#theme-mono()    // Grayscale
#theme-warm()    // Orange/brown tones
#theme-coral()   // Red tones
```

// ============================================================================
= Running Headers

`beautitled-header` returns the formatted title of the most recent chapter (or
section, depending on `level`) for use in a page header.  It works with both
the `beautitled-init` show-rule approach (native `= Heading` syntax) and direct
function calls (`#chapter[...]`, `#section[...]`, etc.).

== Basic Usage

```typst
#set page(header: context [
  #beautitled-header(level: 1)  // show current chapter title
  #h(1fr)
  #counter(page).display()
])
```

== Parameters

#table(
  columns: (auto, auto, auto, 1fr),
  inset: 8pt,
  stroke: 0.4pt + gray,
  fill: (col, row) => if row == 0 { luma(230) } else { none },
  [*Parameter*], [*Type*], [*Default*], [*Description*],
  [`level`], [`int`], [`1`], [Logical heading level: `1` = chapter, `2` = section, etc. Automatically adjusts when `enable-parts: true`.],
)

== Notes

- Returns `[]` (empty content) if no matching heading has appeared on or before the current page — safe to use from page 1.
- When `enable-parts: true`, the internal heading levels are shifted by one, so `level: 1` still means "chapter" from the caller's perspective.
- The returned title matches the outline title (includes numbering prefix).

== Bare Header on Opening Pages

Books usually leave the header out on the first page of a chapter.
`beautitled-opening-page()` is true on a page where a chapter or a part starts.
It needs a `context`, and works for headers and footers alike:

```typst
#set page(
  header: context if not beautitled-opening-page() [
    #beautitled-header() #h(1fr) #counter(page).display()
  ],
)
```

A chapter that starts in the middle of a page counts too: this is meant for
documents with `chapter-pagebreak: true`.

// ============================================================================
= Unnumbered Headings

Any heading function accepts `numbered: false` to suppress both the display
number and its increment from the display counter.  The heading still appears
in the document, the outline, and bookmarks — it simply has no number.

== Behavior in 0.2.7

Before 0.2.7, calling `#chapter(numbered: false)[Preface]` would skip the
display number but still advance the internal display counter, so the next
numbered chapter would jump from e.g. Chapter 1 to Chapter 3.  Since 0.2.7,
the display counter is *not* incremented for unnumbered headings.

The *occurrence counter* (used for page-break logic) is always incremented,
so automatic page breaks still fire correctly even for unnumbered headings.

== Example

```typst
#chapter(numbered: false)[Preface]   // no number, counter stays at 0
#chapter[Introduction]               // displays as "Chapter 1"
#chapter[Methods]                    // displays as "Chapter 2"
```

== With `beautitled-init`

Native headings can be made unnumbered with `heading(numbering: none)`:

```typst
#show: beautitled-init

#heading(level: 1, numbering: none)[Preface]   // unnumbered chapter
= Introduction                                  // Chapter 1
```

Note: when using the show-rule approach the `numbered` parameter is controlled
by the native heading's `numbering` field rather than a `numbered:` argument.
Give `numbering: none` to the heading itself: `#set heading(numbering: none)` has
no effect, since it is also Typst's default.

== Bibliography

With `enable-parts: true` and `beautitled-init`, the title of
`#bibliography(...)` is an unnumbered chapter, in the document and in the table
of contents. Without parts it is a chapter like the others, numbered. To leave
the number out there, write the title yourself:

```typst
#chapter("Bibliography", numbered: false)
#bibliography("refs.bib", title: none)
```

// ============================================================================
= French Colon Spacing

beautitled includes a `colon-space()` helper that inserts a non-breaking space
before a colon when the document language is French (`text.lang == "fr"`), and
nothing otherwise.  This is used automatically in heading labels and outline
titles; you do not normally need to call it directly.

The helper is exported from the package for cases where you want consistent
colon spacing in your own content:

```typst
#import "@preview/beautitled:0.5.2": colon-space

Question#colon-space(): Why?
```

When `lang: "fr"` is set via `#set text(lang: "fr")`, this renders as
"Question : Why?" (with a non-breaking space before the colon).
In all other languages it renders as "Question: Why?" (no extra space).

// ============================================================================
= Tips and Best Practices

== Choosing a Style

- *For lower, more deliberate chapter openings:* `terrace`, `anchor`
- *For the clearest label-number-title grouping:* `anchor`
- *For contemporary books and essays:* `folio`
- *For math/science textbooks:* `titled`, `schoolbook`, `textbook`, `academic`
- *For course notes:* `notes`, `clean`, `minimal`
- *For formal academic papers:* `scholarly`, `classical`, `academic`
- *For creative projects:* `creative`, `modern`, `magazine`
- *For classic book feel:* `vintage`, `elegant`

== Print Considerations

All styles are designed to be print-friendly:
- No heavy background fills
- Thin strokes and borders
- High contrast text
- Minimal ink usage

== Combining with Other Packages

beautitled works well with other Typst packages. Just make sure to call `beautitled-setup` after importing the package.

beautitled keeps the native `counter(heading)` synchronized with its internal counters, so packages that read the heading counter (theorem numbering, exercise-bank's `number-prefix: "heading"`, running headers) work without configuration, in both native `= Heading` mode and direct function-call mode. Without parts, the first component of `counter(heading)` is the chapter number; with `enable-parts: true` it is the part number (the chapter comes second) --- packages reading only the first component should use the exported `chapter-counter` in that case.

// ============================================================================
= Changelog

== Version 0.5.2
- New `beautitled-opening-page()`: whether a chapter or a part starts on the current page, to keep the header or footer bare there
- Fixed: with `enable-parts: true`, the title of `#bibliography(...)` became a numbered part; it is now an unnumbered chapter
- Fixed: `heading(numbering: none)` under `beautitled-init` was numbered; it now has no number and does not count
- Fixed: "010", "011" from chapter 10 on in six styles, now 10, 11

== Version 0.5.1
- Sticky headings (contributed by Vadim Zyamalov): a title no longer ends a page away from its text; it moves to the next page with it, in every style, with markup and direct calls. Titles keep their spacing. `sticky-headings: false` turns it off
- Fixed: with direct calls, the table of contents, bookmarks and running headers could give the page before the title's

== Version 0.5.0
- New `beautitled-appendix()`: the chapters that follow are numbered A, B, C under the appendix word ("Annexe A", "Appendix A") in headings, the table of contents, running headers and references; sections read A.1 where the style shows the chapter in section numbers
- New `appendix-prefix` and `appendix-numbering` options; the language presets set the appendix word

== Version 0.4.0
- `chapter-reset-per-part: false` keeps chapters counting across parts
- Spacing options: `subsubsection-above`/`-below`, `<level>-number-gap`, `toc-<level>-above`
- `ref-numbering: "full"`; references print the number the heading shows, in its style
- `toc-title: none` and `toc-fill: none` are honoured; the default TOC title follows the text language

== Version 0.3.2
- Native `@label` references to beautitled headings under `beautitled-init`; `@label[Sec.]` replaces the prefix word
- New `beautitled-show-ref` show rule for direct heading calls without `beautitled-init`
- New `supplement` parameter on `beautitled-ref`; new `subsection-prefix` and `subsubsection-prefix` options
- Fixed `beautitled-ref` on native headings (numbers were one short) and with custom numbering patterns

== Version 0.3.0
- Added three next-generation styles: `folio`, `terrace`, and `anchor`
- Added spacing-aware chapter-opening profiles for `terrace` and `anchor`
- Added matching part and table-of-contents rendering for each new style
- Added separate `beautitled-next-styles` and `beautitled-legacy-styles` registries
- New styles honor the existing `heading-font` configuration
- Native `counter(heading)` is now kept in sync with the internal counters (previously it stayed at zero), for interoperability with heading-counter consumers
- Kept all 19 legacy renderers and the `titled` default unchanged

== Version 0.2.7
- New `beautitled-header(level:)` function for running page headers
- `numbered: false` no longer advances the display counter (unnumbered headings are truly unnumbered)
- `colon-space()` helper exported for French typographic colon spacing
- French colon spacing applied to part outline titles

== Version 0.2.0
- Initial release
- 19 styles
- Full configuration support
- Native Typst heading support
- Language presets
- Color themes
- Styled Table of Contents
- Page break support

#pagebreak()

// ============================================================================
// Style Showcase - not in TOC
#align(center)[
  #text(size: 24pt, weight: "bold")[Style Showcase]
  #v(0.3em)
  #text(size: 11pt, fill: gray)[3 next-generation + 19 legacy styles]
]
#v(1em)

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 1em,
  [#text(size: 9pt, weight: "bold")[folio] #v(0.3em) #image("/gallery/styles/folio.png", width: 100%)],
  [#text(size: 9pt, weight: "bold")[terrace] #text(size: 8pt, fill: gray)[spacing-first] #v(0.3em) #image("/gallery/styles/terrace.png", width: 100%)],
  [#text(size: 9pt, weight: "bold")[anchor] #text(size: 8pt, fill: gray)[clarity-first] #v(0.3em) #image("/gallery/styles/anchor.png", width: 100%)],
  [#text(size: 9pt, weight: "bold")[titled] #v(0.3em) #image("/gallery/styles/titled.png", width: 100%)],
  [#text(size: 9pt, weight: "bold")[classic] #v(0.3em) #image("/gallery/styles/classic.png", width: 100%)],
  [#text(size: 9pt, weight: "bold")[modern] #v(0.3em) #image("/gallery/styles/modern.png", width: 100%)],
  [#text(size: 9pt, weight: "bold")[elegant] #v(0.3em) #image("/gallery/styles/elegant.png", width: 100%)],
  [#text(size: 9pt, weight: "bold")[bold] #v(0.3em) #image("/gallery/styles/bold.png", width: 100%)],
  [#text(size: 9pt, weight: "bold")[creative] #v(0.3em) #image("/gallery/styles/creative.png", width: 100%)],
  [#text(size: 9pt, weight: "bold")[minimal] #v(0.3em) #image("/gallery/styles/minimal.png", width: 100%)],
  [#text(size: 9pt, weight: "bold")[vintage] #v(0.3em) #image("/gallery/styles/vintage.png", width: 100%)],
  [#text(size: 9pt, weight: "bold")[schoolbook] #v(0.3em) #image("/gallery/styles/schoolbook.png", width: 100%)],
  [#text(size: 9pt, weight: "bold")[notes] #v(0.3em) #image("/gallery/styles/notes.png", width: 100%)],
  [#text(size: 9pt, weight: "bold")[clean] #v(0.3em) #image("/gallery/styles/clean.png", width: 100%)],
  [#text(size: 9pt, weight: "bold")[technical] #v(0.3em) #image("/gallery/styles/technical.png", width: 100%)],
  [#text(size: 9pt, weight: "bold")[academic] #v(0.3em) #image("/gallery/styles/academic.png", width: 100%)],
  [#text(size: 9pt, weight: "bold")[textbook] #v(0.3em) #image("/gallery/styles/textbook.png", width: 100%)],
  [#text(size: 9pt, weight: "bold")[scholarly] #v(0.3em) #image("/gallery/styles/scholarly.png", width: 100%)],
  [#text(size: 9pt, weight: "bold")[classical] #v(0.3em) #image("/gallery/styles/classical.png", width: 100%)],
  [#text(size: 9pt, weight: "bold")[educational] #v(0.3em) #image("/gallery/styles/educational.png", width: 100%)],
  [#text(size: 9pt, weight: "bold")[structured] #v(0.3em) #image("/gallery/styles/structured.png", width: 100%)],
  [#text(size: 9pt, weight: "bold")[magazine] #v(0.3em) #image("/gallery/styles/magazine.png", width: 100%)],
)
