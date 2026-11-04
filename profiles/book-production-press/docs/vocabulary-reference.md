<!-- Generated from book-production-press 0.2.0 by `pubstandard docs vocabulary`; the profile is the source, and the next release regenerates this file. -->

# Vocabulary reference

The parts of a book that `book-production-press 0.2.0` names: what each means, how it is carried in XHTML, and the style an editor or typesetter uses for it. For vendors, editors and the course; the schema pages (`schema/`) have the detail.

## The frame

| Name | What it is | XHTML | Style |
|---|---|---|---|
| subtitle | A section subtitle, inside the section's header. | `p.subtitle` | `Subtitle` |
| authors | One author line of a section or the title page. | `p.authors` | `Authors` |
| label | The generated word of a title or caption: Chapter, Figure, Table. Generated, never typed. | `span.label` | generated |
| ordinal | The generated number of a title or caption. Generated, never typed. | `span.ordinal` | generated |
| number | The label and ordinal together, inside a title. | `span.number` | generated |
| title-proper | The title proper inside a numbered title, beside its number. | `span.title` | generated |
| pagebreak | The print page marker, empty, labelled with the bare folio. Produced by the return path, never typed. | `span.pagebreak` | generated |
| anchor | A link target with no content: a Word bookmark, an InDesign hyperlink destination. | `span.anchor` | generated |

## Front matter

| Name | What it is | XHTML | Style |
|---|---|---|---|
| cover | The cover document, first in the spine and not linear; one image. | `section.cover` | generated |
| cover-image | The cover image, in a paragraph of the cover document. | `img.cover` | generated |
| half-title | The half-title page. | `section.half-title` | `Half Title` |
| series-page | The list of the series the book belongs to; precedes the title page. | `section.series-page` | `Series Page Title` |
| title-page | The title page: title, subtitle, edition, authors, publisher. | `section.title-page` | `Title Page Title` |
| title-page-edition | The edition line of the title page. | `p.edition` | `Title Page Edition` |
| title-page-publisher | The publisher line of the title page. | `p.publisher` | `Title Page Publisher` |
| copyright | The copyright page; front or back by the house's choice. | `section.copyright` | `Copyright Title` |
| copyright-text | A paragraph of the copyright page. | `p.text` | `Copyright Text` |
| copyright-head | A run-in head on the copyright page. | `p.head` | `Copyright Head` |
| copyright-break | A copyright paragraph after a space break, full out. | `p.break` | `Copyright Break` |
| notice | The publisher's notice, within the copyright page. | `section.notice` | `Copyright Notice` |
| cip | The cataloguing-in-publication data, within the copyright page. | `section.cip` | `Copyright CIP` |
| colophon | The colophon, within the copyright page. | `section.colophon` | `Copyright Colophon` |
| dedication | The dedication; follows the title page. | `section.dedication` | `Dedication Text` |
| epigraph | A book epigraph. | `section.epigraph` | `Epigraph Text` |
| epigraph-credits | The source of an epigraph. | `p.credits` | `Epigraph Credits` |
| endorsements | The praise page. | `section.endorsements` | `Endorsements Title` |
| endorsement-text | One endorsement. | `p.text` | `Endorsements Text` |
| endorsement-credits | Who gave an endorsement. | `p.credits` | `Endorsements Credits` |
| foreword | A foreword. | `section.foreword` | `Foreword Title` |
| preface | A preface. | `section.preface` | `Preface Title` |
| acknowledgements | The acknowledgements. | `section.acknowledgements` | `Acknowledgements Title` |
| introduction | An introduction. | `section.introduction` | `Introduction Title` |
| prologue | A prologue. | `section.prologue` | `Prologue Title` |
| contributors | Notes on the contributors. | `section.contributors` | `Contributors Title` |
| about-the-author | About the author. | `section.about-the-author` | `About the Author Title` |
| abbreviations | A list of abbreviations as a term list. | `section.abbreviations` | `Abbreviations Title` |
| chronology | A chronology. | `section.chronology` | `Chronology Title` |
| front-matter | Any other front matter. | `section.front-matter` | `Front Matter Title` |
| toc | The contents. | `nav.toc` | `TOC Title` |
| toc-list | The ordered list of contents items. | `ol.list` | `TOC List` |
| toc-level-1 | A first-level contents item. | `li.level-1` | `TOC Level 1` |
| toc-level-2 | A second-level contents item. | `li.level-2` | `TOC Level 2` |
| toc-part | A part in the contents. | `li.part` | `TOC Part` |
| toc-front | A front-matter item in the contents. | `li.front` | `TOC Front` |
| toc-back | A back-matter item in the contents. | `li.back` | `TOC Back` |
| toc-authors | A chapter's authors, inside a contents item. | `span.authors` | `TOC Authors` |
| loi | The list of illustrations, required when numbered figures exist. | `nav.loi` | `LOI Title` |
| lot | The list of tables, required when numbered tables exist. | `nav.lot` | `LOT Title` |
| loa | The list of audio. | `nav.loa` | `LOA Title` |
| lov | The list of video. | `nav.lov` | `LOV Title` |

## Body sections

| Name | What it is | XHTML | Style |
|---|---|---|---|
| part | A part. In the base, parts and chapters stand side by side at the top level and the nav nests chapters under parts (flat hierarchy). | `section.part` | `Part Title` |
| part-number | The number line of a part opener. | `p.number` | `Part Number` |
| part-toc | A part's own contents list, inside its header. | `nav.part-toc` | `Part TOC Title` |
| chapter | A chapter; a numbered chapter's title carries the number group. | `section.chapter` | `Chapter Title` |
| chapter-number | The number line of a chapter opener. | `p.number` | `Chapter Number` |
| conclusion | A conclusion. | `section.conclusion` | `Conclusion Title` |
| epilogue | An epilogue. | `section.epilogue` | `Epilogue Title` |
| afterword | An afterword. | `section.afterword` | `Afterword Title` |
| section-a | An interior section at the first level below a chapter; its heading element is its depth. | `section.section` | `Head A` |
| section-b | An interior section at the second level. | `section.section` | `Head B` |
| section-c | An interior section at the third level; its heading is not wholly italic. | `section.section` | `Head C` |
| section-d | An interior section at the fourth level. | `section.section` | `Head D` |
| chapter-endnotes | A chapter's own notes, at its end. | `section.chapter-endnotes` | `Chapter Endnotes Title` |
| chapter-references | A chapter's references. | `section.chapter-references` | `Chapter References Title` |
| questions | Questions for review at the end of a chapter. | `section.questions` | `Questions Title` |
| review | A chapter review. | `section.review` | `Review Title` |
| summary | A chapter summary. | `section.summary` | `Summary Title` |
| further-reading | Further reading for a chapter. | `section.further-reading` | `Further Reading Title` |

## Back matter

| Name | What it is | XHTML | Style |
|---|---|---|---|
| appendix | An appendix. | `section.appendix` | `Appendix Title` |
| appendix-number | The number line of an appendix. | `p.number` | `Appendix Number` |
| endnotes | The collected notes. | `section.endnotes` | `Endnotes Title` |
| endnote-list | The ordered list of endnotes. | `ol.list` | `Endnotes List` |
| endnote | One endnote, generated from a Word endnote; its first link is a backlink. No role: DPUB-ARIA 1.1 deprecates doc-endnote, and the list's section carries doc-endnotes. | `li.endnote` | generated |
| endnote-text | The text of an endnote. | `p.text` | `Endnote Text` |
| glossary | The glossary. | `section.glossary` | `Glossary Title` |
| glossary-term | A glossary term. | `dt.term` | `Glossary Term` |
| glossary-definition | A glossary term's definition. | `dd.definition` | `Glossary Definition` |
| bibliography | Works cited. | `section.bibliography` | `Bibliography Title` |
| bibliography-entry | One work cited. | `p.entry` | `Bibliography Entry` |
| answers | Answers to the questions, linked to them both ways. | `section.answers` | `Answers Title` |
| answer-text | An answer. | `p.text` | `Answers Text` |
| index | The index. | `section.index` | `Index Title` |
| index-group | One letter of the index, labelled. | `section.index-group` | `Index Letter` |
| index-list | A list of index entries at one level. | `ul.list` | `Index List` |
| index-entry-1 | A main index entry. | `li.entry-1` | `Index Entry 1` |
| index-entry-2 | A subentry. | `li.entry-2` | `Index Entry 2` |
| index-entry-3 | A sub-subentry. | `li.entry-3` | `Index Entry 3` |
| index-entry-4 | A fourth-level entry. | `li.entry-4` | `Index Entry 4` |
| back-matter | Any other back matter. | `section.back-matter` | `Back Matter Title` |

## Boxed matter

| Name | What it is | XHTML | Style |
|---|---|---|---|
| box | Boxed matter set apart from the running text; labelled uniquely by the generator; heading levels inside continue by default. | `aside.box` | `Box Title` |
| box-text | A paragraph in a box. | `p.text` | `Box Text` |
| box-text-first | The first paragraph in a box, or after a heading in one. | `p.text-first` | `Box Text First` |
| box-list | A bulleted list in a box. | `ul.list` | `Box List` |
| tip | A tip. | `aside.tip` | `Tip Title` |
| tip-text | A paragraph in a tip. | `p.text` | `Tip Text` |
| notice-box | An advisory notice set apart from the text. Its role is note: ARIA in HTML allows no doc-notice on an aside. | `aside.notice` | `Notice Title` |
| notice-text | A paragraph in a notice. | `p.text` | `Notice Text` |
| warning | A warning. | `aside.warning` | `Warning Title` |
| warning-text | A paragraph in a warning. | `p.text` | `Warning Text` |
| learning-objectives | What a reader will be able to do after the chapter. | `aside.learning-objectives` | `Learning Objectives Title` |
| learning-outcomes | The outcomes a chapter assesses. | `aside.learning-outcomes` | `Learning Outcomes Title` |
| practice | A practice exercise. | `aside.practice` | `Practice Title` |
| case-study | A case study (the Structural Semantics Vocabulary's term). | `aside.case-study` | `Case Study Title` |
| footnote | A note placed at the foot of the page in print and at the end of the section in EPUB. | `aside.footnote` | `Footnote Text` |
| pullquote | A pull quote, repeating text from the page. | `aside.pullquote` | `Pull Quote` |
| conformance | What conformance to the standard requires, as numbered statements, each a unit of the house's reference scheme. | `aside.conformance` | `Conformance Title` |
| conformance-text | A paragraph of a conformance statement. | `p.text` | `Conformance Text` |
| advanced | A passage a first reading may skip, marked in the margin in print and by its label in the EPUB. | `aside.advanced` | `Advanced Title` |
| advanced-text | A paragraph of a passage a first reading may skip. | `p.text` | `Advanced Text` |
| specimen | A vocabulary entry shown in use, in the reference part; it holds whatever flow the entry it shows may sit in. | `aside.specimen` | `Specimen Title` |

## Block content

| Name | What it is | XHTML | Style |
|---|---|---|---|
| text | An indented body paragraph. | `p.text` | `Text` |
| text-first | The first paragraph after a heading or a block, set full out. | `p.text-first` | `Text First` |
| text-break | A full-out paragraph after a space break. | `p.text-break` | `Text Break` |
| block | An indented block. | `p.block` | `Block` |
| quote | A block quotation of one or more paragraphs, opened and closed in the manuscript. | `blockquote` | `Quote` |
| block-quote | A paragraph of a block quotation. | `p.block-quote` | `Block Quote` |
| block-equation | A display equation: a MathML math element, display block. | `p.block-equation` | `Block Equation` |
| poetry-title | The title of a poem. | `p.poetry-title` | `Poetry Title` |
| poetry-1 | A line of verse. | `p.poetry-1` | `Poetry 1` |
| poetry-1-break | The first line of a stanza. | `p.poetry-1-break` | `Poetry 1 Break` |
| poetry-2 | An indented line of verse. | `p.poetry-2` | `Poetry 2` |
| poetry-2-break | The first indented line of a stanza. | `p.poetry-2-break` | `Poetry 2 Break` |
| poetry-credits | The source of a poem. | `p.poetry-credits` | `Poetry Credits` |
| dialogue-title | The title of a dialogue. | `p.dialogue-title` | `Dialogue Title` |
| dialogue-1 | A speech. | `p.dialogue-1` | `Dialogue 1` |
| dialogue-2 | An indented speech. | `p.dialogue-2` | `Dialogue 2` |
| dialogue-break | A speech after a break. | `p.dialogue-break` | `Dialogue Break` |
| signature | A signature at the end of a section, lines by br. | `p.signature` | `Signature` |
| source | A source line. | `p.source` | `Source` |
| columns | A multi-column block, such as addresses on a copyright page. | `div.columns` | `Columns` |
| column | One column of a multi-column block. | `div.column` | `Column` |
| list-number | A numbered list. | `ol.list-number` | `List Number` |
| list-number-sub | A numbered list nested once. | `ol.list-number-sub` | `List Number Sub` |
| list-number-sub-sub | A numbered list nested twice. | `ol.list-number-sub-sub` | `List Number Sub Sub` |
| list-alpha-upper | A list lettered A, B, C. | `ol.list-alpha-upper` | `List Alpha Upper` |
| list-alpha-upper-sub | An upper-alpha list nested once. | `ol.list-alpha-upper-sub` | `List Alpha Upper Sub` |
| list-alpha-upper-sub-sub | An upper-alpha list nested twice. | `ol.list-alpha-upper-sub-sub` | `List Alpha Upper Sub Sub` |
| list-alpha-lower | A list lettered a, b, c. | `ol.list-alpha-lower` | `List Alpha Lower` |
| list-alpha-lower-sub | A lower-alpha list nested once. | `ol.list-alpha-lower-sub` | `List Alpha Lower Sub` |
| list-alpha-lower-sub-sub | A lower-alpha list nested twice. | `ol.list-alpha-lower-sub-sub` | `List Alpha Lower Sub Sub` |
| list-roman-upper | A list numbered I, II, III. | `ol.list-roman-upper` | `List Roman Upper` |
| list-roman-upper-sub | An upper-roman list nested once. | `ol.list-roman-upper-sub` | `List Roman Upper Sub` |
| list-roman-upper-sub-sub | An upper-roman list nested twice. | `ol.list-roman-upper-sub-sub` | `List Roman Upper Sub Sub` |
| list-roman-lower | A list numbered i, ii, iii. | `ol.list-roman-lower` | `List Roman Lower` |
| list-roman-lower-sub | A lower-roman list nested once. | `ol.list-roman-lower-sub` | `List Roman Lower Sub` |
| list-roman-lower-sub-sub | A lower-roman list nested twice. | `ol.list-roman-lower-sub-sub` | `List Roman Lower Sub Sub` |
| list-legal | A list numbered 1, 1.1, 1.1.1. | `ol.list-legal` | `List Legal` |
| list-legal-sub | A legal list nested once. | `ol.list-legal-sub` | `List Legal Sub` |
| list-legal-sub-sub | A legal list nested twice. | `ol.list-legal-sub-sub` | `List Legal Sub Sub` |
| list-unnumbered | An ordered list whose numbers are not shown. | `ol.list-unnumbered` | `List Unnumbered` |
| list-unnumbered-sub | An unnumbered list nested once. | `ol.list-unnumbered-sub` | `List Unnumbered Sub` |
| list-unnumbered-sub-sub | An unnumbered list nested twice. | `ol.list-unnumbered-sub-sub` | `List Unnumbered Sub Sub` |
| list | An unordered list with no marker. | `ul.list` | `List` |
| list-sub | An unmarked list nested once. | `ul.list-sub` | `List Sub` |
| list-sub-sub | An unmarked list nested twice. | `ul.list-sub-sub` | `List Sub Sub` |
| list-bullet | A bulleted list. | `ul.list-bullet` | `List Bullet` |
| list-bullet-sub | A bulleted list nested once. | `ul.list-bullet-sub` | `List Bullet Sub` |
| list-bullet-sub-sub | A bulleted list nested twice. | `ul.list-bullet-sub-sub` | `List Bullet Sub Sub` |
| list-dash | A list marked with dashes. | `ul.list-dash` | `List Dash` |
| list-dash-sub | A dashed list nested once. | `ul.list-dash-sub` | `List Dash Sub` |
| list-dash-sub-sub | A dashed list nested twice. | `ul.list-dash-sub-sub` | `List Dash Sub Sub` |
| list-tick | A list marked with ticks. | `ul.list-tick` | `List Tick` |
| list-tick-sub | A ticked list nested once. | `ul.list-tick-sub` | `List Tick Sub` |
| list-tick-sub-sub | A ticked list nested twice. | `ul.list-tick-sub-sub` | `List Tick Sub Sub` |
| list-legal-number | A hand-set legal number, emitted by a renderer for a target without CSS counters. Generated, never typed. | `span.list-legal-number` | generated |
| list-definition | A stacked term list. | `dl.list-definition` | `List Definition` |
| list-term | A two-column term list. | `dl.list-term` | `List Term` |
| figure | A figure: one image and its caption; never a table. | `figure.figure` | `Figure Caption` |
| figure-media | The paragraph that holds the figure's image. | `p.media` | `Figure Media` |
| figure-credits | The credit line of a figure. | `p.credits` | `Figure Credits` |
| figure-note | A note under a figure. | `p.note` | `Figure Note` |
| figure-alt | The alternative text, as typed in the manuscript; the converter moves it to the image's alt. | `p.alt` | `Figure Alt` |
| long-description | A figure's long description, immediately after the figure, which points at it with aria-details. | `details` | `Figure Alt Long` |
| table-figure | A table with its caption. | `figure.table` | `Table Caption` |
| table-credits | The credit line of a table. | `p.credits` | `Table Credits` |
| table-note | A note under a table. | `p.note` | `Table Note` |
| table-head | A paragraph in a header cell. | `p.head` | `Table Head` |
| table-subhead | A subheading paragraph in a cell. | `p.subhead` | `Table Subhead` |
| table-text | A paragraph in a data cell. | `p.text` | `Table Text` |
| table-skip | The skip link before a table, to an id after it. Generated. | `p.table-skip` | generated |
| table-wrapper | The scrollable wrapper around a data table, focusable so it scrolls from the keyboard. | `div.table` | generated |
| table | A data table, in its wrapper; thead and tbody as row groups; header cells scoped. | `table` | `Table` |
| header-cell | A header cell, scoped by the algorithm: colgroup, rowgroup, row or col. | `th` | generated |
| data-cell | A data cell. | `td` | generated |

## Audio and video

| Name | What it is | XHTML | Style |
|---|---|---|---|
| audio | A sound recording with the reading system's controls; its transcript follows it, named by aria-details, and the list of audio links it. | `audio` | generated |
| video | A video with the reading system's controls, a poster and captions; its transcript follows it, named by aria-details, and the list of video links it. | `video` | generated |
| media-track | A video's timed text track: WebVTT, kind captions, with srclang and label. | `track` | generated |
| transcript | The transcript of an audio or video item, immediately after it, which names it with aria-details; its summary says what it transcribes. | `details.transcript` | generated |

## Inline content

| Name | What it is | XHTML | Style |
|---|---|---|---|
| emphasis | Emphasis (italic). | `i` | `Emphasis` |
| strong | Strong (bold). | `b` | `Strong` |
| superscript | Superscript. | `sup` | `Superscript` |
| subscript | Subscript. | `sub` | `Subscript` |
| citation | The title of a cited work. | `cite` | `Citation` |
| small-caps | Small capitals. | `span.small-caps` | `Small Caps` |
| url | An external URL's text, inside its link, so a long URL can break. | `span.url` | `URL` |
| url-no-link | A URL left unlinked. | `span.url-no-link` | `URL No Link` |
| note-ref | The in-text note reference, holding the link to the note. | `span.note-reference` | `Note Reference` |
| equation-inline | An inline equation: a MathML math element, display inline. | `span.equation-inline` | `Equation Inline` |
| default | A plain run inside a styled item. | `span.default` | generated |
| language | A run in another language than its surroundings. | `span.lang` | `Lang` |
| right-to-left | A right-to-left run, followed by a left-to-right mark where needed. | `span.rtl` | `RTL` |
| link | A link; internal links are fragment-only within a file and resolve. No class: a link's look is its context's. | `a` | generated |
| image-inline | An image in the line of text. | `img.image-inline` | generated |
| image-left | An image floated left. | `img.image-left` | generated |
| image-right | An image floated right. | `img.image-right` | generated |
| image | An image: alt always; empty alt only when presentational; no title. | `img` | generated |
| equation | An equation in MathML, display block or inline, with alttext; the source of every rendering (D32). | `m:math` | generated |

## The reference scheme

| Name | What it is | XHTML | Style |
|---|---|---|---|
| milestone | An empty marker where a numbered unit starts or ends, anywhere in flow content: its canonical address as ref, its role start, end or number-only. | `bps:milestone` | generated |
| reference-unit | A container for a numbered unit that never crosses structure; equivalent to a start and end milestone pair. | `bps:unit` | generated |
| reference | A reference-addressed link: a range or list of addresses in one scheme, resolved per text and edition at build. | `bps:ref` | generated |

## Code

| Name | What it is | XHTML | Style |
|---|---|---|---|
| code-listing | Program text or markup, set as it is written, line for line; its language in data-language. | `pre.code-listing` | `Code Listing` |
| listing | A numbered, captioned code listing: one code listing and its caption, listed with the figures. | `figure.listing` | `Listing Caption` |
| code-inline | Code in the running text: a value, an expression, a command. | `code` | `Code` |
| code-name | The name of an element, attribute, class, field, check or style, in the running text. | `code.code-name` | `Code Name` |
| code-path | A file or directory path, in the running text. | `code.code-path` | `Code Path` |

## Terms and excerpts

| Name | What it is | XHTML | Style |
|---|---|---|---|
| term | The defining instance of a term, linked to its glossary entry where the glossary has one. | `dfn` | `Term` |
| specification-excerpt | Words quoted from a public specification, with its address in cite and a closing source paragraph naming it. | `blockquote.specification` | `Specification Excerpt` |
| specification-text | A paragraph of a specification excerpt. | `p.text` | `Specification Text` |

