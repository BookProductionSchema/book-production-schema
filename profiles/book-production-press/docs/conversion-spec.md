<!-- Generated from book-production-press 0.2.0 by `pubstandard docs conversion`; the profile is the source, and the next release regenerates this file. -->

# Conversion specification: Word to the canonical XML

What a converter must produce from a Word manuscript under `book-production-press 0.2.0`, in a form a vendor's engineers can implement from. The output is XHTML in the base grammar (`grammar/base.rnc`) with the `bps:` extensions; every style and code below maps to exactly one element and class, and nothing in a manuscript is dropped without a finding.

## 1. Sections

A section is opened in a manuscript by any of three marks, and the converter recognises all three in any document, in this order of precedence:

1. **A section code**, in its own paragraph of the `Section` style: `<name>` opens, `</name>` closes, the name being the entry's. An unnested section is closed by the next code of its own level; a nested one is closed explicitly; an end code carries no attributes. Text after the name is the section's number or label (`<chapter 1>`, `<box Tip>`).
2. **A composed section style**: the paragraph style that opens the section, below; the paragraph becomes the section's heading, whose element is its depth.
3. **Word's own structure**, in a manuscript nobody styled: section breaks and the outline levels of headings.

| Code | Opening style | Produces | Attributes | Inside |
|---|---|---|---|---|
| `<cover>` | (generated) | `section.cover` | `id`, `aria-labelledby` | anywhere sections may be |
| `<half-title>` | `Half Title` | `section.half-title`, heading `h*.half-title` | `epub:type="halftitlepage"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<series-page>` | `Series Page Title` | `section.series-page`, heading `h*.title` | `epub:type="seriespage"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<title-page>` | `Title Page Title` | `section.title-page`, heading `h*.title` | `epub:type="titlepage"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<copyright>` | `Copyright Title` | `section.copyright`, heading `h*.title` | `epub:type="copyright-page"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<notice>` | `Copyright Notice` | `section.notice`, heading `h*.notice` | `epub:type="notice"`, `role="doc-notice"`, `id`, `aria-labelledby` | `copyright` |
| `<cip>` | `Copyright CIP` | `section.cip`, heading `h*.cip` | `id`, `aria-labelledby` | `copyright` |
| `<colophon>` | `Copyright Colophon` | `section.colophon`, heading `h*.colophon` | `epub:type="colophon"`, `role="doc-colophon"`, `id`, `aria-labelledby` | `copyright` |
| `<dedication>` | `Dedication Text` | `section.dedication`, heading `h*.text` | `epub:type="dedication"`, `role="doc-dedication"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<epigraph>` | `Epigraph Text` | `section.epigraph`, heading `h*.text` | `epub:type="epigraph"`, `role="doc-epigraph"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<endorsements>` | `Endorsements Title` | `section.endorsements`, heading `h*.title` | `epub:type="frontmatter"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<foreword>` | `Foreword Title` | `section.foreword`, heading `h*.title` | `epub:type="foreword"`, `role="doc-foreword"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<preface>` | `Preface Title` | `section.preface`, heading `h*.title` | `epub:type="preface"`, `role="doc-preface"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<acknowledgements>` | `Acknowledgements Title` | `section.acknowledgements`, heading `h*.title` | `epub:type="acknowledgments"`, `role="doc-acknowledgments"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<introduction>` | `Introduction Title` | `section.introduction`, heading `h*.title` | `epub:type="introduction"`, `role="doc-introduction"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<prologue>` | `Prologue Title` | `section.prologue`, heading `h*.title` | `epub:type="prologue"`, `role="doc-prologue"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<contributors>` | `Contributors Title` | `section.contributors`, heading `h*.title` | `epub:type="contributors"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<about-the-author>` | `About the Author Title` | `section.about-the-author`, heading `h*.title` | `epub:type="contributors"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<abbreviations>` | `Abbreviations Title` | `section.abbreviations`, heading `h*.title` | `epub:type="glossary"`, `role="doc-glossary"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<chronology>` | `Chronology Title` | `section.chronology`, heading `h*.title` | `epub:type="frontmatter"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<front-matter>` | `Front Matter Title` | `section.front-matter`, heading `h*.title` | `epub:type="frontmatter"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<toc>` | `TOC Title` | `nav.toc`, heading `h*.title` | `epub:type="toc"`, `role="doc-toc"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<loi>` | `LOI Title` | `nav.loi`, heading `h*.title` | `epub:type="loi"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<lot>` | `LOT Title` | `nav.lot`, heading `h*.title` | `epub:type="lot"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<loa>` | `LOA Title` | `nav.loa`, heading `h*.title` | `epub:type="loa"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<lov>` | `LOV Title` | `nav.lov`, heading `h*.title` | `epub:type="lov"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<part>` | `Part Title` | `section.part`, heading `h*.title` | `epub:type="part"`, `role="doc-part"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<part-toc>` | `Part TOC Title` | `nav.part-toc`, heading `h*.title` | `id`, `aria-labelledby` | `part` |
| `<chapter>` | `Chapter Title` | `section.chapter`, heading `h*.title` | `epub:type="chapter"`, `role="doc-chapter"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<conclusion>` | `Conclusion Title` | `section.conclusion`, heading `h*.title` | `epub:type="conclusion"`, `role="doc-conclusion"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<epilogue>` | `Epilogue Title` | `section.epilogue`, heading `h*.title` | `epub:type="epilogue"`, `role="doc-epilogue"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<afterword>` | `Afterword Title` | `section.afterword`, heading `h*.title` | `epub:type="afterword"`, `role="doc-afterword"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<section-a>` | `Head A` | `section.section`, heading `h*.head-a` | `id`, `aria-labelledby` | anywhere sections may be |
| `<section-b>` | `Head B` | `section.section`, heading `h*.head-b` | `id`, `aria-labelledby` | anywhere sections may be |
| `<section-c>` | `Head C` | `section.section`, heading `h*.head-c` | `id`, `aria-labelledby` | anywhere sections may be |
| `<section-d>` | `Head D` | `section.section`, heading `h*.head-d` | `id`, `aria-labelledby` | anywhere sections may be |
| `<chapter-endnotes>` | `Chapter Endnotes Title` | `section.chapter-endnotes`, heading `h*.title` | `epub:type="endnotes"`, `role="doc-endnotes"`, `id`, `aria-labelledby` | `chapter` |
| `<chapter-references>` | `Chapter References Title` | `section.chapter-references`, heading `h*.title` | `epub:type="bibliography"`, `role="doc-bibliography"`, `id`, `aria-labelledby` | `chapter` |
| `<questions>` | `Questions Title` | `section.questions`, heading `h*.title` | `epub:type="assessments"`, `id`, `aria-labelledby` | `chapter` |
| `<review>` | `Review Title` | `section.review`, heading `h*.title` | `id`, `aria-labelledby` | `chapter` |
| `<summary>` | `Summary Title` | `section.summary`, heading `h*.title` | `id`, `aria-labelledby` | `chapter` |
| `<further-reading>` | `Further Reading Title` | `section.further-reading`, heading `h*.title` | `id`, `aria-labelledby` | `chapter` |
| `<appendix>` | `Appendix Title` | `section.appendix`, heading `h*.title` | `epub:type="appendix"`, `role="doc-appendix"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<endnotes>` | `Endnotes Title` | `section.endnotes`, heading `h*.title` | `epub:type="endnotes"`, `role="doc-endnotes"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<endnote>` | (generated) | `li.endnote` | `epub:type="endnote"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<glossary>` | `Glossary Title` | `section.glossary`, heading `h*.title` | `epub:type="glossary"`, `role="doc-glossary"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<bibliography>` | `Bibliography Title` | `section.bibliography`, heading `h*.title` | `epub:type="bibliography"`, `role="doc-bibliography"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<answers>` | `Answers Title` | `section.answers`, heading `h*.title` | `epub:type="answers"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<index>` | `Index Title` | `section.index`, heading `h*.title` | `epub:type="index"`, `role="doc-index"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<index-group>` | `Index Letter` | `section.index-group`, heading `h*.letter` | `epub:type="index-group"`, `id`, `aria-labelledby` | `index` |
| `<back-matter>` | `Back Matter Title` | `section.back-matter`, heading `h*.title` | `epub:type="backmatter"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<box>` | `Box Title` | `aside.box`, heading `h*.title` | `id`, `aria-labelledby` | anywhere sections may be |
| `<tip>` | `Tip Title` | `aside.tip`, heading `h*.title` | `epub:type="tip"`, `role="doc-tip"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<notice-box>` | `Notice Title` | `aside.notice`, heading `h*.title` | `epub:type="notice"`, `role="note"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<warning>` | `Warning Title` | `aside.warning`, heading `h*.title` | `epub:type="warning"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<learning-objectives>` | `Learning Objectives Title` | `aside.learning-objectives`, heading `h*.title` | `epub:type="learning-objectives"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<learning-outcomes>` | `Learning Outcomes Title` | `aside.learning-outcomes`, heading `h*.title` | `epub:type="learning-outcomes"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<practice>` | `Practice Title` | `aside.practice`, heading `h*.title` | `epub:type="practice"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<case-study>` | `Case Study Title` | `aside.case-study`, heading `h*.title` | `epub:type="case-study"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<footnote>` | `Footnote Text` | `aside.footnote`, heading `h*.text` | `epub:type="footnote"`, `role="doc-footnote"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<pullquote>` | `Pull Quote` | `aside.pullquote`, heading `h*.pull-quote` | `epub:type="pullquote"`, `role="doc-pullquote"`, `id`, `aria-labelledby` | anywhere sections may be |
| `<quote>` | `Quote` | `blockquote`, heading `h*.quote` | `id`, `aria-labelledby` | anywhere sections may be |
| `<columns>` | `Columns` | `div.columns`, heading `h*.columns` | `id`, `aria-labelledby` | anywhere sections may be |
| `<column>` | `Column` | `div.column`, heading `h*.column` | `id`, `aria-labelledby` | `columns` |
| `<reference-unit>` | (generated) | `bps:unit` | `id`, `aria-labelledby` | anywhere sections may be |
| `<specification-excerpt>` | `Specification Excerpt` | `blockquote.specification`, heading `h*.excerpt` | `id`, `aria-labelledby` | anywhere sections may be |
| `<conformance>` | `Conformance Title` | `aside.conformance`, heading `h*.title` | `id`, `aria-labelledby` | anywhere sections may be |
| `<advanced>` | `Advanced Title` | `aside.advanced`, heading `h*.title` | `id`, `aria-labelledby` | anywhere sections may be |
| `<specimen>` | `Specimen Title` | `aside.specimen`, heading `h*.title` | `id`, `aria-labelledby` | anywhere sections may be |

## 2. Paragraph styles

Each paragraph styled with one of these becomes the element and class given, inside the feature's element where it has a feature (a `Box Text` paragraph outside a box is a finding).

| Word style | Produces | Inside | Attributes |
|---|---|---|---|
| `Subtitle` | `p.subtitle` |  | `epub:type="subtitle"`, `role="doc-subtitle"` |
| `Authors` | `p.authors` |  | `epub:type="contributors"` |
| `Title Page Edition` | `p.edition` | `.title-page` |  |
| `Title Page Publisher` | `p.publisher` | `.title-page` |  |
| `Copyright Text` | `p.text` | `.copyright` |  |
| `Copyright Head` | `p.head` | `.copyright` |  |
| `Copyright Break` | `p.break` | `.copyright` |  |
| `Epigraph Credits` | `p.credits` | `.epigraph` | `epub:type="credits"`, `role="doc-credits"` |
| `Endorsements Text` | `p.text` | `.endorsements` |  |
| `Endorsements Credits` | `p.credits` | `.endorsements` | `epub:type="credits"`, `role="doc-credits"` |
| `TOC List` | a `li` of `ol.list` | `.toc` |  |
| `TOC Level 1` | `li.level-1` | `.toc` |  |
| `TOC Level 2` | `li.level-2` | `.toc` |  |
| `TOC Part` | `li.part` | `.toc` |  |
| `TOC Front` | `li.front` | `.toc` |  |
| `TOC Back` | `li.back` | `.toc` |  |
| `Part Number` | `p.number` | `.part` |  |
| `Chapter Number` | `p.number` | `.chapter` |  |
| `Appendix Number` | `p.number` | `.appendix` |  |
| `Endnotes List` | a `li` of `ol.list` | `.endnotes` |  |
| `Endnote Text` | `p.text` | `.endnote` |  |
| `Glossary Term` | `dt.term` | `.glossary` | `role="term"` |
| `Glossary Definition` | `dd.definition` | `.glossary` | `role="definition"` |
| `Bibliography Entry` | `p.entry` | `.bibliography` | `epub:type="biblioentry"` |
| `Answers Text` | `p.text` | `.answers` |  |
| `Index List` | a `li` of `ul.list` | `.index` |  |
| `Index Entry 1` | `li.entry-1` | `.index` | `epub:type="index-entry"` |
| `Index Entry 2` | `li.entry-2` | `.index` | `epub:type="index-entry"` |
| `Index Entry 3` | `li.entry-3` | `.index` | `epub:type="index-entry"` |
| `Index Entry 4` | `li.entry-4` | `.index` | `epub:type="index-entry"` |
| `Box Text` | `p.text` | `.box` |  |
| `Box Text First` | `p.text-first` | `.box` |  |
| `Box List` | a `li` of `ul.list` | `.box` |  |
| `Tip Text` | `p.text` | `.tip` |  |
| `Notice Text` | `p.text` | `.notice` |  |
| `Warning Text` | `p.text` | `.warning` |  |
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
| `List Number` | a `li` of `ol.list-number` |  |  |
| `List Number Sub` | a `li` of `ol.list-number-sub` |  |  |
| `List Number Sub Sub` | a `li` of `ol.list-number-sub-sub` |  |  |
| `List Alpha Upper` | a `li` of `ol.list-alpha-upper` |  |  |
| `List Alpha Upper Sub` | a `li` of `ol.list-alpha-upper-sub` |  |  |
| `List Alpha Upper Sub Sub` | a `li` of `ol.list-alpha-upper-sub-sub` |  |  |
| `List Alpha Lower` | a `li` of `ol.list-alpha-lower` |  |  |
| `List Alpha Lower Sub` | a `li` of `ol.list-alpha-lower-sub` |  |  |
| `List Alpha Lower Sub Sub` | a `li` of `ol.list-alpha-lower-sub-sub` |  |  |
| `List Roman Upper` | a `li` of `ol.list-roman-upper` |  |  |
| `List Roman Upper Sub` | a `li` of `ol.list-roman-upper-sub` |  |  |
| `List Roman Upper Sub Sub` | a `li` of `ol.list-roman-upper-sub-sub` |  |  |
| `List Roman Lower` | a `li` of `ol.list-roman-lower` |  |  |
| `List Roman Lower Sub` | a `li` of `ol.list-roman-lower-sub` |  |  |
| `List Roman Lower Sub Sub` | a `li` of `ol.list-roman-lower-sub-sub` |  |  |
| `List Legal` | a `li` of `ol.list-legal` |  |  |
| `List Legal Sub` | a `li` of `ol.list-legal-sub` |  |  |
| `List Legal Sub Sub` | a `li` of `ol.list-legal-sub-sub` |  |  |
| `List Unnumbered` | a `li` of `ol.list-unnumbered` |  |  |
| `List Unnumbered Sub` | a `li` of `ol.list-unnumbered-sub` |  |  |
| `List Unnumbered Sub Sub` | a `li` of `ol.list-unnumbered-sub-sub` |  |  |
| `List` | a `li` of `ul.list` |  |  |
| `List Sub` | a `li` of `ul.list-sub` |  |  |
| `List Sub Sub` | a `li` of `ul.list-sub-sub` |  |  |
| `List Bullet` | a `li` of `ul.list-bullet` |  |  |
| `List Bullet Sub` | a `li` of `ul.list-bullet-sub` |  |  |
| `List Bullet Sub Sub` | a `li` of `ul.list-bullet-sub-sub` |  |  |
| `List Dash` | a `li` of `ul.list-dash` |  |  |
| `List Dash Sub` | a `li` of `ul.list-dash-sub` |  |  |
| `List Dash Sub Sub` | a `li` of `ul.list-dash-sub-sub` |  |  |
| `List Tick` | a `li` of `ul.list-tick` |  |  |
| `List Tick Sub` | a `li` of `ul.list-tick-sub` |  |  |
| `List Tick Sub Sub` | a `li` of `ul.list-tick-sub-sub` |  |  |
| `List Definition` | a `li` of `dl.list-definition` |  |  |
| `List Term` | a `li` of `dl.list-term` |  |  |
| `Figure Caption` | `figure.figure` holding `figcaption > p.caption` | `.figure` |  |
| `Figure Media` | `p.media` | `.figure` |  |
| `Figure Credits` | `p.credits` | `.figure` | `epub:type="credits"`, `role="doc-credits"` |
| `Figure Note` | `p.note` | `.figure` |  |
| `Figure Alt` | `p.alt` | `.figure` |  |
| `Figure Alt Long` | `details` holding `figcaption > p.alt-long` | `.figure` |  |
| `Table Caption` | `figure.table` holding `figcaption > p.caption` | `.table` |  |
| `Table Credits` | `p.credits` | `.table` | `epub:type="credits"`, `role="doc-credits"` |
| `Table Note` | `p.note` | `.table` |  |
| `Table Head` | `p.head` | `.table` |  |
| `Table Subhead` | `p.subhead` | `.table` |  |
| `Table Text` | `p.text` | `.table` |  |
| `Code Listing` | `pre.code-listing` |  |  |
| `Listing Caption` | `figure.listing` holding `figcaption > p.caption` | `.listing` |  |
| `Specification Text` | `p.text` | `.specification` |  |
| `Conformance Text` | `p.text` | `.conformance` |  |
| `Advanced Text` | `p.text` | `.advanced` |  |

## 3. Character styles

| Word style | Produces |
|---|---|
| `TOC Authors` | `span.authors` |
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

## 4. Word's own features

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

## 5. What the converter reports

| Rule | When | Severity |
|---|---|---|
| `ingest.style.unmapped` | a paragraph or run style the profile does not name, with its count | failure |
| `ingest.code.malformed` | a section code that is unknown, malformed, or not closed where nesting requires | failure |
| `ingest.revision.unresolved` | tracked changes or comments remain, with their counts | notice |

The converter's output is then validated like any package: the grammar, the Schematron generated from the profile, and the package check.
