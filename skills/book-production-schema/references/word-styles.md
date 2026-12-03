<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# Conversion specification: Word to the canonical XML

What a converter must produce from a Word manuscript under `bps-base 0.4.0`, in a form a vendor's engineers can implement from. The output is XHTML in the base grammar (`grammar/base.rnc`) with the `bps:` extensions; every style and code below maps to exactly one element and class, and nothing in a manuscript is dropped without a finding. An entry's selector is its container's element and class, then its own, so a style spelled under a feature produces its element inside the feature's.

## 1. Sections

A section is opened in a manuscript by any of three marks, recognised in any document, in this order of precedence:

1. **A section code**, in its own paragraph of the `Section` style: `<name>` opens, `</name>` closes, the name being the entry's. An unnested section is closed by the next code of its own level; a nested one is closed explicitly; an end code carries no attributes. Text after the name is the section's number or label (`<chapter 1>`, `<box Tip>`). A code is the mark for a feature that holds another feature's styles (a figure inside a box).
2. **A heading style**: the paragraph style of one of the section's heading entries, below; the paragraph becomes the section's heading, whose element is its depth. Sections opened this way nest by the outline level the template sets on each heading style: a heading of outline level *B* opens a subsection one level below the nearest preceding section whose heading's outline level is less than *B*, and closes the sections between; the depth rises by one whatever the gap in outline levels, so `Head A`, `Head C`, `Head C`, `Head B` make one section holding three subsections. Only a heading entry opens a section; a list's styles carry no outline level and a heading never opens or closes a list.
3. **Word's own structure**, in a manuscript nobody styled: section breaks and the outline levels of headings.

| Code | Opening style (outline level) | Produces | Heading | Attributes | Within |
|---|---|---|---|---|---|
| `<cover>` | none: the code, or a break | `section.cover` |  | `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<endorsements>` | `Endorsements Title` (2) | `section.endorsements` | `h*.title` | `epub:type="frontmatter"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<half-title>` | `Half Title` (2) | `section.half-title` | `h*.title` | `epub:type="halftitlepage"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<series-page>` | `Series Page Title` (2) | `section.series-page` | `h*.title` | `epub:type="seriespage"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<title-page>` | `Title Page Title` (2) | `section.title-page` | `h*.title` | `epub:type="titlepage"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<copyright>` | `Copyright Title` (2) | `section.copyright` | `h*.title` | `epub:type="copyright-page"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<notice>` | none: the code, or a break | `section.notice` |  | `epub:type="notice"`, `role="doc-notice"`, `aria-label` or `aria-labelledby` | `copyright` |
| `<cip>` | none: the code, or a break | `section.cip` |  | `aria-label` or `aria-labelledby` | `copyright` |
| `<colophon>` | none: the code, or a break | `section.colophon` |  | `epub:type="colophon"`, `role="doc-colophon"`, `aria-label` or `aria-labelledby` | `copyright` |
| `<dedication>` | none: the code, or a break | `section.dedication` |  | `epub:type="dedication"`, `role="doc-dedication"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<epigraph-page>` | none: the code, or a break | `section.epigraph-page` |  | `epub:type="epigraph"`, `role="doc-epigraph"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<toc>` | `TOC Title` (2) | `nav.toc` | `h*.title` | `epub:type="toc"`, `role="doc-toc"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<loi>` | `LOI Title` (2) | `nav.loi` | `h*.title` | `epub:type="loi"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<lot>` | `LOT Title` (2) | `nav.lot` | `h*.title` | `epub:type="lot"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<loa>` | `LOA Title` (2) | `nav.loa` | `h*.title` | `epub:type="loa"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<lov>` | `LOV Title` (2) | `nav.lov` | `h*.title` | `epub:type="lov"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<foreword>` | `Foreword Title` (2) | `section.foreword` | `h*.title` | `epub:type="foreword"`, `role="doc-foreword"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<preface>` | `Preface Title` (2) | `section.preface` | `h*.title` | `epub:type="preface"`, `role="doc-preface"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<acknowledgements>` | `Acknowledgements Title` (2) | `section.acknowledgements` | `h*.title` | `epub:type="acknowledgments"`, `role="doc-acknowledgments"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<introduction>` | `Introduction Title` (2) | `section.introduction` | `h*.title` | `epub:type="introduction"`, `role="doc-introduction"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<abbreviations>` | `Abbreviations Title` (2) | `section.abbreviations` | `h*.title` | `epub:type="glossary"`, `role="doc-glossary"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<chronology>` | `Chronology Title` (2) | `section.chronology` | `h*.title` | `epub:type="frontmatter"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<front-matter>` | `Front Matter Title` (1) | `section.front-matter` | `h*.title` | `epub:type="frontmatter"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<prologue>` | `Prologue Title` (2) | `section.prologue` | `h*.title` | `epub:type="prologue"`, `role="doc-prologue"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<part>` | `Part Title` (1) | `section.part` | `h*.title` | `epub:type="part"`, `role="doc-part"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<part-toc>` | `Part TOC Title` (3) | `nav.part-toc` | `h*.title` | `aria-label` or `aria-labelledby` | `part` |
| `<chapter>` | `Chapter Title` (2) | `section.chapter` | `h*.title` | `epub:type="chapter"`, `role="doc-chapter"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<chapter-endnotes>` | `Chapter Endnotes Title` (3) | `section.chapter-endnotes` | `h*.title` | `epub:type="endnotes"`, `role="doc-endnotes"`, `aria-label` or `aria-labelledby` | `chapter` |
| `<chapter-references>` | `Chapter References Title` (3) | `section.chapter-references` | `h*.title` | `epub:type="bibliography"`, `role="doc-bibliography"`, `aria-label` or `aria-labelledby` | `chapter` |
| `<conclusion>` | `Conclusion Title` (2) | `section.conclusion` | `h*.title` | `epub:type="conclusion"`, `role="doc-conclusion"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<epilogue>` | `Epilogue Title` (2) | `section.epilogue` | `h*.title` | `epub:type="epilogue"`, `role="doc-epilogue"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<afterword>` | `Afterword Title` (2) | `section.afterword` | `h*.title` | `epub:type="afterword"`, `role="doc-afterword"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<appendix>` | `Appendix Title` (2) | `section.appendix` | `h*.title` | `epub:type="appendix"`, `role="doc-appendix"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<endnotes>` | `Endnotes Title` (2) | `section.endnotes` | `h*.title` | `epub:type="endnotes"`, `role="doc-endnotes"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<glossary>` | `Glossary Title` (2) | `section.glossary` | `h*.title` | `epub:type="glossary"`, `role="doc-glossary"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<bibliography>` | `Bibliography Title` (2) | `section.bibliography` | `h*.title` | `epub:type="bibliography"`, `role="doc-bibliography"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<contributors>` | `Contributors Title` (2) | `section.contributors` | `h*.title` | `epub:type="contributors"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<index>` | `Index Title` (2) | `section.index` | `h*.title` | `epub:type="index"`, `role="doc-index"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<index-group>` | `Index Heading` (3) | `section.index-group` | `h*.letter` | `epub:type="index-group"`, `aria-label` or `aria-labelledby` | `index` |
| `<about-the-author>` | `About the Author Title` (2) | `section.about-the-author` | `h*.title` | `epub:type="contributors"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<back-matter>` | `Back Matter Title` (1) | `section.back-matter` | `h*.title` | `epub:type="backmatter"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<section>` | `Head A` (4), `Head B` (5), `Head C` (6) or `Head D` (7) | `section.section` | `h*.head-a`, `h*.head-b`, `h*.head-c`, `h*.head-d` | `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<box>` | `Box Title` (8) | `aside.box` | `h*.title` | `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<pullquote>` | none: the code, or a break | `aside.pullquote` |  | `epub:type="pullquote"`, `role="doc-pullquote"`, `aria-label` or `aria-labelledby` | anywhere sections may be |
| `<footnote>` | none: the code, or a break | `aside.footnote` |  | `epub:type="footnote"`, `role="doc-footnote"` | anywhere sections may be |

**When a box takes its codes.** A box needs no code where its title opens it and every paragraph in it is in one of the box's own styles (`Box Title`, then the styles spelled `Box …`): the title's style opens the box, and the first paragraph in any other style closes it. A box with no title opens in the same way, at its first paragraph. One arrangement of such boxes needs the codes: **two boxes that touch**. With nothing between them the styles cannot say where the first ends, so the first stands between `<box>` and `</box>`, whether the second has a title or none; without the codes the two are read as one box, or the first's paragraphs as the second's. A paragraph of running text between the two does the same with no code. The codes are also the mark for a box that holds something in another feature's styles (a figure, a table, a paragraph of running text), and for a box that is conditional.

## 2. Groups and objects

A group (paragraphs held together, with no place in the outline and no heading) and an object (a figure, a table with its caption) are features too, and a manuscript marks one as it marks a section, with no heading: by its code, `<name>` opening and `</name>` closing, or by its members' styles, spelled under its feature, so that it opens with its first member's style and closes at the first paragraph not in its styles. An object that holds no styled paragraph (an image, a media track) comes from Word's own content (§6).

| Code | Produces | Members' styles | Attributes | Within |
|---|---|---|---|---|
| `<epigraph>` | `blockquote.epigraph` | `Epigraph Text`, `Epigraph Credits` | `epub:type="epigraph"`, `role="doc-epigraph"` | `chapter` |
| `<endnote>` | `li.endnote` | `Endnote Text` | `epub:type="endnote"` | anywhere |
| `<columns>` | `div.columns` | none: the code |  | anywhere |
| `<quote>` | `blockquote` | `Quote Text` |  | anywhere |
| `<poetry>` | `div.poetry` | `Poetry Title`, `Poetry Line 1`, `Poetry Line 1 Break`, `Poetry Line 2`, `Poetry Line 2 Break`, `Poetry Credits` |  | anywhere |
| `<dialogue>` | `div.dialogue` | `Dialogue Title`, `Dialogue Speech 1`, `Dialogue Speech 2`, `Dialogue Speech Break` |  | anywhere |
| `<figure>` | `figure.figure` | `Figure Caption`, `Figure Media`, `Figure Alt`, `Figure Credits`, `Figure Note` |  | anywhere |
| `<long-description>` | `details` | `Long Description Text` |  | anywhere |
| `<table-figure>` | `figure.table` | `Table Caption`, `Table Head`, `Table Subhead`, `Table Text`, `Table Credits`, `Table Note` |  | anywhere |
| `<audio-figure>` | `figure.audio` | `Audio Caption` |  | anywhere |
| `<video-figure>` | `figure.video` | `Video Caption` |  | anywhere |

**Captions.** A caption is its paragraphs. Each paragraph in a caption's style (`Figure Caption`, `Table Caption`, `Audio Caption`, `Video Caption`) is a `p` in its object's `figcaption`, and consecutive paragraphs in the style are the paragraphs of the one caption, so a caption may run to more than one. The label and the number of a numbered object are generated at the head of the first paragraph and are never typed. A caption's title is marked in that first paragraph with the character style `Caption Title` (`span.title`); a caption need have none. A list of the book's figures, tables, recordings or videos lists a caption by its label, its number and its marked title, and a caption with no title marked by its first paragraph whole.

## 3. Paragraph styles

Each paragraph styled with one of these becomes the element and class given, inside its container's element where it has one (a `Box Text` paragraph outside a box is a finding). A heading's style is in §1, a list level's in §4.

| Word style | Produces | Within | Attributes |
|---|---|---|---|
| `Endorsements Text` | `p.text` | `section.endorsements` |  |
| `Endorsements Credits` | `p.credits` | `section.endorsements` | `epub:type="credits"`, `role="doc-credits"` |
| `Title Page Edition` | `p.edition` | `section.title-page` |  |
| `Title Page Publisher` | `p.publisher` | `section.title-page` |  |
| `Copyright Text` | `p.text` | `section.copyright` |  |
| `Copyright Head` | `p.head` | `section.copyright` |  |
| `Copyright Break` | `p.break` | `section.copyright` |  |
| `Copyright Notice` | `p.notice` | `section.copyright` |  |
| `Copyright CIP` | `p.cip` | `section.copyright` |  |
| `Copyright Colophon` | `p.colophon` | `section.copyright` |  |
| `Dedication Text` | `p.text` | `section.dedication` |  |
| `Epigraph Page Text` | `p.text` | `section.epigraph-page` |  |
| `Epigraph Page Credits` | `p.credits` | `section.epigraph-page` | `epub:type="credits"`, `role="doc-credits"` |
| `TOC Front` | `li.front` | `nav.toc` |  |
| `TOC Part` | `li.part` | `nav.toc` |  |
| `TOC Back` | `li.back` | `nav.toc` |  |
| `Part Number` | `p.number` | `section.part` |  |
| `Chapter Number` | `p.number` | `section.chapter` |  |
| `Epigraph Text` | `p.text` | `blockquote.epigraph` |  |
| `Epigraph Credits` | `p.credits` | `blockquote.epigraph` | `epub:type="credits"`, `role="doc-credits"` |
| `Chapter References Entry` | `p.entry` | `section.chapter-references` | `epub:type="biblioentry"` |
| `Appendix Number` | `p.number` | `section.appendix` |  |
| `Endnote Text` | `p.text` | `li.endnote` |  |
| `Glossary Term` | `dt.term` | `section.glossary` | `role="term"` |
| `Glossary Definition` | `dd.definition` | `section.glossary` | `role="definition"` |
| `Bibliography Entry` | `p.entry` | `section.bibliography` | `epub:type="biblioentry"` |
| `Subtitle` | `p.subtitle` |  | `epub:type="subtitle"`, `role="doc-subtitle"` |
| `Authors` | `p.authors` |  | `epub:type="contributors"` |
| `Box Text First` | `p.text-first` | `aside.box` |  |
| `Box Text` | `p.text` | `aside.box` |  |
| `Pull Quote Text` | `p.text` | `aside.pullquote` |  |
| `Footnote Text` | `p.text` | `aside.footnote` |  |
| `Text First` | `p.text-first` |  |  |
| `Text` | `p.text` |  |  |
| `Text Break` | `p.text-break` |  |  |
| `Block` | `p.block` |  |  |
| `Signature` | `p.signature` |  |  |
| `Source` | `p.source` |  | `epub:type="credits"`, `role="doc-credits"` |
| `Quote Text` | `p.text` | `blockquote` |  |
| `Poetry Title` | `p.title` | `div.poetry` |  |
| `Poetry Line 1` | `p.line-1` | `div.poetry` |  |
| `Poetry Line 1 Break` | `p.line-1-break` | `div.poetry` |  |
| `Poetry Line 2` | `p.line-2` | `div.poetry` |  |
| `Poetry Line 2 Break` | `p.line-2-break` | `div.poetry` |  |
| `Poetry Credits` | `p.credits` | `div.poetry` | `epub:type="credits"`, `role="doc-credits"` |
| `Dialogue Title` | `p.title` | `div.dialogue` |  |
| `Dialogue Speech 1` | `p.speech-1` | `div.dialogue` |  |
| `Dialogue Speech 2` | `p.speech-2` | `div.dialogue` |  |
| `Dialogue Speech Break` | `p.speech-break` | `div.dialogue` |  |
| `List Head` | `p.list-head` |  |  |
| `List Term` | `dt.term` |  |  |
| `List Definition` | `dd.definition` |  |  |
| `Figure Caption` | `figcaption.caption` | `figure.figure` |  |
| `Figure Media` | `p.media` | `figure.figure` |  |
| `Figure Alt` | `p.alt` | `figure.figure` |  |
| `Figure Credits` | `p.credits` | `figure.figure` | `epub:type="credits"`, `role="doc-credits"` |
| `Figure Note` | `p.note` | `figure.figure` |  |
| `Long Description Text` | `p.text` | `details` |  |
| `Table Caption` | `figcaption.caption` | `figure.table` |  |
| `Table Head` | `p.head` | `figure.table` |  |
| `Table Subhead` | `p.subhead` | `figure.table` |  |
| `Table Text` | `p.text` | `figure.table` |  |
| `Table Credits` | `p.credits` | `figure.table` | `epub:type="credits"`, `role="doc-credits"` |
| `Table Note` | `p.note` | `figure.table` |  |
| `Audio Caption` | `figcaption.caption` | `figure.audio` |  |
| `Video Caption` | `figcaption.caption` | `figure.video` |  |
| `Block Equation` | `p.block-equation` |  |  |

## 4. Lists

A list is a run of paragraphs in the list's level styles. Each paragraph is a `li` of the list element, its depth the level its style names: a run at one level is one list, a paragraph at a deeper level opens a list inside the item before it, and a heading never opens or closes a list. The list's own style is the numbering style; the element and class are the same at every level. A list is read by its paragraphs' styles, whether or not Word numbers it. Where a list has a marker, each list of a manuscript is a numbering instance of its own, and a new instance at the first level starts a new list, so two lists of a kind may stand together. A list with no marker (numbering none and no number text below) is no list in Word, and its paragraphs are plain: a run of them is one list, and two lists of such a kind are told apart by what stands between them, a heading, the head over a list or any paragraph in another style. Lists of different kinds are told apart by their styles, with a marker or without: where a profile has more than one list with no marker (a plain list and an unnumbered one, say), a paragraph in a level style of the one is an item of that one, and each is read as its own even where one follows the other with nothing between. A level that shows a marker in the manuscript where the profile's has none, or another than the profile's, is read by its style all the same: the profile's is used, and the conversion says so (`ingest.word.numbering-unsupported`, section 7).

| List style | Level | Paragraph style | Numbering | Number text | Produces |
|---|---|---|---|---|---|
| `TOC List` | 1 | `TOC 1` | none | none | a `li` of `nav.toc ol.list` |
| `TOC List` | 2 | `TOC 2` | none | none | a `li` of `ol.list` inside the `li` at level 1 |
| `LOI List` | 1 | `Table of Figures` | none | none | a `li` of `nav.loi ol.list` |
| `LOT List` | 1 | `Table of Figures` | none | none | a `li` of `nav.lot ol.list` |
| `LOA List` | 1 | `Table of Figures` | none | none | a `li` of `nav.loa ol.list` |
| `LOV List` | 1 | `Table of Figures` | none | none | a `li` of `nav.lov ol.list` |
| `Part TOC List` | 1 | `Part TOC Level 1` | none | none | a `li` of `section.part nav.part-toc ol.list` |
| `Chapter Endnotes List` | 1 | `Chapter Endnotes Note 1` | decimal | `%1.` | a `li` of `section.chapter section.chapter-endnotes ol.list` |
| `Endnotes List` | 1 | `Endnotes Note 1` | decimal | `%1.` | a `li` of `section.endnotes ol.list` |
| `Index List` | 1 | `Index 1` | none | none | a `li` of `section.index ul.list` |
| `Index List` | 2 | `Index 2` | none | none | a `li` of `ul.list` inside the `li` at level 1 |
| `Index List` | 3 | `Index 3` | none | none | a `li` of `ul.list` inside the `li` at level 2 |
| `Index List` | 4 | `Index 4` | none | none | a `li` of `ul.list` inside the `li` at level 3 |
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
| `List` | 1 | `List 1` | none | none | a `li` of `ul.list` |
| `List` | 2 | `List 2` | none | none | a `li` of `ul.list` inside the `li` at level 1 |
| `List` | 3 | `List 3` | none | none | a `li` of `ul.list` inside the `li` at level 2 |
| `List Bullet` | 1 | `List Bullet 1` | none | `•` | a `li` of `ul.list-bullet` |
| `List Bullet` | 2 | `List Bullet 2` | none | `•` | a `li` of `ul.list-bullet` inside the `li` at level 1 |
| `List Bullet` | 3 | `List Bullet 3` | none | `•` | a `li` of `ul.list-bullet` inside the `li` at level 2 |

One style may be the level of several lists, each within a section of its own: `Table of Figures`, the item of `nav.loi ol.list`, `nav.lot ol.list`, `nav.loa ol.list` and `nav.lov ol.list`. Such a style does not say by itself which list a paragraph is an item of: the paragraph is an item of the list whose section it stands in. Where it stands in none of those sections the style names no entry at that place: the paragraph is carried as a bare one, and `ingest.style.unmapped` says where the style belongs.

**A definition list** has no level styles and no style of its own. A term and a definition are paragraphs with styles of their own: a paragraph in `List Term` is a `dt.term` and one in `List Definition` is a `dd.definition`, and a run of them is one `dl.list-definition`, which the first paragraph in any other style ends. Nothing is read from the order but the order: a term may have several definitions, and several terms one. Inside `section.glossary` the styles are the container's own, `Glossary Term` is a `dt.term` and `Glossary Definition` is a `dd.definition`, gathered in the same way.

**The head of a list** is a paragraph of its own in `List Head`, directly above the list: a `p.list-head` before the list's element. It is no part of the list, it is not numbered with it, and it opens no section.

## 5. Character and table styles

| Word style | Produces |
|---|---|
| `TOC Authors` | `nav.toc span.authors` |
| `Caption Title` | `span.title` |
| `Table` | `table` |
| `Equation Inline` | `span.equation-inline` |
| `Emphasis` | `i` |
| `Strong` | `b` |
| `Superscript` | `sup` |
| `Subscript` | `sub` |
| `Small Caps` | `span.small-caps` |
| `Citation` | `cite` |
| `URL` | `span.url` |
| `Note Reference` | `span.note-reference` |

## 6. Word's own features

| In Word | Produces |
|---|---|
| a footnote | `span.note-reference > a[role=doc-noteref]` at the reference, and `aside.footnote[epub:type=footnote][role=doc-footnote]` whose first link is a `doc-backlink` |
| an endnote | the reference as above, and an `li.endnote` in the collected `section.endnotes` |
| a bookmark | an `id` on the element it marks (an empty `span.anchor` carrying the `id` where it marks no element). One of Word's own (a name that begins with `_`) is carried only where something that is carried refers to it |
| a run's proofing language | `lang` and `xml:lang` on the run's element (a `span.lang` where the run has no character style), only where it differs from the document's language |
| a right-to-left run | `dir="rtl"` on the run's element (a `span.rtl` where the run has no character style) |
| a cross-reference field (`REF`, `PAGEREF`) | `a[href]` to the bookmark's `id`, with `bps:format` (`text`, `number`, `page`) saying how its text is filled from the target |
| a hyperlink | `a[href]`; an external URL's text in `span.url` |
| an index entry field (`XE`) | `bps:index-entry` with the field's switches as attributes |
| a comment | `bps:comment` and its anchor range, counted and reported, never refused |
| a tracked change | `ins`, `del` with `bps:author`, `bps:date`, counted and reported, never refused |
| an equation | MathML `math`, display block or inline |
| a section break, page break | `bps:section-break`, `bps:page-break` with the break type |
| a column break, a tab | `bps:column-break`, `bps:tab`: hints for a typesetter, which a digital rendering leaves out (a tab is then a space) |
| a contents field (`TOC`, which Word's table of figures is too), an index field (`INDEX`) | nothing of what Word last showed, with a notice that it was there: the contents, the lists and the index are generated again (section 8) |
| a `SEQ`, `STYLEREF`, `DATE`, `TIME` or `DOCPROPERTY` field | the text Word last showed |
| any other field | the text Word last showed, and `ingest.word.field-unsupported` |
| a table | `table` with `thead` for its header rows, `colspan` and `rowspan` from its merged cells, each cell's paragraphs by their styles, and its caption paragraph with it in the table's figure. A table laid out at fixed widths states its columns' widths for print (`bps:widths`, in points); one fitted to its contents states none. A row's header cell is not marked: Word marks header rows only |
| a picture | `img` under a name that is the hash of its bytes, with its description as `alt`; which image entry it is follows from its place (a cover's, one alone in its paragraph, one in a line of text). A picture drawn at a size other than its own states that size for print (`bps:width`, `bps:height`, in points). A floating picture aligned to the left or the right of the column states that side (`bps:placement`) and is the image entry that states the same placement; one placed any other way is carried in the line. A VML or legacy picture is not converted (`ingest.word.legacy-picture`) |
| a text box, a shape, a chart | not converted (`ingest.word.alternate-content`); its text is carried where a fallback holds any |
| the numbering format of footnotes and endnotes | the format of the notes' marks, which are generated (section 8) |

## 7. What the converter reports

Each finding names a style, a field or a construct, with a count where the thing recurs, and never the manuscript's text. A profile sets a rule's severity or disables it by its id. Each rule has its page and a failing manuscript in `checks/`.

| Rule | When | Severity |
|---|---|---|
| `ingest.style.unmapped` | a paragraph or run style the profile does not name, with its count; a base style of the template that is no entry's own is such a style, whatever is built on it; so is a style that is an entry's only within certain sections, on a paragraph that stands in none of them (section 4); and so is a name a style had in an earlier template (section 8) | failure |
| `ingest.code.malformed` | a code that is unknown, malformed, states an attribute its entry does not ask for, or is not closed where nesting requires | failure |
| `ingest.format.direct` | formatting by hand that no character entry carries (a colour, a size, a font), by kind with its count | warning |
| `ingest.para.empty` | empty paragraphs, counted and left out | notice |
| `ingest.word.field-unsupported` | a field outside those of section 6, by name with its count | warning |
| `ingest.word.numbering-unsupported` | numbering the list model cannot express: a paragraph numbered directly, a level whose format or text is not the profile's | warning |
| `ingest.word.legacy-picture` | a VML or legacy picture | warning |
| `ingest.word.alternate-content` | a text box, a shape, a chart | warning |
| `ingest.word.equation-unsupported` | an equation construct outside the subset converted to MathML, by name | warning |
| `ingest.word.ignored-part` | a part that is not read: headers, footers, note separators, the document's default formatting; and the contents or index Word last generated | notice |
| `ingest.word.ignored-property` | a property with no place in the package: tab stop definitions, the position of a floating picture aligned to neither side of the column | notice |
| `ingest.revision.unresolved` | tracked changes or comments remain, with their counts | notice |
| `ingest.contents.differs` | a contents, a part's contents or a list typed in the manuscript differs from the one made from the book, one for each difference (section 8) | notice, under any profile |

The converter's output is then validated like any package: the grammar, the Schematron generated from the profile, and the package check. A package that does not validate is not built from.

## 8. What a converter settles that no style states

A manuscript says what each paragraph is. The rest of a package is settled by rule, the same for every manuscript, so that two converters given one manuscript write one package.

**Codes.** A code that opens a section, a group or an object may state, before its label, the attributes its entry asks for with any value and no style can carry: `<specification-excerpt cite="https://example.org/spec" A quoted specification>`. Only an attribute the entry asks for is stated.

**Headers.** A section's number line and its heading stand together in the section's `header`, and a subtitle straight after the heading joins them.

**Objects.** A figure that holds only its caption takes the preformatted block that stands before it, or after it: a listing is its code and its caption. A line break in preformatted text is a new line. A definition list's terms and definitions are told by their styles (§4); one whose terms and definitions share a single style (a list entry with a style of its own and no levels, which the base has none of) takes its paragraphs in turn, a term and then its definition.

**What is generated is never typed, and what is typed of it is not kept.** A manuscript needs the heading of its contents, of each list and of its index, and nothing under them. What stands under the heading of a section that is made from the book is that section's entries, and they are set aside when the manuscript is read: they are not kept, and the section is made again from the book. Where a contents, a part's contents or a list was typed, the typed entries are first compared with the made ones, and what differs is said (below); of an index's entries and of the notes typed under a notes heading nothing is said. Only the section's own entries are set aside: the paragraphs in the styles the profile gives the entries within that section (a contents line in a contents, an index entry and a letter in an index, a note in a section of notes), as far as the next heading or the next section. A paragraph among them that is none of them (running text, a table, a paragraph in a style of no entry, another section's entry) is not the converter's to make again: it stays where it is, as a second heading or a section of the book does with all that follows it, and the package's validation says what does not belong there.

A manuscript written from a package shows those entries all the same, each a paragraph in the style of its level or its kind, with no page number, so that every such style can be seen and designed on the book's own entries. A contents, a part's contents and a list of figures or of tables are typed and linked, as a house makes one in Word: each entry is a hyperlink to a bookmark on the heading it lists, or round the object it lists, and no `TOC` field stands under the heading. An index is the result of its `INDEX` field: the field begins in a paragraph of its own under the heading, the entries follow, and it ends after the last, so that updating the field in Word puts Word's index in their place and not beside them. The notes a section collects are shown in plain words. All are for the eye: a manuscript with them and the same manuscript without them give the same package. A link in an entry goes with the entry, and so does a page reference beside it (a `PAGEREF` field). The bookmark the link named stays, as the `id` of its heading or its object; one of Word's own (a name that begins with `_`) that nothing else refers to is not carried, with or without the entry.

**Word may generate a contents, a list or an index for a draft.** A `TOC` field (Word's table of figures is one) or an `INDEX` field in a submitted manuscript is read as any field of its kind is: what Word last showed for it is dropped, with a notice that it was there (`ingest.word.ignored-part`), and the contents, the list or the index is made again from the book, a contents and a list by the profile's rules and not by the field's switches. So is the index a manuscript written from a package shows, which is such a field's result. Word has no paragraph of a field's own: it begins the field inside the first paragraph of its result, in the result's style, and ends it in a paragraph after the result or in its last. A paragraph in which such a field begins or ends, and which holds nothing outside the field, is the field's whatever style it wears: nothing of it is judged or reported, it opens no section and is no heading, and the made section stands where the field's heading put it. The contents of the typeset pages and of the EPUB is never the one Word generated nor one that was typed: it is the one made from the book.

**A typed contents is compared with the made one.** An editor may type a contents, a part's contents or a list, entry by entry, linked to what each lists or not, and style it; and a manuscript written from a package has them so. Both ways of making a contents are open: Word's own, generated for a draft, and one typed and linked by hand. Neither is the book's contents, which is made from the book by the rules the profile states (`generated.contents`: how deep it goes, and which sections are its body and close it). But a typed one says what its editor expected, so once the made section is made the typed entries are compared with it, and each difference is said as a notice (`ingest.contents.differs`): an entry typed for what the made section leaves out; an entry of the made section that was not typed; an entry in other words than the book's; an entry at another level than the made one has it; an entry that stands on the other side of another than it does in the book; and an entry that names nothing in the book. After twelve in one section, one notice counts the rest. A typed entry means what its link names, the section whose heading the bookmark is on or the object it is round, read before the entries are set aside; an entry with no link is matched by its words, to an entry of the made section and then to any heading of the book (for a list, any caption). Words are compared without regard to case, spacing and punctuation, and an entry has its heading's words when it has the made entry's, the title alone, or the title after its number with or without its label; a tab and a page number at an entry's end, and a page reference there, are not its words. An entry's level is its style's. A difference is never more than a notice, under any profile: it changes nothing in the package and nothing that is determined of it. It tells an editor where the book's contents will not be what was typed, and a house what rules its editors apply. A contents that is a field's result is not compared: it is what Word made of the heading styles, and says nothing of an editor's rules. A notice names an entry by its number among those typed and a heading by its `id`, and keeps the entry's words and the book's beside it, not in its message.

- *Numbers.* A section's number is read from its number line (its last word the ordinal, the rest the label) and written into its title for a reader who hears the title. A caption's label is its object's feature in the profile and its ordinal its count within the nearest numbered section (`Figure 1.1`). A note's mark is its place, in the format the manuscript's notes are numbered in. A cross-reference's text is filled from its target.
- *The contents* lists every top-level section that follows it and has a heading, to the depth the profile's `generated.contents` states: a part's item holds the chapters that follow the part; a numbered section's item gives its label, ordinal and title, a chapter's its ordinal and title; a section's author lines follow its link. The contents' own entries under its heading, and those of a part's contents under its heading, are set aside.
- *The lists* of figures, tables, audio and video list every such object by its caption. A list's own entries under its heading are set aside.
- *The index* is compiled from its entries: one anchor where entries were marked together, entries nested by level and sorted as the profile's `generated.index` states, each located by the label of the numbered object or section its anchor is in until the book has pages, and a cross-reference linked to the entry it names. Where a manuscript marks an entry or asks for its index with the field, the index's own entries under its heading, its letters among them, are set aside; an index with neither is its author's own text, and is read as any section is.
- *The notes a section collects* are Word's own endnotes, each collected into the notes of the section that holds its reference (a chapter's own notes), else the book's, and the notes typed under that notes section's heading are then set aside; a notes section that no note of Word's is collected into is its author's own text, and is read as any section is.

**A style that is Word's own.** Some styles have Word's own name in Word, so that what Word generates for a draft and what a manuscript shows wear the same styles and are designed once; in InDesign each keeps the name its parts compose, given here after it: `TOC 1` (`TOC Level 1`), `TOC 2` (`TOC Level 2`), `Index Heading` (`Index Letter`), `Index 1` (`Index Entry 1`), `Index 2` (`Index Entry 2`), `Index 3` (`Index Entry 3`) and `Index 4` (`Index Entry 4`). Only the name in Word is read from a manuscript. A manuscript made with a template in which such a style still had the other name, as a template generated before 3 December 2026 had, is not read by that name: each paragraph in it is in a style the profile does not name, and the conversion fails with `ingest.style.unmapped` for each such style. That holds of the entries shown under the heading of a contents or an index too, since a paragraph's style is judged before anything is set aside. The repair is in Word: attach the current template and give each such paragraph the style that has taken the old one's place, or take out the entries under those headings, which are made again from the book.

**The package.** One content document for each top-level section, in reading order, named by the section's entry (numbered where an entry repeats). A link to a unit in another document names that document. A document's title is the profile's fixed text for its section, else its heading, else its label, else the paragraph that names it. Every section, box and listed object has an `id`, the same on every run: an `id` the manuscript carries (a bookmark's name) is kept, and any other is made from the document's name and the unit's place in it, never from its text. Each document's head states the manuscript it came from, by name and hash, and the converter that wrote it.

**The book's metadata is not the manuscript's.** It is given with the manuscript, in the terms of the package's control file, and nothing of Word's document properties supplies it.

**The cover may be given with the manuscript.** A cover has no style: in a manuscript it is a section code around a picture. A house whose manuscripts take no codes gives the cover with the manuscript instead, as it gives the metadata: its image, and its description, which becomes the image's text alternative. The cover's document is then written from them, first in the reading order: the profile's cover section, holding its image. A manuscript that carries its own cover keeps it. A book whose manuscript carries no cover and which is given none is made without one, and the conversion says so (`ingest.cover.missing`, a warning); what a book with no cover is, the audit's cover checks judge.

**What a Word manuscript does not carry**, and a package made from one therefore lacks until production supplies it: a recording or a video, the words shown in its place, its captions and its transcript, and the lists of audio and video; print page markers; a table's row headers; the words that describe an equation; a code listing's language.
