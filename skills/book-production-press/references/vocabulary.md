<!-- Generated from book-production-press 0.2.0 and the standard's profile; regenerate, do not edit. -->

# The vocabulary of book-production-press 0.2.0

Every part of a book the profile names. **XHTML** is how it is written in a content document; **Meaning** is its `epub:type` and ARIA `role`; **Word** is the Word style that carries it ("generated" when tooling writes it and nobody types it); **Code** is the section code that opens it in a manuscript; **Inside** is where it may sit, when the profile restricts it.

## The frame

| Name | XHTML | Meaning | Word | Code | Inside | What it is |
|---|---|---|---|---|---|---|
| subtitle | `p.subtitle` | `subtitle` / `doc-subtitle` | `Subtitle` |  |  | A section subtitle, inside the section's header. |
| authors | `p.authors` | `contributors` | `Authors` |  |  | One author line of a section or the title page. |
| label | `span.label` | `label` | generated |  |  | The generated word of a title or caption: Chapter, Figure, Table. Generated, never typed. |
| ordinal | `span.ordinal` | `ordinal` | generated |  |  | The generated number of a title or caption. Generated, never typed. |
| number | `span.number` |  | generated |  |  | The label and ordinal together, inside a title. |
| title-proper | `span.title` | `title` | generated |  |  | The title proper inside a numbered title, beside its number. |
| pagebreak | `span.pagebreak` | `pagebreak` / `doc-pagebreak` | generated |  |  | The print page marker, empty, labelled with the bare folio. Produced by the return path, never typed. |
| anchor | `span.anchor` |  | generated |  |  | A link target with no content: a Word bookmark, an InDesign hyperlink destination. |

## Front matter

| Name | XHTML | Meaning | Word | Code | Inside | What it is |
|---|---|---|---|---|---|---|
| cover | `section.cover` |  | generated | `<cover>` |  | The cover document, first in the spine and not linear; one image. |
| cover-image | `img.cover` | `cover` / `doc-cover` | generated |  |  | The cover image, in a paragraph of the cover document. |
| half-title | `section.half-title` | `halftitlepage` | `Half Title` | `<half-title>` |  | The half-title page. |
| series-page | `section.series-page` | `seriespage` | `Series Page Title` | `<series-page>` |  | The list of the series the book belongs to; precedes the title page. |
| title-page | `section.title-page` | `titlepage` | `Title Page Title` | `<title-page>` |  | The title page: title, subtitle, edition, authors, publisher. |
| title-page-edition | `p.edition` |  | `Title Page Edition` |  |  | The edition line of the title page. |
| title-page-publisher | `p.publisher` |  | `Title Page Publisher` |  |  | The publisher line of the title page. |
| copyright | `section.copyright` | `copyright-page` | `Copyright Title` | `<copyright>` |  | The copyright page; front or back by the house's choice. |
| copyright-text | `p.text` |  | `Copyright Text` |  |  | A paragraph of the copyright page. |
| copyright-head | `p.head` |  | `Copyright Head` |  |  | A run-in head on the copyright page. |
| copyright-break | `p.break` |  | `Copyright Break` |  |  | A copyright paragraph after a space break, full out. |
| notice | `section.notice` | `notice` / `doc-notice` | `Copyright Notice` | `<notice>` | `copyright` | The publisher's notice, within the copyright page. |
| cip | `section.cip` |  | `Copyright CIP` | `<cip>` | `copyright` | The cataloguing-in-publication data, within the copyright page. |
| colophon | `section.colophon` | `colophon` / `doc-colophon` | `Copyright Colophon` | `<colophon>` | `copyright` | The colophon, within the copyright page. |
| dedication | `section.dedication` | `dedication` / `doc-dedication` | `Dedication Text` | `<dedication>` |  | The dedication; follows the title page. |
| epigraph | `section.epigraph` | `epigraph` / `doc-epigraph` | `Epigraph Text` | `<epigraph>` |  | A book epigraph. |
| epigraph-credits | `p.credits` | `credits` / `doc-credits` | `Epigraph Credits` |  |  | The source of an epigraph. |
| endorsements | `section.endorsements` | `frontmatter` | `Endorsements Title` | `<endorsements>` |  | The praise page. |
| endorsement-text | `p.text` |  | `Endorsements Text` |  |  | One endorsement. |
| endorsement-credits | `p.credits` | `credits` / `doc-credits` | `Endorsements Credits` |  |  | Who gave an endorsement. |
| foreword | `section.foreword` | `foreword` / `doc-foreword` | `Foreword Title` | `<foreword>` |  | A foreword. |
| preface | `section.preface` | `preface` / `doc-preface` | `Preface Title` | `<preface>` |  | A preface. |
| acknowledgements | `section.acknowledgements` | `acknowledgments` / `doc-acknowledgments` | `Acknowledgements Title` | `<acknowledgements>` |  | The acknowledgements. |
| introduction | `section.introduction` | `introduction` / `doc-introduction` | `Introduction Title` | `<introduction>` |  | An introduction. |
| prologue | `section.prologue` | `prologue` / `doc-prologue` | `Prologue Title` | `<prologue>` |  | A prologue. |
| contributors | `section.contributors` | `contributors` | `Contributors Title` | `<contributors>` |  | Notes on the contributors. |
| about-the-author | `section.about-the-author` | `contributors` | `About the Author Title` | `<about-the-author>` |  | About the author. |
| abbreviations | `section.abbreviations` | `glossary` / `doc-glossary` | `Abbreviations Title` | `<abbreviations>` |  | A list of abbreviations as a term list. |
| chronology | `section.chronology` | `frontmatter` | `Chronology Title` | `<chronology>` |  | A chronology. |
| front-matter | `section.front-matter` | `frontmatter` | `Front Matter Title` | `<front-matter>` |  | Any other front matter. |
| toc | `nav.toc` | `toc` / `doc-toc` | `TOC Title` | `<toc>` |  | The contents. |
| toc-list | `ol.list` |  | `TOC List` |  | `toc`, `part-toc` | The ordered list of contents items. |
| toc-level-1 | `li.level-1` |  | `TOC Level 1` |  |  | A first-level contents item. |
| toc-level-2 | `li.level-2` |  | `TOC Level 2` |  |  | A second-level contents item. |
| toc-part | `li.part` |  | `TOC Part` |  |  | A part in the contents. |
| toc-front | `li.front` |  | `TOC Front` |  |  | A front-matter item in the contents. |
| toc-back | `li.back` |  | `TOC Back` |  |  | A back-matter item in the contents. |
| toc-authors | `span.authors` |  | `TOC Authors` |  |  | A chapter's authors, inside a contents item. |
| loi | `nav.loi` | `loi` | `LOI Title` | `<loi>` |  | The list of illustrations, required when numbered figures exist. |
| lot | `nav.lot` | `lot` | `LOT Title` | `<lot>` |  | The list of tables, required when numbered tables exist. |
| loa | `nav.loa` | `loa` | `LOA Title` | `<loa>` |  | The list of audio. |
| lov | `nav.lov` | `lov` | `LOV Title` | `<lov>` |  | The list of video. |

## Body sections

| Name | XHTML | Meaning | Word | Code | Inside | What it is |
|---|---|---|---|---|---|---|
| part | `section.part` | `part` / `doc-part` | `Part Title` | `<part>` |  | A part. In the base, parts and chapters stand side by side at the top level and the nav nests chapters under parts (flat hierarchy). |
| part-number | `p.number` |  | `Part Number` |  |  | The number line of a part opener. |
| part-toc | `nav.part-toc` |  | `Part TOC Title` | `<part-toc>` | `part` | A part's own contents list, inside its header. |
| chapter | `section.chapter` | `chapter` / `doc-chapter` | `Chapter Title` | `<chapter>` |  | A chapter; a numbered chapter's title carries the number group. |
| chapter-number | `p.number` |  | `Chapter Number` |  |  | The number line of a chapter opener. |
| conclusion | `section.conclusion` | `conclusion` / `doc-conclusion` | `Conclusion Title` | `<conclusion>` |  | A conclusion. |
| epilogue | `section.epilogue` | `epilogue` / `doc-epilogue` | `Epilogue Title` | `<epilogue>` |  | An epilogue. |
| afterword | `section.afterword` | `afterword` / `doc-afterword` | `Afterword Title` | `<afterword>` |  | An afterword. |
| section-a | `section.section` |  | `Head A` | `<section-a>` |  | An interior section at the first level below a chapter; its heading element is its depth. |
| section-b | `section.section` |  | `Head B` | `<section-b>` |  | An interior section at the second level. |
| section-c | `section.section` |  | `Head C` | `<section-c>` |  | An interior section at the third level; its heading is not wholly italic. |
| section-d | `section.section` |  | `Head D` | `<section-d>` |  | An interior section at the fourth level. |
| chapter-endnotes | `section.chapter-endnotes` | `endnotes` / `doc-endnotes` | `Chapter Endnotes Title` | `<chapter-endnotes>` | `chapter` | A chapter's own notes, at its end. |
| chapter-references | `section.chapter-references` | `bibliography` / `doc-bibliography` | `Chapter References Title` | `<chapter-references>` | `chapter` | A chapter's references. |
| questions | `section.questions` | `assessments` | `Questions Title` | `<questions>` | `chapter` | Questions for review at the end of a chapter. |
| review | `section.review` |  | `Review Title` | `<review>` | `chapter` | A chapter review. |
| summary | `section.summary` |  | `Summary Title` | `<summary>` | `chapter` | A chapter summary. |
| further-reading | `section.further-reading` |  | `Further Reading Title` | `<further-reading>` | `chapter` | Further reading for a chapter. |

## Back matter

| Name | XHTML | Meaning | Word | Code | Inside | What it is |
|---|---|---|---|---|---|---|
| appendix | `section.appendix` | `appendix` / `doc-appendix` | `Appendix Title` | `<appendix>` |  | An appendix. |
| appendix-number | `p.number` |  | `Appendix Number` |  |  | The number line of an appendix. |
| endnotes | `section.endnotes` | `endnotes` / `doc-endnotes` | `Endnotes Title` | `<endnotes>` |  | The collected notes. |
| endnote-list | `ol.list` |  | `Endnotes List` |  |  | The ordered list of endnotes. |
| endnote | `li.endnote` | `endnote` | generated | `<endnote>` |  | One endnote, generated from a Word endnote; its first link is a backlink. No role: DPUB-ARIA 1.1 deprecates doc-endnote, and the list's section carries doc-endnotes. |
| endnote-text | `p.text` |  | `Endnote Text` |  |  | The text of an endnote. |
| glossary | `section.glossary` | `glossary` / `doc-glossary` | `Glossary Title` | `<glossary>` |  | The glossary. |
| glossary-term | `dt.term` | `term` | `Glossary Term` |  |  | A glossary term. |
| glossary-definition | `dd.definition` | `definition` | `Glossary Definition` |  |  | A glossary term's definition. |
| bibliography | `section.bibliography` | `bibliography` / `doc-bibliography` | `Bibliography Title` | `<bibliography>` |  | Works cited. |
| bibliography-entry | `p.entry` | `biblioentry` | `Bibliography Entry` |  |  | One work cited. |
| answers | `section.answers` | `answers` | `Answers Title` | `<answers>` |  | Answers to the questions, linked to them both ways. |
| answer-text | `p.text` |  | `Answers Text` |  |  | An answer. |
| index | `section.index` | `index` / `doc-index` | `Index Title` | `<index>` |  | The index. |
| index-group | `section.index-group` | `index-group` | `Index Letter` | `<index-group>` | `index` | One letter of the index, labelled. |
| index-list | `ul.list` |  | `Index List` |  |  | A list of index entries at one level. |
| index-entry-1 | `li.entry-1` | `index-entry` | `Index Entry 1` |  |  | A main index entry. |
| index-entry-2 | `li.entry-2` | `index-entry` | `Index Entry 2` |  |  | A subentry. |
| index-entry-3 | `li.entry-3` | `index-entry` | `Index Entry 3` |  |  | A sub-subentry. |
| index-entry-4 | `li.entry-4` | `index-entry` | `Index Entry 4` |  |  | A fourth-level entry. |
| back-matter | `section.back-matter` | `backmatter` | `Back Matter Title` | `<back-matter>` |  | Any other back matter. |

## Boxed matter

| Name | XHTML | Meaning | Word | Code | Inside | What it is |
|---|---|---|---|---|---|---|
| box | `aside.box` |  | `Box Title` | `<box>` |  | Boxed matter set apart from the running text; labelled uniquely by the generator; heading levels inside continue by default. |
| box-text | `p.text` |  | `Box Text` |  |  | A paragraph in a box. |
| box-text-first | `p.text-first` |  | `Box Text First` |  |  | The first paragraph in a box, or after a heading in one. |
| box-list | `ul.list` |  | `Box List` |  |  | A bulleted list in a box. |
| tip | `aside.tip` | `tip` / `doc-tip` | `Tip Title` | `<tip>` |  | A tip. |
| tip-text | `p.text` |  | `Tip Text` |  |  | A paragraph in a tip. |
| notice-box | `aside.notice` | `notice` / `note` | `Notice Title` | `<notice-box>` |  | An advisory notice set apart from the text. Its role is note: ARIA in HTML allows no doc-notice on an aside. |
| notice-text | `p.text` |  | `Notice Text` |  |  | A paragraph in a notice. |
| warning | `aside.warning` | `warning` | `Warning Title` | `<warning>` |  | A warning. |
| warning-text | `p.text` |  | `Warning Text` |  |  | A paragraph in a warning. |
| learning-objectives | `aside.learning-objectives` | `learning-objectives` | `Learning Objectives Title` | `<learning-objectives>` |  | What a reader will be able to do after the chapter. |
| learning-outcomes | `aside.learning-outcomes` | `learning-outcomes` | `Learning Outcomes Title` | `<learning-outcomes>` |  | The outcomes a chapter assesses. |
| practice | `aside.practice` | `practice` | `Practice Title` | `<practice>` |  | A practice exercise. |
| case-study | `aside.case-study` | `case-study` | `Case Study Title` | `<case-study>` |  | A case study (the Structural Semantics Vocabulary's term). |
| footnote | `aside.footnote` | `footnote` / `doc-footnote` | `Footnote Text` | `<footnote>` |  | A note placed at the foot of the page in print and at the end of the section in EPUB. |
| pullquote | `aside.pullquote` | `pullquote` / `doc-pullquote` | `Pull Quote` | `<pullquote>` |  | A pull quote, repeating text from the page. |
| conformance | `aside.conformance` |  | `Conformance Title` | `<conformance>` |  | What conformance to the standard requires, as numbered statements, each a unit of the house's reference scheme. |
| conformance-text | `p.text` |  | `Conformance Text` |  |  | A paragraph of a conformance statement. |
| advanced | `aside.advanced` |  | `Advanced Title` | `<advanced>` |  | A passage a first reading may skip, marked in the margin in print and by its label in the EPUB. |
| advanced-text | `p.text` |  | `Advanced Text` |  |  | A paragraph of a passage a first reading may skip. |
| specimen | `aside.specimen` |  | `Specimen Title` | `<specimen>` |  | A vocabulary entry shown in use, in the reference part; it holds whatever flow the entry it shows may sit in. |

## Block content

| Name | XHTML | Meaning | Word | Code | Inside | What it is |
|---|---|---|---|---|---|---|
| text | `p.text` |  | `Text` |  |  | An indented body paragraph. |
| text-first | `p.text-first` |  | `Text First` |  |  | The first paragraph after a heading or a block, set full out. |
| text-break | `p.text-break` |  | `Text Break` |  |  | A full-out paragraph after a space break. |
| block | `p.block` |  | `Block` |  |  | An indented block. |
| quote | `blockquote` |  | `Quote` | `<quote>` |  | A block quotation of one or more paragraphs, opened and closed in the manuscript. |
| block-quote | `p.block-quote` |  | `Block Quote` |  |  | A paragraph of a block quotation. |
| block-equation | `p.block-equation` |  | `Block Equation` |  |  | A display equation: a MathML math element, display block. |
| poetry-title | `p.poetry-title` |  | `Poetry Title` |  |  | The title of a poem. |
| poetry-1 | `p.poetry-1` |  | `Poetry 1` |  |  | A line of verse. |
| poetry-1-break | `p.poetry-1-break` |  | `Poetry 1 Break` |  |  | The first line of a stanza. |
| poetry-2 | `p.poetry-2` |  | `Poetry 2` |  |  | An indented line of verse. |
| poetry-2-break | `p.poetry-2-break` |  | `Poetry 2 Break` |  |  | The first indented line of a stanza. |
| poetry-credits | `p.poetry-credits` | `credits` / `doc-credits` | `Poetry Credits` |  |  | The source of a poem. |
| dialogue-title | `p.dialogue-title` |  | `Dialogue Title` |  |  | The title of a dialogue. |
| dialogue-1 | `p.dialogue-1` |  | `Dialogue 1` |  |  | A speech. |
| dialogue-2 | `p.dialogue-2` |  | `Dialogue 2` |  |  | An indented speech. |
| dialogue-break | `p.dialogue-break` |  | `Dialogue Break` |  |  | A speech after a break. |
| signature | `p.signature` |  | `Signature` |  |  | A signature at the end of a section, lines by br. |
| source | `p.source` | `credits` / `doc-credits` | `Source` |  |  | A source line. |
| columns | `div.columns` |  | `Columns` | `<columns>` |  | A multi-column block, such as addresses on a copyright page. |
| column | `div.column` |  | `Column` | `<column>` | `columns` | One column of a multi-column block. |
| list-number | `ol.list-number` |  | `List Number` |  |  | A numbered list. |
| list-number-sub | `ol.list-number-sub` |  | `List Number Sub` |  |  | A numbered list nested once. |
| list-number-sub-sub | `ol.list-number-sub-sub` |  | `List Number Sub Sub` |  |  | A numbered list nested twice. |
| list-alpha-upper | `ol.list-alpha-upper` |  | `List Alpha Upper` |  |  | A list lettered A, B, C. |
| list-alpha-upper-sub | `ol.list-alpha-upper-sub` |  | `List Alpha Upper Sub` |  |  | An upper-alpha list nested once. |
| list-alpha-upper-sub-sub | `ol.list-alpha-upper-sub-sub` |  | `List Alpha Upper Sub Sub` |  |  | An upper-alpha list nested twice. |
| list-alpha-lower | `ol.list-alpha-lower` |  | `List Alpha Lower` |  |  | A list lettered a, b, c. |
| list-alpha-lower-sub | `ol.list-alpha-lower-sub` |  | `List Alpha Lower Sub` |  |  | A lower-alpha list nested once. |
| list-alpha-lower-sub-sub | `ol.list-alpha-lower-sub-sub` |  | `List Alpha Lower Sub Sub` |  |  | A lower-alpha list nested twice. |
| list-roman-upper | `ol.list-roman-upper` |  | `List Roman Upper` |  |  | A list numbered I, II, III. |
| list-roman-upper-sub | `ol.list-roman-upper-sub` |  | `List Roman Upper Sub` |  |  | An upper-roman list nested once. |
| list-roman-upper-sub-sub | `ol.list-roman-upper-sub-sub` |  | `List Roman Upper Sub Sub` |  |  | An upper-roman list nested twice. |
| list-roman-lower | `ol.list-roman-lower` |  | `List Roman Lower` |  |  | A list numbered i, ii, iii. |
| list-roman-lower-sub | `ol.list-roman-lower-sub` |  | `List Roman Lower Sub` |  |  | A lower-roman list nested once. |
| list-roman-lower-sub-sub | `ol.list-roman-lower-sub-sub` |  | `List Roman Lower Sub Sub` |  |  | A lower-roman list nested twice. |
| list-legal | `ol.list-legal` |  | `List Legal` |  |  | A list numbered 1, 1.1, 1.1.1. |
| list-legal-sub | `ol.list-legal-sub` |  | `List Legal Sub` |  |  | A legal list nested once. |
| list-legal-sub-sub | `ol.list-legal-sub-sub` |  | `List Legal Sub Sub` |  |  | A legal list nested twice. |
| list-unnumbered | `ol.list-unnumbered` |  | `List Unnumbered` |  |  | An ordered list whose numbers are not shown. |
| list-unnumbered-sub | `ol.list-unnumbered-sub` |  | `List Unnumbered Sub` |  |  | An unnumbered list nested once. |
| list-unnumbered-sub-sub | `ol.list-unnumbered-sub-sub` |  | `List Unnumbered Sub Sub` |  |  | An unnumbered list nested twice. |
| list | `ul.list` |  | `List` |  |  | An unordered list with no marker. |
| list-sub | `ul.list-sub` |  | `List Sub` |  |  | An unmarked list nested once. |
| list-sub-sub | `ul.list-sub-sub` |  | `List Sub Sub` |  |  | An unmarked list nested twice. |
| list-bullet | `ul.list-bullet` |  | `List Bullet` |  |  | A bulleted list. |
| list-bullet-sub | `ul.list-bullet-sub` |  | `List Bullet Sub` |  |  | A bulleted list nested once. |
| list-bullet-sub-sub | `ul.list-bullet-sub-sub` |  | `List Bullet Sub Sub` |  |  | A bulleted list nested twice. |
| list-dash | `ul.list-dash` |  | `List Dash` |  |  | A list marked with dashes. |
| list-dash-sub | `ul.list-dash-sub` |  | `List Dash Sub` |  |  | A dashed list nested once. |
| list-dash-sub-sub | `ul.list-dash-sub-sub` |  | `List Dash Sub Sub` |  |  | A dashed list nested twice. |
| list-tick | `ul.list-tick` |  | `List Tick` |  |  | A list marked with ticks. |
| list-tick-sub | `ul.list-tick-sub` |  | `List Tick Sub` |  |  | A ticked list nested once. |
| list-tick-sub-sub | `ul.list-tick-sub-sub` |  | `List Tick Sub Sub` |  |  | A ticked list nested twice. |
| list-legal-number | `span.list-legal-number` |  | generated |  |  | A hand-set legal number, emitted by a renderer for a target without CSS counters. Generated, never typed. |
| list-definition | `dl.list-definition` |  | `List Definition` |  |  | A stacked term list. |
| list-term | `dl.list-term` |  | `List Term` |  |  | A two-column term list. |
| figure | `figure.figure` |  | `Figure Caption` |  |  | A figure: one image and its caption; never a table. |
| figure-media | `p.media` |  | `Figure Media` |  |  | The paragraph that holds the figure's image. |
| figure-credits | `p.credits` | `credits` / `doc-credits` | `Figure Credits` |  |  | The credit line of a figure. |
| figure-note | `p.note` |  | `Figure Note` |  |  | A note under a figure. |
| figure-alt | `p.alt` |  | `Figure Alt` |  |  | The alternative text, as typed in the manuscript; the converter moves it to the image's alt. |
| long-description | `details` |  | `Figure Alt Long` |  |  | A figure's long description, immediately after the figure, which points at it with aria-details. |
| table-figure | `figure.table` |  | `Table Caption` |  |  | A table with its caption. |
| table-credits | `p.credits` | `credits` / `doc-credits` | `Table Credits` |  |  | The credit line of a table. |
| table-note | `p.note` |  | `Table Note` |  |  | A note under a table. |
| table-head | `p.head` |  | `Table Head` |  |  | A paragraph in a header cell. |
| table-subhead | `p.subhead` |  | `Table Subhead` |  |  | A subheading paragraph in a cell. |
| table-text | `p.text` |  | `Table Text` |  |  | A paragraph in a data cell. |
| table-skip | `p.table-skip` |  | generated |  |  | The skip link before a table, to an id after it. Generated. |
| table-wrapper | `div.table` |  | generated |  |  | The scrollable wrapper around a data table, focusable so it scrolls from the keyboard. |
| table | `table` | `table` | `Table` |  | `table-wrapper` | A data table, in its wrapper; thead and tbody as row groups; header cells scoped. |
| header-cell | `th` |  | generated |  |  | A header cell, scoped by the algorithm: colgroup, rowgroup, row or col. |
| data-cell | `td` |  | generated |  |  | A data cell. |

## Audio and video

| Name | XHTML | Meaning | Word | Code | Inside | What it is |
|---|---|---|---|---|---|---|
| audio | `audio` |  | generated |  |  | A sound recording with the reading system's controls; its transcript follows it, named by aria-details, and the list of audio links it. |
| video | `video` |  | generated |  |  | A video with the reading system's controls, a poster and captions; its transcript follows it, named by aria-details, and the list of video links it. |
| media-track | `track` |  | generated |  |  | A video's timed text track: WebVTT, kind captions, with srclang and label. |
| transcript | `details.transcript` |  | generated |  |  | The transcript of an audio or video item, immediately after it, which names it with aria-details; its summary says what it transcribes. |

## Inline content

| Name | XHTML | Meaning | Word | Code | Inside | What it is |
|---|---|---|---|---|---|---|
| emphasis | `i` |  | `Emphasis` |  |  | Emphasis (italic). |
| strong | `b` |  | `Strong` |  |  | Strong (bold). |
| superscript | `sup` |  | `Superscript` |  |  | Superscript. |
| subscript | `sub` |  | `Subscript` |  |  | Subscript. |
| citation | `cite` |  | `Citation` |  |  | The title of a cited work. |
| small-caps | `span.small-caps` |  | `Small Caps` |  |  | Small capitals. |
| url | `span.url` |  | `URL` |  |  | An external URL's text, inside its link, so a long URL can break. |
| url-no-link | `span.url-no-link` |  | `URL No Link` |  |  | A URL left unlinked. |
| note-ref | `span.note-reference` |  | `Note Reference` |  |  | The in-text note reference, holding the link to the note. |
| equation-inline | `span.equation-inline` |  | `Equation Inline` |  |  | An inline equation: a MathML math element, display inline. |
| default | `span.default` |  | generated |  |  | A plain run inside a styled item. |
| language | `span.lang` |  | `Lang` |  |  | A run in another language than its surroundings. |
| right-to-left | `span.rtl` |  | `RTL` |  |  | A right-to-left run, followed by a left-to-right mark where needed. |
| link | `a` |  | generated |  |  | A link; internal links are fragment-only within a file and resolve. No class: a link's look is its context's. |
| image-inline | `img.image-inline` |  | generated |  |  | An image in the line of text. |
| image-left | `img.image-left` |  | generated |  |  | An image floated left. |
| image-right | `img.image-right` |  | generated |  |  | An image floated right. |
| image | `img` |  | generated |  |  | An image: alt always; empty alt only when presentational; no title. |
| equation | `m:math` |  | generated |  |  | An equation in MathML, display block or inline, with alttext; the source of every rendering. |

## The reference scheme

| Name | XHTML | Meaning | Word | Code | Inside | What it is |
|---|---|---|---|---|---|---|
| milestone | `bps:milestone` |  | generated |  |  | An empty marker where a numbered unit starts or ends, anywhere in flow content: its canonical address as ref, its role start, end or number-only. |
| reference-unit | `bps:unit` |  | generated | `<reference-unit>` |  | A container for a numbered unit that never crosses structure; equivalent to a start and end milestone pair. |
| reference | `bps:ref` |  | generated |  |  | A reference-addressed link: a range or list of addresses in one scheme, resolved per text and edition at build. |

## Code

| Name | XHTML | Meaning | Word | Code | Inside | What it is |
|---|---|---|---|---|---|---|
| code-listing | `pre.code-listing` |  | `Code Listing` |  |  | Program text or markup, set as it is written, line for line; its language in data-language. |
| listing | `figure.listing` |  | `Listing Caption` |  |  | A numbered, captioned code listing: one code listing and its caption, listed with the figures. |
| code-inline | `code` |  | `Code` |  |  | Code in the running text: a value, an expression, a command. |
| code-name | `code.code-name` |  | `Code Name` |  |  | The name of an element, attribute, class, field, check or style, in the running text. |
| code-path | `code.code-path` |  | `Code Path` |  |  | A file or directory path, in the running text. |

## Terms and excerpts

| Name | XHTML | Meaning | Word | Code | Inside | What it is |
|---|---|---|---|---|---|---|
| term | `dfn` |  | `Term` |  |  | The defining instance of a term, linked to its glossary entry where the glossary has one. |
| specification-excerpt | `blockquote.specification` |  | `Specification Excerpt` | `<specification-excerpt>` |  | Words quoted from a public specification, with its address in cite and a closing source paragraph naming it. |
| specification-text | `p.text` |  | `Specification Text` |  |  | A paragraph of a specification excerpt. |

