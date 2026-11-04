<!-- Generated from bps-base 0.4.0 by `pubstandard docs editorial`; the profile is the source, and the next release regenerates this file. -->

# Editorial guide (skeleton)

*Generated from `bps-base 0.4.0`; the sections marked for completion are written by a working editor in M3. Everything else regenerates with the profile.*

## 1. How a manuscript is styled

Every paragraph has a style from the template, and every run of text that is not plain has a character style. Nothing is formatted by hand: no bold or italic that is not a style, no spaces or tabs for indents, no typed numbers for lists or headings.

*To be completed by a working editor: the house's own conventions and examples.*


## 2. Which style for what

### The frame

| Use | For |
|---|---|
| `Subtitle` | A section subtitle, inside the section's header. |
| `Authors` | One author line of a section or the title page. |

### Front matter

| Use | For |
|---|---|
| `Half Title`, or the code `<half-title>` | The half-title page. |
| `Series Page Title`, or the code `<series-page>` | The list of the series the book belongs to; precedes the title page. |
| `Title Page Title`, or the code `<title-page>` | The title page: title, subtitle, edition, authors, publisher. |
| `Title Page Edition` | The edition line of the title page. |
| `Title Page Publisher` | The publisher line of the title page. |
| `Copyright Title`, or the code `<copyright>` | The copyright page; front or back by the house's choice. |
| `Copyright Text` | A paragraph of the copyright page. |
| `Copyright Head` | A run-in head on the copyright page. |
| `Copyright Break` | A copyright paragraph after a space break, full out. |
| `Copyright Notice`, or the code `<notice>` | The publisher's notice, within the copyright page. |
| `Copyright CIP`, or the code `<cip>` | The cataloguing-in-publication data, within the copyright page. |
| `Copyright Colophon`, or the code `<colophon>` | The colophon, within the copyright page. |
| `Dedication Text`, or the code `<dedication>` | The dedication; follows the title page. |
| `Epigraph Text`, or the code `<epigraph>` | A book epigraph. |
| `Epigraph Credits` | The source of an epigraph. |
| `Endorsements Title`, or the code `<endorsements>` | The praise page. |
| `Endorsements Text` | One endorsement. |
| `Endorsements Credits` | Who gave an endorsement. |
| `Foreword Title`, or the code `<foreword>` | A foreword. |
| `Preface Title`, or the code `<preface>` | A preface. |
| `Acknowledgements Title`, or the code `<acknowledgements>` | The acknowledgements. |
| `Introduction Title`, or the code `<introduction>` | An introduction. |
| `Prologue Title`, or the code `<prologue>` | A prologue. |
| `Contributors Title`, or the code `<contributors>` | Notes on the contributors. |
| `About the Author Title`, or the code `<about-the-author>` | About the author. |
| `Abbreviations Title`, or the code `<abbreviations>` | A list of abbreviations as a term list. |
| `Chronology Title`, or the code `<chronology>` | A chronology. |
| `Front Matter Title`, or the code `<front-matter>` | Any other front matter. |
| `TOC Title`, or the code `<toc>` | The contents. |
| `TOC List` | The ordered list of contents items. |
| `TOC Level 1` | A first-level contents item. |
| `TOC Level 2` | A second-level contents item. |
| `TOC Part` | A part in the contents. |
| `TOC Front` | A front-matter item in the contents. |
| `TOC Back` | A back-matter item in the contents. |
| `TOC Authors` | A chapter's authors, inside a contents item. |
| `LOI Title`, or the code `<loi>` | The list of illustrations, required when numbered figures exist. |
| `LOT Title`, or the code `<lot>` | The list of tables, required when numbered tables exist. |
| `LOA Title`, or the code `<loa>` | The list of audio. |
| `LOV Title`, or the code `<lov>` | The list of video. |

### Body sections

| Use | For |
|---|---|
| `Part Title`, or the code `<part>` | A part. In the base, parts and chapters stand side by side at the top level and the nav nests chapters under parts (flat hierarchy). |
| `Part Number` | The number line of a part opener. |
| `Part TOC Title`, or the code `<part-toc>` | A part's own contents list, inside its header. |
| `Chapter Title`, or the code `<chapter>` | A chapter; a numbered chapter's title carries the number group. |
| `Chapter Number` | The number line of a chapter opener. |
| `Conclusion Title`, or the code `<conclusion>` | A conclusion. |
| `Epilogue Title`, or the code `<epilogue>` | An epilogue. |
| `Afterword Title`, or the code `<afterword>` | An afterword. |
| `Head A`, or the code `<section-a>` | An interior section at the first level below a chapter; its heading element is its depth. |
| `Head B`, or the code `<section-b>` | An interior section at the second level. |
| `Head C`, or the code `<section-c>` | An interior section at the third level; its heading is not wholly italic. |
| `Head D`, or the code `<section-d>` | An interior section at the fourth level. |
| `Chapter Endnotes Title`, or the code `<chapter-endnotes>` | A chapter's own notes, at its end. |
| `Chapter References Title`, or the code `<chapter-references>` | A chapter's references. |
| `Questions Title`, or the code `<questions>` | Questions for review at the end of a chapter. |
| `Review Title`, or the code `<review>` | A chapter review. |
| `Summary Title`, or the code `<summary>` | A chapter summary. |
| `Further Reading Title`, or the code `<further-reading>` | Further reading for a chapter. |

### Back matter

| Use | For |
|---|---|
| `Appendix Title`, or the code `<appendix>` | An appendix. |
| `Appendix Number` | The number line of an appendix. |
| `Endnotes Title`, or the code `<endnotes>` | The collected notes. |
| `Endnotes List` | The ordered list of endnotes. |
| `Endnote Text` | The text of an endnote. |
| `Glossary Title`, or the code `<glossary>` | The glossary. |
| `Glossary Term` | A glossary term. |
| `Glossary Definition` | A glossary term's definition. |
| `Bibliography Title`, or the code `<bibliography>` | Works cited. |
| `Bibliography Entry` | One work cited. |
| `Answers Title`, or the code `<answers>` | Answers to the questions, linked to them both ways. |
| `Answers Text` | An answer. |
| `Index Title`, or the code `<index>` | The index. |
| `Index Letter`, or the code `<index-group>` | One letter of the index, labelled. |
| `Index List` | A list of index entries at one level. |
| `Index Entry 1` | A main index entry. |
| `Index Entry 2` | A subentry. |
| `Index Entry 3` | A sub-subentry. |
| `Index Entry 4` | A fourth-level entry. |
| `Back Matter Title`, or the code `<back-matter>` | Any other back matter. |

### Boxed matter

| Use | For |
|---|---|
| `Box Title`, or the code `<box>` | Boxed matter set apart from the running text; labelled uniquely by the generator; heading levels inside continue by default. |
| `Box Text` | A paragraph in a box. |
| `Box Text First` | The first paragraph in a box, or after a heading in one. |
| `Box List` | A bulleted list in a box. |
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
| `Footnote Text`, or the code `<footnote>` | A note placed at the foot of the page in print and at the end of the section in EPUB. |
| `Pull Quote`, or the code `<pullquote>` | A pull quote, repeating text from the page. |

### Block content

| Use | For |
|---|---|
| `Text` | An indented body paragraph. |
| `Text First` | The first paragraph after a heading or a block, set full out. |
| `Text Break` | A full-out paragraph after a space break. |
| `Block` | An indented block. |
| `Quote`, or the code `<quote>` | A block quotation of one or more paragraphs, opened and closed in the manuscript. |
| `Block Quote` | A paragraph of a block quotation. |
| `Block Equation` | A display equation: a MathML math element, display block. |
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
| `Signature` | A signature at the end of a section, lines by br. |
| `Source` | A source line. |
| `Columns`, or the code `<columns>` | A multi-column block, such as addresses on a copyright page. |
| `Column`, or the code `<column>` | One column of a multi-column block. |
| `List Number` | A numbered list. |
| `List Number Sub` | A numbered list nested once. |
| `List Number Sub Sub` | A numbered list nested twice. |
| `List Alpha Upper` | A list lettered A, B, C. |
| `List Alpha Upper Sub` | An upper-alpha list nested once. |
| `List Alpha Upper Sub Sub` | An upper-alpha list nested twice. |
| `List Alpha Lower` | A list lettered a, b, c. |
| `List Alpha Lower Sub` | A lower-alpha list nested once. |
| `List Alpha Lower Sub Sub` | A lower-alpha list nested twice. |
| `List Roman Upper` | A list numbered I, II, III. |
| `List Roman Upper Sub` | An upper-roman list nested once. |
| `List Roman Upper Sub Sub` | An upper-roman list nested twice. |
| `List Roman Lower` | A list numbered i, ii, iii. |
| `List Roman Lower Sub` | A lower-roman list nested once. |
| `List Roman Lower Sub Sub` | A lower-roman list nested twice. |
| `List Legal` | A list numbered 1, 1.1, 1.1.1. |
| `List Legal Sub` | A legal list nested once. |
| `List Legal Sub Sub` | A legal list nested twice. |
| `List Unnumbered` | An ordered list whose numbers are not shown. |
| `List Unnumbered Sub` | An unnumbered list nested once. |
| `List Unnumbered Sub Sub` | An unnumbered list nested twice. |
| `List` | An unordered list with no marker. |
| `List Sub` | An unmarked list nested once. |
| `List Sub Sub` | An unmarked list nested twice. |
| `List Bullet` | A bulleted list. |
| `List Bullet Sub` | A bulleted list nested once. |
| `List Bullet Sub Sub` | A bulleted list nested twice. |
| `List Dash` | A list marked with dashes. |
| `List Dash Sub` | A dashed list nested once. |
| `List Dash Sub Sub` | A dashed list nested twice. |
| `List Tick` | A list marked with ticks. |
| `List Tick Sub` | A ticked list nested once. |
| `List Tick Sub Sub` | A ticked list nested twice. |
| `List Definition` | A stacked term list. |
| `List Term` | A two-column term list. |
| `Figure Caption` | A figure: one image and its caption; never a table. |
| `Figure Media` | The paragraph that holds the figure's image. |
| `Figure Credits` | The credit line of a figure. |
| `Figure Note` | A note under a figure. |
| `Figure Alt` | The alternative text, as typed in the manuscript; the converter moves it to the image's alt. |
| `Figure Alt Long` | A figure's long description, immediately after the figure, which points at it with aria-details. |
| `Table Caption` | A table with its caption. |
| `Table Credits` | The credit line of a table. |
| `Table Note` | A note under a table. |
| `Table Head` | A paragraph in a header cell. |
| `Table Subhead` | A subheading paragraph in a cell. |
| `Table Text` | A paragraph in a data cell. |
| `Table` | A data table, in its wrapper; thead and tbody as row groups; header cells scoped. |

### Inline content

| Use | For |
|---|---|
| `Emphasis` | Emphasis (italic). |
| `Strong` | Strong (bold). |
| `Superscript` | Superscript. |
| `Subscript` | Subscript. |
| `Citation` | The title of a cited work. |
| `Small Caps` | Small capitals. |
| `URL` | An external URL's text, inside its link, so a long URL can break. |
| `URL No Link` | A URL left unlinked. |
| `Note Reference` | The in-text note reference, holding the link to the note. |
| `Equation Inline` | An inline equation: a MathML math element, display inline. |
| `Lang` | A run in another language than its surroundings. |
| `RTL` | A right-to-left run, followed by a left-to-right mark where needed. |

## 3. Word's own features

Use Word's footnotes and endnotes, bookmarks for anything a cross-reference points at, its cross-reference fields, hyperlinks, index entry fields, equations, comments and tracked changes, as you already do. Each is carried into the book; comments and tracked changes are counted and reported when the manuscript is converted, never refused.

*To be completed by a working editor: when to use a footnote and when an endnote; how queries to the author are written.*

## 4. What not to type

- Chapter, figure and table numbers, and the words "Part", "Chapter", "Figure", "Table" before them: they are generated.
- Page numbers, and "see page": a cross-reference field does it.
- List numbers and bullets: a list style does it.
- Blank paragraphs for space: a style's spacing, or `Text Break` after a space break.

*To be completed by a working editor.*
