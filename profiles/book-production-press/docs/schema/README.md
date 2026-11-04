<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# The schema of book-production-press 0.2.0

One page per entry of the vocabulary: what it means, how each tool spells it, what it must contain, the rules that check it, its CSS and its content model. Generated from the profile whose content address is `ef75f5bfead15dc23df58a26c744b714fd35f407bf6294c9874f8506ead19bbe`.

## The frame

| Entry | Element and class | Kind | Style |
|---|---|---|---|
| [subtitle](subtitle.md) | `p.subtitle` | paragraph | `Subtitle` |
| [authors](authors.md) | `p.authors` | paragraph | `Authors` |
| [label](label.md) | `span.label` | character |  |
| [ordinal](ordinal.md) | `span.ordinal` | character |  |
| [number](number.md) | `span.number` | character |  |
| [title-proper](title-proper.md) | `span.title` | character |  |
| [pagebreak](pagebreak.md) | `span.pagebreak` | character |  |
| [anchor](anchor.md) | `span.anchor` | character |  |

## Front matter

| Entry | Element and class | Kind | Style |
|---|---|---|---|
| [cover](cover.md) | `section.cover` | section |  |
| [cover-image](cover-image.md) | `img.cover` | object |  |
| [half-title](half-title.md) | `section.half-title` | section | `Half Title` |
| [series-page](series-page.md) | `section.series-page` | section | `Series Page Title` |
| [title-page](title-page.md) | `section.title-page` | section | `Title Page Title` |
| [title-page-edition](title-page-edition.md) | `p.edition` | paragraph | `Title Page Edition` |
| [title-page-publisher](title-page-publisher.md) | `p.publisher` | paragraph | `Title Page Publisher` |
| [copyright](copyright.md) | `section.copyright` | section | `Copyright Title` |
| [copyright-text](copyright-text.md) | `p.text` | paragraph | `Copyright Text` |
| [copyright-head](copyright-head.md) | `p.head` | paragraph | `Copyright Head` |
| [copyright-break](copyright-break.md) | `p.break` | paragraph | `Copyright Break` |
| [notice](notice.md) | `section.notice` | section | `Copyright Notice` |
| [cip](cip.md) | `section.cip` | section | `Copyright CIP` |
| [colophon](colophon.md) | `section.colophon` | section | `Copyright Colophon` |
| [dedication](dedication.md) | `section.dedication` | section | `Dedication Text` |
| [epigraph](epigraph.md) | `section.epigraph` | section | `Epigraph Text` |
| [epigraph-credits](epigraph-credits.md) | `p.credits` | paragraph | `Epigraph Credits` |
| [endorsements](endorsements.md) | `section.endorsements` | section | `Endorsements Title` |
| [endorsement-text](endorsement-text.md) | `p.text` | paragraph | `Endorsements Text` |
| [endorsement-credits](endorsement-credits.md) | `p.credits` | paragraph | `Endorsements Credits` |
| [foreword](foreword.md) | `section.foreword` | section | `Foreword Title` |
| [preface](preface.md) | `section.preface` | section | `Preface Title` |
| [acknowledgements](acknowledgements.md) | `section.acknowledgements` | section | `Acknowledgements Title` |
| [introduction](introduction.md) | `section.introduction` | section | `Introduction Title` |
| [prologue](prologue.md) | `section.prologue` | section | `Prologue Title` |
| [contributors](contributors.md) | `section.contributors` | section | `Contributors Title` |
| [about-the-author](about-the-author.md) | `section.about-the-author` | section | `About the Author Title` |
| [abbreviations](abbreviations.md) | `section.abbreviations` | section | `Abbreviations Title` |
| [chronology](chronology.md) | `section.chronology` | section | `Chronology Title` |
| [front-matter](front-matter.md) | `section.front-matter` | section | `Front Matter Title` |
| [toc](toc.md) | `nav.toc` | section | `TOC Title` |
| [toc-list](toc-list.md) | `ol.list` | list | `TOC List` |
| [toc-level-1](toc-level-1.md) | `li.level-1` | paragraph | `TOC Level 1` |
| [toc-level-2](toc-level-2.md) | `li.level-2` | paragraph | `TOC Level 2` |
| [toc-part](toc-part.md) | `li.part` | paragraph | `TOC Part` |
| [toc-front](toc-front.md) | `li.front` | paragraph | `TOC Front` |
| [toc-back](toc-back.md) | `li.back` | paragraph | `TOC Back` |
| [toc-authors](toc-authors.md) | `span.authors` | character | `TOC Authors` |
| [loi](loi.md) | `nav.loi` | section | `LOI Title` |
| [lot](lot.md) | `nav.lot` | section | `LOT Title` |
| [loa](loa.md) | `nav.loa` | section | `LOA Title` |
| [lov](lov.md) | `nav.lov` | section | `LOV Title` |

## Body sections

| Entry | Element and class | Kind | Style |
|---|---|---|---|
| [part](part.md) | `section.part` | section | `Part Title` |
| [part-number](part-number.md) | `p.number` | paragraph | `Part Number` |
| [part-toc](part-toc.md) | `nav.part-toc` | section | `Part TOC Title` |
| [chapter](chapter.md) | `section.chapter` | section | `Chapter Title` |
| [chapter-number](chapter-number.md) | `p.number` | paragraph | `Chapter Number` |
| [conclusion](conclusion.md) | `section.conclusion` | section | `Conclusion Title` |
| [epilogue](epilogue.md) | `section.epilogue` | section | `Epilogue Title` |
| [afterword](afterword.md) | `section.afterword` | section | `Afterword Title` |
| [section-a](section-a.md) | `section.section` | section | `Head A` |
| [section-b](section-b.md) | `section.section` | section | `Head B` |
| [section-c](section-c.md) | `section.section` | section | `Head C` |
| [section-d](section-d.md) | `section.section` | section | `Head D` |
| [chapter-endnotes](chapter-endnotes.md) | `section.chapter-endnotes` | section | `Chapter Endnotes Title` |
| [chapter-references](chapter-references.md) | `section.chapter-references` | section | `Chapter References Title` |
| [questions](questions.md) | `section.questions` | section | `Questions Title` |
| [review](review.md) | `section.review` | section | `Review Title` |
| [summary](summary.md) | `section.summary` | section | `Summary Title` |
| [further-reading](further-reading.md) | `section.further-reading` | section | `Further Reading Title` |

## Back matter

| Entry | Element and class | Kind | Style |
|---|---|---|---|
| [appendix](appendix.md) | `section.appendix` | section | `Appendix Title` |
| [appendix-number](appendix-number.md) | `p.number` | paragraph | `Appendix Number` |
| [endnotes](endnotes.md) | `section.endnotes` | section | `Endnotes Title` |
| [endnote-list](endnote-list.md) | `ol.list` | list | `Endnotes List` |
| [endnote](endnote.md) | `li.endnote` | section |  |
| [endnote-text](endnote-text.md) | `p.text` | paragraph | `Endnote Text` |
| [glossary](glossary.md) | `section.glossary` | section | `Glossary Title` |
| [glossary-term](glossary-term.md) | `dt.term` | paragraph | `Glossary Term` |
| [glossary-definition](glossary-definition.md) | `dd.definition` | paragraph | `Glossary Definition` |
| [bibliography](bibliography.md) | `section.bibliography` | section | `Bibliography Title` |
| [bibliography-entry](bibliography-entry.md) | `p.entry` | paragraph | `Bibliography Entry` |
| [answers](answers.md) | `section.answers` | section | `Answers Title` |
| [answer-text](answer-text.md) | `p.text` | paragraph | `Answers Text` |
| [index](index.md) | `section.index` | section | `Index Title` |
| [index-group](index-group.md) | `section.index-group` | section | `Index Letter` |
| [index-list](index-list.md) | `ul.list` | list | `Index List` |
| [index-entry-1](index-entry-1.md) | `li.entry-1` | paragraph | `Index Entry 1` |
| [index-entry-2](index-entry-2.md) | `li.entry-2` | paragraph | `Index Entry 2` |
| [index-entry-3](index-entry-3.md) | `li.entry-3` | paragraph | `Index Entry 3` |
| [index-entry-4](index-entry-4.md) | `li.entry-4` | paragraph | `Index Entry 4` |
| [back-matter](back-matter.md) | `section.back-matter` | section | `Back Matter Title` |

## Boxed matter

| Entry | Element and class | Kind | Style |
|---|---|---|---|
| [box](box.md) | `aside.box` | section | `Box Title` |
| [box-text](box-text.md) | `p.text` | paragraph | `Box Text` |
| [box-text-first](box-text-first.md) | `p.text-first` | paragraph | `Box Text First` |
| [box-list](box-list.md) | `ul.list` | list | `Box List` |
| [tip](tip.md) | `aside.tip` | section | `Tip Title` |
| [tip-text](tip-text.md) | `p.text` | paragraph | `Tip Text` |
| [notice-box](notice-box.md) | `aside.notice` | section | `Notice Title` |
| [notice-text](notice-text.md) | `p.text` | paragraph | `Notice Text` |
| [warning](warning.md) | `aside.warning` | section | `Warning Title` |
| [warning-text](warning-text.md) | `p.text` | paragraph | `Warning Text` |
| [learning-objectives](learning-objectives.md) | `aside.learning-objectives` | section | `Learning Objectives Title` |
| [learning-outcomes](learning-outcomes.md) | `aside.learning-outcomes` | section | `Learning Outcomes Title` |
| [practice](practice.md) | `aside.practice` | section | `Practice Title` |
| [case-study](case-study.md) | `aside.case-study` | section | `Case Study Title` |
| [footnote](footnote.md) | `aside.footnote` | section | `Footnote Text` |
| [pullquote](pullquote.md) | `aside.pullquote` | section | `Pull Quote` |
| [conformance](conformance.md) | `aside.conformance` | section | `Conformance Title` |
| [conformance-text](conformance-text.md) | `p.text` | paragraph | `Conformance Text` |
| [advanced](advanced.md) | `aside.advanced` | section | `Advanced Title` |
| [advanced-text](advanced-text.md) | `p.text` | paragraph | `Advanced Text` |
| [specimen](specimen.md) | `aside.specimen` | section | `Specimen Title` |

## Block content

| Entry | Element and class | Kind | Style |
|---|---|---|---|
| [text](text.md) | `p.text` | paragraph | `Text` |
| [text-first](text-first.md) | `p.text-first` | paragraph | `Text First` |
| [text-break](text-break.md) | `p.text-break` | paragraph | `Text Break` |
| [block](block.md) | `p.block` | paragraph | `Block` |
| [quote](quote.md) | `blockquote` | section | `Quote` |
| [block-quote](block-quote.md) | `p.block-quote` | paragraph | `Block Quote` |
| [block-equation](block-equation.md) | `p.block-equation` | paragraph | `Block Equation` |
| [poetry-title](poetry-title.md) | `p.poetry-title` | paragraph | `Poetry Title` |
| [poetry-1](poetry-1.md) | `p.poetry-1` | paragraph | `Poetry 1` |
| [poetry-1-break](poetry-1-break.md) | `p.poetry-1-break` | paragraph | `Poetry 1 Break` |
| [poetry-2](poetry-2.md) | `p.poetry-2` | paragraph | `Poetry 2` |
| [poetry-2-break](poetry-2-break.md) | `p.poetry-2-break` | paragraph | `Poetry 2 Break` |
| [poetry-credits](poetry-credits.md) | `p.poetry-credits` | paragraph | `Poetry Credits` |
| [dialogue-title](dialogue-title.md) | `p.dialogue-title` | paragraph | `Dialogue Title` |
| [dialogue-1](dialogue-1.md) | `p.dialogue-1` | paragraph | `Dialogue 1` |
| [dialogue-2](dialogue-2.md) | `p.dialogue-2` | paragraph | `Dialogue 2` |
| [dialogue-break](dialogue-break.md) | `p.dialogue-break` | paragraph | `Dialogue Break` |
| [signature](signature.md) | `p.signature` | paragraph | `Signature` |
| [source](source.md) | `p.source` | paragraph | `Source` |
| [columns](columns.md) | `div.columns` | section | `Columns` |
| [column](column.md) | `div.column` | section | `Column` |
| [list-number](list-number.md) | `ol.list-number` | list | `List Number` |
| [list-number-sub](list-number-sub.md) | `ol.list-number-sub` | list | `List Number Sub` |
| [list-number-sub-sub](list-number-sub-sub.md) | `ol.list-number-sub-sub` | list | `List Number Sub Sub` |
| [list-alpha-upper](list-alpha-upper.md) | `ol.list-alpha-upper` | list | `List Alpha Upper` |
| [list-alpha-upper-sub](list-alpha-upper-sub.md) | `ol.list-alpha-upper-sub` | list | `List Alpha Upper Sub` |
| [list-alpha-upper-sub-sub](list-alpha-upper-sub-sub.md) | `ol.list-alpha-upper-sub-sub` | list | `List Alpha Upper Sub Sub` |
| [list-alpha-lower](list-alpha-lower.md) | `ol.list-alpha-lower` | list | `List Alpha Lower` |
| [list-alpha-lower-sub](list-alpha-lower-sub.md) | `ol.list-alpha-lower-sub` | list | `List Alpha Lower Sub` |
| [list-alpha-lower-sub-sub](list-alpha-lower-sub-sub.md) | `ol.list-alpha-lower-sub-sub` | list | `List Alpha Lower Sub Sub` |
| [list-roman-upper](list-roman-upper.md) | `ol.list-roman-upper` | list | `List Roman Upper` |
| [list-roman-upper-sub](list-roman-upper-sub.md) | `ol.list-roman-upper-sub` | list | `List Roman Upper Sub` |
| [list-roman-upper-sub-sub](list-roman-upper-sub-sub.md) | `ol.list-roman-upper-sub-sub` | list | `List Roman Upper Sub Sub` |
| [list-roman-lower](list-roman-lower.md) | `ol.list-roman-lower` | list | `List Roman Lower` |
| [list-roman-lower-sub](list-roman-lower-sub.md) | `ol.list-roman-lower-sub` | list | `List Roman Lower Sub` |
| [list-roman-lower-sub-sub](list-roman-lower-sub-sub.md) | `ol.list-roman-lower-sub-sub` | list | `List Roman Lower Sub Sub` |
| [list-legal](list-legal.md) | `ol.list-legal` | list | `List Legal` |
| [list-legal-sub](list-legal-sub.md) | `ol.list-legal-sub` | list | `List Legal Sub` |
| [list-legal-sub-sub](list-legal-sub-sub.md) | `ol.list-legal-sub-sub` | list | `List Legal Sub Sub` |
| [list-unnumbered](list-unnumbered.md) | `ol.list-unnumbered` | list | `List Unnumbered` |
| [list-unnumbered-sub](list-unnumbered-sub.md) | `ol.list-unnumbered-sub` | list | `List Unnumbered Sub` |
| [list-unnumbered-sub-sub](list-unnumbered-sub-sub.md) | `ol.list-unnumbered-sub-sub` | list | `List Unnumbered Sub Sub` |
| [list](list.md) | `ul.list` | list | `List` |
| [list-sub](list-sub.md) | `ul.list-sub` | list | `List Sub` |
| [list-sub-sub](list-sub-sub.md) | `ul.list-sub-sub` | list | `List Sub Sub` |
| [list-bullet](list-bullet.md) | `ul.list-bullet` | list | `List Bullet` |
| [list-bullet-sub](list-bullet-sub.md) | `ul.list-bullet-sub` | list | `List Bullet Sub` |
| [list-bullet-sub-sub](list-bullet-sub-sub.md) | `ul.list-bullet-sub-sub` | list | `List Bullet Sub Sub` |
| [list-dash](list-dash.md) | `ul.list-dash` | list | `List Dash` |
| [list-dash-sub](list-dash-sub.md) | `ul.list-dash-sub` | list | `List Dash Sub` |
| [list-dash-sub-sub](list-dash-sub-sub.md) | `ul.list-dash-sub-sub` | list | `List Dash Sub Sub` |
| [list-tick](list-tick.md) | `ul.list-tick` | list | `List Tick` |
| [list-tick-sub](list-tick-sub.md) | `ul.list-tick-sub` | list | `List Tick Sub` |
| [list-tick-sub-sub](list-tick-sub-sub.md) | `ul.list-tick-sub-sub` | list | `List Tick Sub Sub` |
| [list-legal-number](list-legal-number.md) | `span.list-legal-number` | character |  |
| [list-definition](list-definition.md) | `dl.list-definition` | list | `List Definition` |
| [list-term](list-term.md) | `dl.list-term` | list | `List Term` |
| [figure](figure.md) | `figure.figure` | object | `Figure Caption` |
| [figure-media](figure-media.md) | `p.media` | paragraph | `Figure Media` |
| [figure-credits](figure-credits.md) | `p.credits` | paragraph | `Figure Credits` |
| [figure-note](figure-note.md) | `p.note` | paragraph | `Figure Note` |
| [figure-alt](figure-alt.md) | `p.alt` | paragraph | `Figure Alt` |
| [long-description](long-description.md) | `details` | object | `Figure Alt Long` |
| [table-figure](table-figure.md) | `figure.table` | object | `Table Caption` |
| [table-credits](table-credits.md) | `p.credits` | paragraph | `Table Credits` |
| [table-note](table-note.md) | `p.note` | paragraph | `Table Note` |
| [table-head](table-head.md) | `p.head` | paragraph | `Table Head` |
| [table-subhead](table-subhead.md) | `p.subhead` | paragraph | `Table Subhead` |
| [table-text](table-text.md) | `p.text` | paragraph | `Table Text` |
| [table-skip](table-skip.md) | `p.table-skip` | paragraph |  |
| [table-wrapper](table-wrapper.md) | `div.table` | object |  |
| [table](table.md) | `table` | table | `Table` |
| [header-cell](header-cell.md) | `th` | cell |  |
| [data-cell](data-cell.md) | `td` | cell |  |

## Audio and video

| Entry | Element and class | Kind | Style |
|---|---|---|---|
| [audio](audio.md) | `audio` | object |  |
| [video](video.md) | `video` | object |  |
| [media-track](media-track.md) | `track` | object |  |
| [transcript](transcript.md) | `details.transcript` | object |  |

## Inline content

| Entry | Element and class | Kind | Style |
|---|---|---|---|
| [emphasis](emphasis.md) | `i` | character | `Emphasis` |
| [strong](strong.md) | `b` | character | `Strong` |
| [superscript](superscript.md) | `sup` | character | `Superscript` |
| [subscript](subscript.md) | `sub` | character | `Subscript` |
| [citation](citation.md) | `cite` | character | `Citation` |
| [small-caps](small-caps.md) | `span.small-caps` | character | `Small Caps` |
| [url](url.md) | `span.url` | character | `URL` |
| [url-no-link](url-no-link.md) | `span.url-no-link` | character | `URL No Link` |
| [note-ref](note-ref.md) | `span.note-reference` | character | `Note Reference` |
| [equation-inline](equation-inline.md) | `span.equation-inline` | character | `Equation Inline` |
| [default](default.md) | `span.default` | character |  |
| [language](language.md) | `span.lang` | character | `Lang` |
| [right-to-left](right-to-left.md) | `span.rtl` | character | `RTL` |
| [link](link.md) | `a` | character |  |
| [image-inline](image-inline.md) | `img.image-inline` | object |  |
| [image-left](image-left.md) | `img.image-left` | object |  |
| [image-right](image-right.md) | `img.image-right` | object |  |
| [image](image.md) | `img` | object |  |
| [equation](equation.md) | `m:math` | object |  |

## The reference scheme

| Entry | Element and class | Kind | Style |
|---|---|---|---|
| [milestone](milestone.md) | `bps:milestone` | character |  |
| [reference-unit](reference-unit.md) | `bps:unit` | section |  |
| [reference](reference.md) | `bps:ref` | character |  |

## Code

| Entry | Element and class | Kind | Style |
|---|---|---|---|
| [code-listing](code-listing.md) | `pre.code-listing` | paragraph | `Code Listing` |
| [listing](listing.md) | `figure.listing` | object | `Listing Caption` |
| [code-inline](code-inline.md) | `code` | character | `Code` |
| [code-name](code-name.md) | `code.code-name` | character | `Code Name` |
| [code-path](code-path.md) | `code.code-path` | character | `Code Path` |

## Terms and excerpts

| Entry | Element and class | Kind | Style |
|---|---|---|---|
| [term](term.md) | `dfn` | character | `Term` |
| [specification-excerpt](specification-excerpt.md) | `blockquote.specification` | section | `Specification Excerpt` |
| [specification-text](specification-text.md) | `p.text` | paragraph | `Specification Text` |

