<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# Conversion specification: Word to the canonical XML

What a converter must produce from a Word manuscript under `book-production-press 0.2.0`, in a form a vendor's engineers can implement from. The output is XHTML in the base grammar (`grammar/base.rnc`) with the `bps:` extensions; every style and code below maps to exactly one element and class, and nothing in a manuscript is dropped without a finding. An entry's selector is its container's element and class, then its own, so a style spelled under a feature produces its element inside the feature's.

## 1. Sections

A section is opened in a manuscript by any of three marks, recognised in any document, in this order of precedence:

1. **A section code**, in its own paragraph of the `Section` style: `<name>` opens, `</name>` closes, the name being the entry's. An unnested section is closed by the next code of its own level; a nested one is closed explicitly; an end code carries no attributes. Text after the name is the section's number or label (`<chapter 1>`, `<box Tip>`). A code is the mark for a feature that holds another feature's styles (a figure inside a box).
2. **A heading style**: the paragraph style of one of the section's heading entries, below; the paragraph becomes the section's heading, whose element is its depth. Sections opened this way nest by the outline level the template sets on each heading style: a heading of outline level *B* opens a subsection one level below the nearest preceding section whose heading's outline level is less than *B*, and closes the sections between; the depth rises by one whatever the gap in outline levels, so `Head A`, `Head C`, `Head C`, `Head B` make one section holding three subsections. Only a heading entry opens a section; a list's styles carry no outline level and a heading never opens or closes a list.
3. **Word's own structure**, in a manuscript nobody styled: section breaks and the outline levels of headings.

| Code | Opening style (outline level) | Produces | Heading | Attributes | Within |
|---|---|---|---|---|---|
| `<cover>` | none: the code, or a break | `section.cover` |  | `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<half-title>` | none: the code, or a break | `section.half-title` |  | `epub:type="halftitlepage"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<series-page>` | `Series Page Title` (2) | `section.series-page` | `h*.title` | `epub:type="seriespage"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<title-page>` | `Title Page Title` (2) | `section.title-page` | `h*.title` | `epub:type="titlepage"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<copyright>` | `Copyright Title` (2) | `section.copyright` | `h*.title` | `epub:type="copyright-page"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<notice>` | none: the code, or a break | `section.notice` |  | `epub:type="notice"`, `role="doc-notice"`, `aria-label` or `aria-labelledby` | `copyright` |
| `<cip>` | none: the code, or a break | `section.cip` |  | `aria-label` or `aria-labelledby` | `copyright` |
| `<colophon>` | none: the code, or a break | `section.colophon` |  | `epub:type="colophon"`, `role="doc-colophon"`, `aria-label` or `aria-labelledby` | `copyright` |
| `<dedication>` | none: the code, or a break | `section.dedication` |  | `epub:type="dedication"`, `role="doc-dedication"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<epigraph>` | none: the code, or a break | `section.epigraph` |  | `epub:type="epigraph"`, `role="doc-epigraph"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<endorsements>` | `Endorsements Title` (2) | `section.endorsements` | `h*.title` | `epub:type="frontmatter"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<foreword>` | `Foreword Title` (2) | `section.foreword` | `h*.title` | `epub:type="foreword"`, `role="doc-foreword"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<preface>` | `Preface Title` (2) | `section.preface` | `h*.title` | `epub:type="preface"`, `role="doc-preface"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<acknowledgements>` | `Acknowledgements Title` (2) | `section.acknowledgements` | `h*.title` | `epub:type="acknowledgments"`, `role="doc-acknowledgments"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<introduction>` | `Introduction Title` (2) | `section.introduction` | `h*.title` | `epub:type="introduction"`, `role="doc-introduction"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<prologue>` | `Prologue Title` (2) | `section.prologue` | `h*.title` | `epub:type="prologue"`, `role="doc-prologue"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<contributors>` | `Contributors Title` (2) | `section.contributors` | `h*.title` | `epub:type="contributors"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<about-the-author>` | `About the Author Title` (2) | `section.about-the-author` | `h*.title` | `epub:type="contributors"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<abbreviations>` | `Abbreviations Title` (2) | `section.abbreviations` | `h*.title` | `epub:type="glossary"`, `role="doc-glossary"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<chronology>` | `Chronology Title` (2) | `section.chronology` | `h*.title` | `epub:type="frontmatter"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<front-matter>` | `Front Matter Title` (1) | `section.front-matter` | `h*.title` | `epub:type="frontmatter"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<toc>` | `TOC Title` (2) | `nav.toc` | `h*.title` | `epub:type="toc"`, `role="doc-toc"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<loi>` | `LOI Title` (2) | `nav.loi` | `h*.title` | `epub:type="loi"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<lot>` | `LOT Title` (2) | `nav.lot` | `h*.title` | `epub:type="lot"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<loa>` | `LOA Title` (2) | `nav.loa` | `h*.title` | `epub:type="loa"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<lov>` | `LOV Title` (2) | `nav.lov` | `h*.title` | `epub:type="lov"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<part>` | `Part Title` (1) | `section.part` | `h*.title` | `epub:type="part"`, `role="doc-part"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<part-toc>` | `Part TOC Title` (3) | `nav.part-toc` | `h*.title` | `aria-label` or `aria-labelledby` | `part` |
| `<chapter>` | `Chapter Title` (2) | `section.chapter` | `h*.title` | `epub:type="chapter"`, `role="doc-chapter"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<conclusion>` | `Conclusion Title` (2) | `section.conclusion` | `h*.title` | `epub:type="conclusion"`, `role="doc-conclusion"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<epilogue>` | `Epilogue Title` (2) | `section.epilogue` | `h*.title` | `epub:type="epilogue"`, `role="doc-epilogue"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<afterword>` | `Afterword Title` (2) | `section.afterword` | `h*.title` | `epub:type="afterword"`, `role="doc-afterword"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<section>` | `Head A` (4), `Head B` (5), `Head C` (6) or `Head D` (7) | `section.section` | `h*.head-a`, `h*.head-b`, `h*.head-c`, `h*.head-d` | `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<chapter-endnotes>` | `Chapter Endnotes Title` (3) | `section.chapter-endnotes` | `h*.title` | `epub:type="endnotes"`, `role="doc-endnotes"`, `aria-label` or `aria-labelledby` | `chapter` |
| `<chapter-references>` | `Chapter References Title` (3) | `section.chapter-references` | `h*.title` | `epub:type="bibliography"`, `role="doc-bibliography"`, `aria-label` or `aria-labelledby` | `chapter` |
| `<questions>` | `Questions Title` (3) | `section.questions` | `h*.title` | `epub:type="assessments"`, `aria-label` or `aria-labelledby` | `chapter` |
| `<review>` | `Review Title` (3) | `section.review` | `h*.title` | `aria-label` or `aria-labelledby` | `chapter` |
| `<summary>` | `Summary Title` (3) | `section.summary` | `h*.title` | `aria-label` or `aria-labelledby` | `chapter` |
| `<further-reading>` | `Further Reading Title` (3) | `section.further-reading` | `h*.title` | `aria-label` or `aria-labelledby` | `chapter` |
| `<appendix>` | `Appendix Title` (2) | `section.appendix` | `h*.title` | `epub:type="appendix"`, `role="doc-appendix"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<endnotes>` | `Endnotes Title` (2) | `section.endnotes` | `h*.title` | `epub:type="endnotes"`, `role="doc-endnotes"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<glossary>` | `Glossary Title` (2) | `section.glossary` | `h*.title` | `epub:type="glossary"`, `role="doc-glossary"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<bibliography>` | `Bibliography Title` (2) | `section.bibliography` | `h*.title` | `epub:type="bibliography"`, `role="doc-bibliography"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<answers>` | `Answers Title` (2) | `section.answers` | `h*.title` | `epub:type="answers"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<index>` | `Index Title` (2) | `section.index` | `h*.title` | `epub:type="index"`, `role="doc-index"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<index-group>` | `Index Letter` (3) | `section.index-group` | `h*.letter` | `epub:type="index-group"`, `aria-label` or `aria-labelledby` | `index` |
| `<back-matter>` | `Back Matter Title` (1) | `section.back-matter` | `h*.title` | `epub:type="backmatter"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<box>` | `Box Title` (3) | `aside.box` | `h*.title` | `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<tip>` | `Tip Title` (3) | `aside.tip` | `h*.title` | `epub:type="tip"`, `role="doc-tip"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<notice-box>` | `Notice Title` (3) | `aside.notice` | `h*.title` | `epub:type="notice"`, `role="note"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<warning>` | `Warning Title` (3) | `aside.warning` | `h*.title` | `epub:type="warning"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<learning-objectives>` | `Learning Objectives Title` (3) | `aside.learning-objectives` | `h*.title` | `epub:type="learning-objectives"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<learning-outcomes>` | `Learning Outcomes Title` (3) | `aside.learning-outcomes` | `h*.title` | `epub:type="learning-outcomes"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<practice>` | `Practice Title` (3) | `aside.practice` | `h*.title` | `epub:type="practice"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<case-study>` | `Case Study Title` (3) | `aside.case-study` | `h*.title` | `epub:type="case-study"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<footnote>` | none: the code, or a break | `aside.footnote` |  | `epub:type="footnote"`, `role="doc-footnote"` | anywhere sections may be |
| `<pullquote>` | none: the code, or a break | `aside.pullquote` |  | `epub:type="pullquote"`, `role="doc-pullquote"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<conformance>` | `Conformance Title` (3) | `aside.conformance` | `h*.title` | `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<advanced>` | `Advanced Title` (3) | `aside.advanced` | `h*.title` | `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<specimen>` | `Specimen Title` (3) | `aside.specimen` | `h*.title` | `aria-label` or `aria-labelledby` | anywhere sections may be |

## 2. Groups and objects

A group (paragraphs held together, with no place in the outline and no heading) and an object (a figure, a table with its caption) are features too, and a manuscript marks one as it marks a section, with no heading: by its code, `<name>` opening and `</name>` closing, or by its members' styles, spelled under its feature, so that it opens with its first member's style and closes at the first paragraph not in its styles. An object that holds no styled paragraph (an image, a media track) comes from Word's own content (§6).

| Code | Produces | Members' styles | Attributes | Within |
|---|---|---|---|---|
| `<endnote>` | `li.endnote` | `Endnote Text` | `epub:type="endnote"` | `endnotes` |
| `<quote>` | `blockquote` | none: the code |  | anywhere |
| `<columns>` | `div.columns` | none: the code |  | anywhere |
| `<figure>` | `figure.figure` | `Figure Caption`, `Figure Media`, `Figure Credits`, `Figure Note`, `Figure Alt` |  | anywhere |
| `<long-description>` | `details` | `Long Description Text` |  | anywhere |
| `<table-figure>` | `figure.table` | `Table Caption`, `Table Credits`, `Table Note`, `Table Head`, `Table Subhead`, `Table Text` |  | anywhere |
| `<listing>` | `figure.listing` | `Listing Caption` |  | anywhere |
| `<specification-excerpt>` | `blockquote.specification` | `Specification Text` | `cite` (any value), `aria-label` or `aria-labelledby` | anywhere |

## 3. Paragraph styles

Each paragraph styled with one of these becomes the element and class given, inside its container's element where it has one (a `Box Text` paragraph outside a box is a finding). A heading's style is in §1, a list level's in §4.

| Word style | Produces | Within | Attributes |
|---|---|---|---|
| `Subtitle` | `p.subtitle` |  | `epub:type="subtitle"`, `role="doc-subtitle"` |
| `Authors` | `p.authors` |  | `epub:type="contributors"` |
| `Half Title Text` | `p.text` | `section.half-title` |  |
| `Title Page Edition` | `p.edition` | `section.title-page` |  |
| `Title Page Publisher` | `p.publisher` | `section.title-page` |  |
| `Copyright Colophon` | `p.colophon` | `section.copyright` |  |
| `Copyright CIP` | `p.cip` | `section.copyright` |  |
| `Copyright Notice` | `p.notice` | `section.copyright` |  |
| `Copyright Text` | `p.text` | `section.copyright` |  |
| `Copyright Head` | `p.head` | `section.copyright` |  |
| `Copyright Break` | `p.break` | `section.copyright` |  |
| `Dedication Text` | `p.text` | `section.dedication` |  |
| `Epigraph Text` | `p.text` | `section.epigraph` |  |
| `Epigraph Credits` | `p.credits` | `section.epigraph` | `epub:type="credits"`, `role="doc-credits"` |
| `Endorsements Text` | `p.text` | `section.endorsements` |  |
| `Endorsements Credits` | `p.credits` | `section.endorsements` | `epub:type="credits"`, `role="doc-credits"` |
| `TOC Part` | `li.part` | `nav.toc` |  |
| `TOC Front` | `li.front` | `nav.toc` |  |
| `TOC Back` | `li.back` | `nav.toc` |  |
| `Part Number` | `p.number` | `section.part` |  |
| `Chapter Number` | `p.number` | `section.chapter` |  |
| `Appendix Number` | `p.number` | `section.appendix` |  |
| `Endnote Text` | `p.text` | `li.endnote` |  |
| `Glossary Term` | `dt.term` | `section.glossary` | `role="term"` |
| `Glossary Definition` | `dd.definition` | `section.glossary` | `role="definition"` |
| `Bibliography Entry` | `p.entry` | `section.bibliography` | `epub:type="biblioentry"` |
| `Answers Text` | `p.text` | `section.answers` |  |
| `Box Text` | `p.text` | `aside.box` |  |
| `Box Text First` | `p.text-first` | `aside.box` |  |
| `Tip Text` | `p.text` | `aside.tip` |  |
| `Notice Text` | `p.text` | `aside.notice` |  |
| `Warning Text` | `p.text` | `aside.warning` |  |
| `Footnote Text` | `p.text` | `aside.footnote` |  |
| `Pull Quote Text` | `p.text` | `aside.pullquote` |  |
| `Text` | `p.text` |  |  |
| `Text First` | `p.text-first` |  |  |
| `Text Break` | `p.text-break` |  |  |
| `Block` | `p.block` |  |  |
| `Block Quote` | `p.block-quote` |  |  |
| `Block Equation` | `p.block-equation` |  |  |
| `Poetry Title` | `p.poetry-title` |  |  |
| `Poetry 1` | `p.poetry-1` |  |  |
| `Poetry 1 Break` | `p.poetry-1-break` |  |  |
| `Poetry 2` | `p.poetry-2` |  |  |
| `Poetry 2 Break` | `p.poetry-2-break` |  |  |
| `Poetry Credits` | `p.poetry-credits` |  | `epub:type="credits"`, `role="doc-credits"` |
| `Dialogue Title` | `p.dialogue-title` |  |  |
| `Dialogue 1` | `p.dialogue-1` |  |  |
| `Dialogue 2` | `p.dialogue-2` |  |  |
| `Dialogue Break` | `p.dialogue-break` |  |  |
| `Signature` | `p.signature` |  |  |
| `Source` | `p.source` |  | `epub:type="credits"`, `role="doc-credits"` |
| `Figure Caption` | `figcaption.caption` | `figure.figure` |  |
| `Figure Media` | `p.media` | `figure.figure` |  |
| `Figure Credits` | `p.credits` | `figure.figure` | `epub:type="credits"`, `role="doc-credits"` |
| `Figure Note` | `p.note` | `figure.figure` |  |
| `Figure Alt` | `p.alt` | `figure.figure` |  |
| `Long Description Text` | `p.text` | `details` |  |
| `Table Caption` | `figcaption.caption` | `figure.table` |  |
| `Table Credits` | `p.credits` | `figure.table` | `epub:type="credits"`, `role="doc-credits"` |
| `Table Note` | `p.note` | `figure.table` |  |
| `Table Head` | `p.head` | `figure.table` |  |
| `Table Subhead` | `p.subhead` | `figure.table` |  |
| `Table Text` | `p.text` | `figure.table` |  |
| `Code Listing` | `pre.code-listing` |  |  |
| `Listing Caption` | `figcaption.caption` | `figure.listing` |  |
| `Specification Text` | `p.text` | `blockquote.specification` |  |
| `Conformance Text` | `p.text` | `aside.conformance` |  |
| `Advanced Text` | `p.text` | `aside.advanced` |  |

## 4. Lists

A list is a run of paragraphs in the list's level styles. Each paragraph is a `li` of the list element, its depth the level its style names: a run at one level is one list, a paragraph at a deeper level opens a list inside the item before it, and a heading never opens or closes a list. The list's own style is the numbering style; the element and class are the same at every level.

| List style | Level | Paragraph style | Numbering | Number text | Produces |
|---|---|---|---|---|---|
| `TOC List` | 1 | `TOC Level 1` | none | none | a `li` of `nav.toc ol.list` |
| `TOC List` | 2 | `TOC Level 2` | none | none | a `li` of `ol.list` inside the `li` at level 1 |
| `Part TOC List` | 1 | `Part TOC Level 1` | none | none | a `li` of `section.part nav.part-toc ol.list` |
| `Endnotes List` | 1 | `Endnotes Note 1` | decimal | `%1.` | a `li` of `section.endnotes ol.list` |
| `Index List` | 1 | `Index Entry 1` | none | none | a `li` of `section.index ul.list` |
| `Index List` | 2 | `Index Entry 2` | none | none | a `li` of `ul.list` inside the `li` at level 1 |
| `Index List` | 3 | `Index Entry 3` | none | none | a `li` of `ul.list` inside the `li` at level 2 |
| `Index List` | 4 | `Index Entry 4` | none | none | a `li` of `ul.list` inside the `li` at level 3 |
| `Box List` | 1 | `Box List 1` | none | `•` | a `li` of `aside.box ul.list` |
| `List Number` | 1 | `List Number 1` | decimal | `%1.` | a `li` of `ol.list-number` |
| `List Number` | 2 | `List Number 2` | lower-alpha | `%2.` | a `li` of `ol.list-number` inside the `li` at level 1 |
| `List Number` | 3 | `List Number 3` | lower-roman | `%3.` | a `li` of `ol.list-number` inside the `li` at level 2 |
| `List Alpha Upper` | 1 | `List Alpha Upper 1` | upper-alpha | `%1.` | a `li` of `ol.list-alpha-upper` |
| `List Alpha Upper` | 2 | `List Alpha Upper 2` | decimal | `%2.` | a `li` of `ol.list-alpha-upper` inside the `li` at level 1 |
| `List Alpha Upper` | 3 | `List Alpha Upper 3` | lower-roman | `%3.` | a `li` of `ol.list-alpha-upper` inside the `li` at level 2 |
| `List Alpha Lower` | 1 | `List Alpha Lower 1` | lower-alpha | `%1.` | a `li` of `ol.list-alpha-lower` |
| `List Alpha Lower` | 2 | `List Alpha Lower 2` | lower-roman | `%2.` | a `li` of `ol.list-alpha-lower` inside the `li` at level 1 |
| `List Alpha Lower` | 3 | `List Alpha Lower 3` | decimal | `%3.` | a `li` of `ol.list-alpha-lower` inside the `li` at level 2 |
| `List Roman Upper` | 1 | `List Roman Upper 1` | upper-roman | `%1.` | a `li` of `ol.list-roman-upper` |
| `List Roman Upper` | 2 | `List Roman Upper 2` | upper-alpha | `%2.` | a `li` of `ol.list-roman-upper` inside the `li` at level 1 |
| `List Roman Upper` | 3 | `List Roman Upper 3` | decimal | `%3.` | a `li` of `ol.list-roman-upper` inside the `li` at level 2 |
| `List Roman Lower` | 1 | `List Roman Lower 1` | lower-roman | `%1.` | a `li` of `ol.list-roman-lower` |
| `List Roman Lower` | 2 | `List Roman Lower 2` | lower-alpha | `%2.` | a `li` of `ol.list-roman-lower` inside the `li` at level 1 |
| `List Roman Lower` | 3 | `List Roman Lower 3` | decimal | `%3.` | a `li` of `ol.list-roman-lower` inside the `li` at level 2 |
| `List Legal` | 1 | `List Legal 1` | decimal | `%1.` | a `li` of `ol.list-legal` |
| `List Legal` | 2 | `List Legal 2` | decimal | `%1.%2.` | a `li` of `ol.list-legal` inside the `li` at level 1 |
| `List Legal` | 3 | `List Legal 3` | decimal | `%1.%2.%3.` | a `li` of `ol.list-legal` inside the `li` at level 2 |
| `List Unnumbered` | 1 | `List Unnumbered 1` | none | none | a `li` of `ol.list-unnumbered` |
| `List Unnumbered` | 2 | `List Unnumbered 2` | none | none | a `li` of `ol.list-unnumbered` inside the `li` at level 1 |
| `List Unnumbered` | 3 | `List Unnumbered 3` | none | none | a `li` of `ol.list-unnumbered` inside the `li` at level 2 |
| `List` | 1 | `List 1` | none | `•` | a `li` of `ul.list` |
| `List` | 2 | `List 2` | none | `–` | a `li` of `ul.list` inside the `li` at level 1 |
| `List` | 3 | `List 3` | none | `▪` | a `li` of `ul.list` inside the `li` at level 2 |
| `List Bullet` | 1 | `List Bullet 1` | none | `•` | a `li` of `ul.list-bullet` |
| `List Bullet` | 2 | `List Bullet 2` | none | `•` | a `li` of `ul.list-bullet` inside the `li` at level 1 |
| `List Bullet` | 3 | `List Bullet 3` | none | `•` | a `li` of `ul.list-bullet` inside the `li` at level 2 |
| `List Dash` | 1 | `List Dash 1` | none | `–` | a `li` of `ul.list-dash` |
| `List Dash` | 2 | `List Dash 2` | none | `–` | a `li` of `ul.list-dash` inside the `li` at level 1 |
| `List Dash` | 3 | `List Dash 3` | none | `–` | a `li` of `ul.list-dash` inside the `li` at level 2 |
| `List Tick` | 1 | `List Tick 1` | none | `✓` | a `li` of `ul.list-tick` |
| `List Tick` | 2 | `List Tick 2` | none | `✓` | a `li` of `ul.list-tick` inside the `li` at level 1 |
| `List Tick` | 3 | `List Tick 3` | none | `✓` | a `li` of `ul.list-tick` inside the `li` at level 2 |

## 5. Character and table styles

| Word style | Produces |
|---|---|
| `TOC Authors` | `nav.toc span.authors` |
| `Table` | `table` |
| `Emphasis` | `i` |
| `Strong` | `b` |
| `Superscript` | `sup` |
| `Subscript` | `sub` |
| `Citation` | `cite` |
| `Small Caps` | `span.small-caps` |
| `URL` | `span.url` |
| `URL No Link` | `span.url-no-link` |
| `Note Reference` | `span.note-reference` |
| `Equation Inline` | `span.equation-inline` |
| `Lang` | `span.lang` |
| `RTL` | `span.rtl` |
| `Code` | `code` |
| `Code Name` | `code.code-name` |
| `Code Path` | `code.code-path` |
| `Term` | `dfn` |

## 6. Word's own features

| In Word | Produces |
|---|---|
| a footnote | `span.note-reference > a[role=doc-noteref]` at the reference, and `aside.footnote[epub:type=footnote][role=doc-footnote]` whose first link is a `doc-backlink` |
| an endnote | the reference as above, and an `li.endnote` in the collected `section.endnotes` |
| a bookmark | an `id` on the element it marks (a `span.anchor` where it marks no element) |
| a cross-reference field (`REF`, `PAGEREF`) | `bps:ref` with its `target` and `format` |
| a hyperlink | `a[href]`; an external URL's text in `span.url` |
| an index entry field (`XE`) | `bps:index-entry` with the field's switches as attributes |
| a comment | `bps:comment` and its anchor range, counted and reported, never refused |
| a tracked change | `ins`, `del` with `bps:author`, `bps:date`, counted and reported, never refused |
| an equation | MathML `math`, display block or inline |
| a section break, page break | `bps:section-break`, `bps:page-break` with the break type |

## 7. What the converter reports

| Rule | When | Severity |
|---|---|---|
| `ingest.style.unmapped` | a paragraph or run style the profile does not name, with its count | failure |
| `ingest.code.malformed` | a section code that is unknown, malformed, or not closed where nesting requires | failure |
| `ingest.revision.unresolved` | tracked changes or comments remain, with their counts | notice |

The converter's output is then validated like any package: the grammar, the Schematron generated from the profile, and the package check.
