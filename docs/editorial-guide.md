<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# Editorial guide (skeleton)

*The guide of `bps-base 0.4.0`; the sections marked for completion are written by a working editor. Everything else follows from the profile and regenerates with it.*

## 1. How a manuscript is styled

Every paragraph has a style from the template, and every run of text that is not plain has a character style. Nothing is formatted by hand: no bold or italic that is not a style, no spaces or tabs for indents, no typed numbers for lists or headings.

A section (a chapter, a box) opens with the style of its heading, `Chapter Title` or `Box Title`, or with its code in a paragraph of the `Section` style, `<chapter 1>` to `</chapter>`; the heads inside it, `Head A` to `Head D`, open its subsections, and nest by their outline levels: a head of a lower rank opens a subsection, and a head of a higher rank closes the subsections back to its own. A feature with no heading, a figure or a block of a copyright page, opens with its first paragraph in the styles spelled under its name and closes at the first paragraph not in them, or is marked with its code. A list is its level styles, one per depth, `List Number 1` inside `List Number 2`.

*To be completed by a working editor: the house's own conventions and examples.*


## 2. Which style for what

### Cover

| Use | For |
|---|---|
| the code `<cover>`, or a break | The cover document, first in the spine and not linear; one image. |

### Endorsements page

| Use | For |
|---|---|
| `Endorsements Title`, or the code `<endorsements>` | The praise page. |
| `Endorsements Text` | One endorsement. |
| `Endorsements Credits` | Who gave an endorsement. |

### Half-title page

| Use | For |
|---|---|
| the code `<half-title>`, or a break | The half-title page. |
| `Half Title Text` | A paragraph of half title text. |

### Series page

| Use | For |
|---|---|
| `Series Page Title`, or the code `<series-page>` | The list of the series the book belongs to; precedes the title page. |

### Title page

| Use | For |
|---|---|
| `Title Page Title`, or the code `<title-page>` | The title page: title, subtitle, edition, authors, publisher. |
| `Title Page Edition` | The edition line of the title page. |
| `Title Page Publisher` | The publisher line of the title page. |

### Copyright page

| Use | For |
|---|---|
| `Copyright Title`, or the code `<copyright>` | The copyright page; front or back by the house's choice. |
| `Copyright Text` | A paragraph of the copyright page. |
| `Copyright Head` | A run-in head on the copyright page. |
| `Copyright Break` | A copyright paragraph after a space break, full out. |
| the code `<notice>`, or a break | The publisher's notice, within the copyright page. |
| `Copyright Notice` | A paragraph of the copyright page's notice. |
| the code `<cip>`, or a break | The cataloguing-in-publication data, within the copyright page. |
| `Copyright CIP` | A paragraph of the copyright page's cataloguing-in-publication data. |
| the code `<colophon>`, or a break | The colophon, within the copyright page. |
| `Copyright Colophon` | A paragraph of the copyright page's colophon. |
| the code `<dedication>`, or a break | The dedication; follows the title page. |
| `Dedication Text` | A paragraph of dedication text. |
| the code `<epigraph>`, or a break | A book epigraph. |
| `Epigraph Text` | A paragraph of epigraph text. |
| `Epigraph Credits` | The source of an epigraph. |

### Contents and lists

| Use | For |
|---|---|
| `TOC Title`, or the code `<toc>` | The contents. |
| `TOC Level 1`, `TOC Level 2` (the list style `TOC List`) | The ordered list of contents items. |
| `TOC Front` | A front-matter item in the contents. |
| `TOC Part` | A part in the contents. |
| `TOC Authors` | A chapter's authors, inside a contents item. |
| `TOC Back` | A back-matter item in the contents. |
| `LOI Title`, or the code `<loi>` | The list of illustrations, required when numbered figures exist. |
| `LOT Title`, or the code `<lot>` | The list of tables, required when numbered tables exist. |
| `LOA Title`, or the code `<loa>` | The list of audio. |
| `LOV Title`, or the code `<lov>` | The list of video. |

### Prefatory matter

| Use | For |
|---|---|
| `Foreword Title`, or the code `<foreword>` | A foreword. |
| `Preface Title`, or the code `<preface>` | A preface. |
| `Acknowledgements Title`, or the code `<acknowledgements>` | The acknowledgements. |
| `Introduction Title`, or the code `<introduction>` | An introduction. |
| `Abbreviations Title`, or the code `<abbreviations>` | A list of abbreviations as a term list. |
| `Chronology Title`, or the code `<chronology>` | A chronology. |
| `Front Matter Title`, or the code `<front-matter>` | Any other front matter. |

### Body matter

| Use | For |
|---|---|
| `Prologue Title`, or the code `<prologue>` | A prologue. |
| `Part Title`, or the code `<part>` | A part. In the base, parts and chapters stand side by side at the top level and the nav nests chapters under parts (flat hierarchy). |
| `Part Number` | The number line of a part opener. |
| `Part TOC Title`, or the code `<part-toc>` | A part's own contents list, inside its header. |
| `Part TOC Level 1` (the list style `Part TOC List`) | The list of a part's contents. |
| `Chapter Title`, or the code `<chapter>` | A chapter; a numbered chapter's title carries the number group. |
| `Chapter Number` | The number line of a chapter opener. |

### Chapter ends

| Use | For |
|---|---|
| `Summary Title`, or the code `<summary>` | A chapter summary. |
| `Review Title`, or the code `<review>` | A chapter review. |
| `Questions Title`, or the code `<questions>` | Questions for review at the end of a chapter. |
| `Further Reading Title`, or the code `<further-reading>` | Further reading for a chapter. |
| `Chapter Endnotes Title`, or the code `<chapter-endnotes>` | A chapter's own notes, at its end. |
| `Chapter References Title`, or the code `<chapter-references>` | A chapter's references. |

### Closing matter

| Use | For |
|---|---|
| `Conclusion Title`, or the code `<conclusion>` | A conclusion. |
| `Epilogue Title`, or the code `<epilogue>` | An epilogue. |
| `Afterword Title`, or the code `<afterword>` | An afterword. |

### Back matter

| Use | For |
|---|---|
| `Appendix Title`, or the code `<appendix>` | An appendix. |
| `Appendix Number` | The number line of an appendix. |
| `Answers Title`, or the code `<answers>` | Answers to the questions, linked to them both ways. |
| `Answers Text` | An answer. |
| `Endnotes Title`, or the code `<endnotes>` | The collected notes. |
| `Endnotes Note 1` (the list style `Endnotes List`) | The ordered list of endnotes. |
| the code `<endnote>`, or the styles spelled `Endnote …` | One endnote, generated from a Word endnote; its first link is a backlink. No role: DPUB-ARIA 1.1 deprecates doc-endnote, and the list's section carries doc-endnotes. |
| `Endnote Text` | The text of an endnote. |
| `Glossary Title`, or the code `<glossary>` | The glossary. |
| `Glossary Term` | A glossary term. |
| `Glossary Definition` | A glossary term's definition. |
| `Bibliography Title`, or the code `<bibliography>` | Works cited. |
| `Bibliography Entry` | One work cited. |
| `Contributors Title`, or the code `<contributors>` | Notes on the contributors. |
| `Index Title`, or the code `<index>` | The index. |
| `Index Letter`, or the code `<index-group>` | One letter of the index, labelled. |
| `Index Entry 1`, `Index Entry 2`, `Index Entry 3`, `Index Entry 4` (the list style `Index List`) | A list of index entries at one level. |
| `About the Author Title`, or the code `<about-the-author>` | About the author. |
| `Back Matter Title`, or the code `<back-matter>` | Any other back matter. |

### Sections and headings

| Use | For |
|---|---|
| `Head A`, `Head B`, `Head C` or `Head D`, or the code `<section>` | An interior section below a chapter, at any depth; its heading is one of the heads, by the editor's choice. |

### Title parts

| Use | For |
|---|---|
| `Subtitle` | A section subtitle, inside the section's header. |
| `Authors` | One author line of a section or the title page. |

### Boxed matter

| Use | For |
|---|---|
| `Box Title`, or the code `<box>` | Boxed matter set apart from the running text; labelled uniquely by the generator; heading levels inside continue by default. |
| `Box Text First` | The first paragraph in a box, or after a heading in one. |
| `Box Text` | A paragraph in a box. |
| `Box List 1` (the list style `Box List`) | A bulleted list in a box. |
| `Tip Title`, or the code `<tip>` | A tip. |
| `Tip Text` | A paragraph in a tip. |
| `Notice Title`, or the code `<notice-box>` | An advisory notice set apart from the text. Its role is note: ARIA in HTML allows no doc-notice on an aside. |
| `Notice Text` | A paragraph in a notice. |
| `Warning Title`, or the code `<warning>` | A warning. |
| `Warning Text` | A paragraph in a warning. |
| `Learning Objectives Title`, or the code `<learning-objectives>` | What a reader will be able to do after the chapter. |
| `Learning Outcomes Title`, or the code `<learning-outcomes>` | The outcomes a chapter assesses. |
| `Practice Title`, or the code `<practice>` | A practice exercise. |
| `Case Study Title`, or the code `<case-study>` | A case study (the Structural Semantics Vocabulary's term). |
| the code `<pullquote>`, or a break | A pull quote, repeating text from the page. |
| `Pull Quote Text` | A paragraph of pullquote text. |

### Footnotes

| Use | For |
|---|---|
| the code `<footnote>`, or a break | A note placed at the foot of the page in print and at the end of the section in EPUB. |
| `Footnote Text` | A paragraph of footnote text. |

### Paragraphs

| Use | For |
|---|---|
| `Text First` | The first paragraph after a heading or a block, set full out. |
| `Text` | An indented body paragraph. |
| `Text Break` | A full-out paragraph after a space break. |
| `Block` | An indented block. |
| `Signature` | A signature at the end of a section, lines by br. |
| `Source` | A source line. |
| the code `<columns>` | A multi-column block, such as addresses on a copyright page. |

### Quotations, verse and dialogue

| Use | For |
|---|---|
| the code `<quote>` | A block quotation of one or more paragraphs, opened and closed in the manuscript. |
| `Block Quote` | A paragraph of a block quotation. |
| `Poetry Title` | The title of a poem. |
| `Poetry 1` | A line of verse. |
| `Poetry 1 Break` | The first line of a stanza. |
| `Poetry 2` | An indented line of verse. |
| `Poetry 2 Break` | The first indented line of a stanza. |
| `Poetry Credits` | The source of a poem. |
| `Dialogue Title` | The title of a dialogue. |
| `Dialogue 1` | A speech. |
| `Dialogue 2` | An indented speech. |
| `Dialogue Break` | A speech after a break. |

### Lists

| Use | For |
|---|---|
| `List Number 1`, `List Number 2`, `List Number 3` (the list style `List Number`) | A numbered list. |
| `List Alpha Upper 1`, `List Alpha Upper 2`, `List Alpha Upper 3` (the list style `List Alpha Upper`) | A list lettered A, B, C. |
| `List Alpha Lower 1`, `List Alpha Lower 2`, `List Alpha Lower 3` (the list style `List Alpha Lower`) | A list lettered a, b, c. |
| `List Roman Upper 1`, `List Roman Upper 2`, `List Roman Upper 3` (the list style `List Roman Upper`) | A list numbered I, II, III. |
| `List Roman Lower 1`, `List Roman Lower 2`, `List Roman Lower 3` (the list style `List Roman Lower`) | A list numbered i, ii, iii. |
| `List Legal 1`, `List Legal 2`, `List Legal 3` (the list style `List Legal`) | A list numbered 1, 1.1, 1.1.1. |
| `List Unnumbered 1`, `List Unnumbered 2`, `List Unnumbered 3` (the list style `List Unnumbered`) | An ordered list whose numbers are not shown. |
| `List 1`, `List 2`, `List 3` (the list style `List`) | An unordered list with no marker. |
| `List Bullet 1`, `List Bullet 2`, `List Bullet 3` (the list style `List Bullet`) | A bulleted list. |
| `List Dash 1`, `List Dash 2`, `List Dash 3` (the list style `List Dash`) | A list marked with dashes. |
| `List Tick 1`, `List Tick 2`, `List Tick 3` (the list style `List Tick`) | A list marked with ticks. |
| `List Definition` | A stacked term list. |
| `List Term` | A two-column term list. |

### Figures and images

| Use | For |
|---|---|
| the code `<figure>`, or the styles spelled `Figure …` | A figure: one image and its caption; never a table. |
| `Figure Caption` | The caption of a figure, with its label and number. |
| `Figure Media` | The paragraph that holds the figure's image. |
| `Figure Alt` | The alternative text, as typed in the manuscript; the converter moves it to the image's alt. |
| `Figure Credits` | The credit line of a figure. |
| `Figure Note` | A note under a figure. |
| the code `<long-description>`, or the styles spelled `Long Description …` | A figure's long description, immediately after the figure, which points at it with aria-details. |
| `Long Description Text` | A paragraph of a long description. |

### Tables

| Use | For |
|---|---|
| the code `<table-figure>`, or the styles spelled `Table …` | A table with its caption. |
| `Table Caption` | The caption of a table, with its label and number. |
| `Table` | A data table, in its wrapper; thead and tbody as row groups; header cells scoped. |
| `Table Head` | A paragraph in a header cell. |
| `Table Subhead` | A subheading paragraph in a cell. |
| `Table Text` | A paragraph in a data cell. |
| `Table Credits` | The credit line of a table. |
| `Table Note` | A note under a table. |

### Equations

| Use | For |
|---|---|
| `Block Equation` | A display equation: a MathML math element, display block. |
| `Equation Inline` | An inline equation: a MathML math element, display inline. |

### Inline styles

| Use | For |
|---|---|
| `Emphasis` | Emphasis (italic). |
| `Strong` | Strong (bold). |
| `Superscript` | Superscript. |
| `Subscript` | Subscript. |
| `Small Caps` | Small capitals. |
| `Citation` | The title of a cited work. |
| `Lang` | A run in another language than its surroundings. |
| `RTL` | A right-to-left run, followed by a left-to-right mark where needed. |

### Links and references

| Use | For |
|---|---|
| `URL` | An external URL's text, inside its link, so a long URL can break. |
| `URL No Link` | A URL left unlinked. |
| `Note Reference` | The in-text note reference, holding the link to the note. |

## 3. Word's own features

Use Word's footnotes and endnotes, bookmarks for anything a cross-reference points at, its cross-reference fields, hyperlinks, index entry fields, equations, comments and tracked changes, as you already do. Each is carried into the book; comments and tracked changes are counted and reported when the manuscript is converted, never refused.

*To be completed by a working editor: when to use a footnote and when an endnote; how queries to the author are written.*

## 4. What not to type

- Chapter, figure and table numbers, and the words "Part", "Chapter", "Figure", "Table" before them: they are generated.
- Page numbers, and "see page": a cross-reference field does it.
- List numbers and bullets: a list style does it.
- Blank paragraphs for space: a style's spacing, or `Text Break` after a space break.

*To be completed by a working editor.*
