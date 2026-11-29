<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# The schema of book-production-press 0.2.0

One page per entry of the vocabulary: its selector and attributes, how each tool spells its style, what it must contain, the rules that check it, its CSS and its content model. The profile's content address is `0c5510fe12b2dd3a20a231129b35ad79a76da30c077a2cfcd154ca5a24d2ab46`.

## Cover

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [cover](cover.md) | `section.cover` | section |  |
| [cover-image](cover-image.md) | `img.cover` | object |  |

## Endorsements page

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [endorsements](endorsements.md) | `section.endorsements` | section |  |
| [endorsements-title](endorsements-title.md) | `section.endorsements h*.title` | heading | `Endorsements Title` |
| [endorsement-text](endorsement-text.md) | `section.endorsements p.text` | paragraph | `Endorsements Text` |
| [endorsement-credits](endorsement-credits.md) | `section.endorsements p.credits` | paragraph | `Endorsements Credits` |

## Half-title page

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [half-title](half-title.md) | `section.half-title` | section |  |
| [half-title-text](half-title-text.md) | `section.half-title p.text` | paragraph | `Half Title Text` |

## Series page

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [series-page](series-page.md) | `section.series-page` | section |  |
| [series-page-title](series-page-title.md) | `section.series-page h*.title` | heading | `Series Page Title` |

## Title page

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [title-page](title-page.md) | `section.title-page` | section |  |
| [title-page-title](title-page-title.md) | `section.title-page h*.title` | heading | `Title Page Title` |
| [title-page-edition](title-page-edition.md) | `section.title-page p.edition` | paragraph | `Title Page Edition` |
| [title-page-publisher](title-page-publisher.md) | `section.title-page p.publisher` | paragraph | `Title Page Publisher` |

## Copyright page

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [copyright](copyright.md) | `section.copyright` | section |  |
| [copyright-title](copyright-title.md) | `section.copyright h*.title` | heading | `Copyright Title` |
| [copyright-text](copyright-text.md) | `section.copyright p.text` | paragraph | `Copyright Text` |
| [copyright-head](copyright-head.md) | `section.copyright p.head` | paragraph | `Copyright Head` |
| [copyright-break](copyright-break.md) | `section.copyright p.break` | paragraph | `Copyright Break` |
| [notice](notice.md) | `section.copyright section.notice` | section |  |
| [copyright-notice](copyright-notice.md) | `section.copyright p.notice` | paragraph | `Copyright Notice` |
| [cip](cip.md) | `section.copyright section.cip` | section |  |
| [copyright-cip](copyright-cip.md) | `section.copyright p.cip` | paragraph | `Copyright CIP` |
| [colophon](colophon.md) | `section.copyright section.colophon` | section |  |
| [copyright-colophon](copyright-colophon.md) | `section.copyright p.colophon` | paragraph | `Copyright Colophon` |

## Dedication page

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [dedication](dedication.md) | `section.dedication` | section |  |
| [dedication-text](dedication-text.md) | `section.dedication p.text` | paragraph | `Dedication Text` |

## Epigraph page

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [epigraph-page](epigraph-page.md) | `section.epigraph-page` | section |  |
| [epigraph-page-text](epigraph-page-text.md) | `section.epigraph-page p.text` | paragraph | `Epigraph Page Text` |
| [epigraph-page-credits](epigraph-page-credits.md) | `section.epigraph-page p.credits` | paragraph | `Epigraph Page Credits` |

## Contents page

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [toc](toc.md) | `nav.toc` | section |  |
| [toc-title](toc-title.md) | `nav.toc h*.title` | heading | `TOC Title` |
| [toc-list](toc-list.md) | `nav.toc ol.list` | list | `TOC List` |
| [toc-front](toc-front.md) | `nav.toc li.front` | paragraph | `TOC Front` |
| [toc-part](toc-part.md) | `nav.toc li.part` | paragraph | `TOC Part` |
| [toc-authors](toc-authors.md) | `nav.toc span.authors` | character | `TOC Authors` |
| [toc-back](toc-back.md) | `nav.toc li.back` | paragraph | `TOC Back` |

## Lists of illustrations, tables, audio, video

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [loi](loi.md) | `nav.loi` | section |  |
| [loi-title](loi-title.md) | `nav.loi h*.title` | heading | `LOI Title` |
| [lot](lot.md) | `nav.lot` | section |  |
| [lot-title](lot-title.md) | `nav.lot h*.title` | heading | `LOT Title` |
| [loa](loa.md) | `nav.loa` | section |  |
| [loa-title](loa-title.md) | `nav.loa h*.title` | heading | `LOA Title` |
| [lov](lov.md) | `nav.lov` | section |  |
| [lov-title](lov-title.md) | `nav.lov h*.title` | heading | `LOV Title` |

## Foreword

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [foreword](foreword.md) | `section.foreword` | section |  |
| [foreword-title](foreword-title.md) | `section.foreword h*.title` | heading | `Foreword Title` |

## Preface

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [preface](preface.md) | `section.preface` | section |  |
| [preface-title](preface-title.md) | `section.preface h*.title` | heading | `Preface Title` |

## Acknowledgements

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [acknowledgements](acknowledgements.md) | `section.acknowledgements` | section |  |
| [acknowledgements-title](acknowledgements-title.md) | `section.acknowledgements h*.title` | heading | `Acknowledgements Title` |

## Introduction

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [introduction](introduction.md) | `section.introduction` | section |  |
| [introduction-title](introduction-title.md) | `section.introduction h*.title` | heading | `Introduction Title` |

## Abbreviations

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [abbreviations](abbreviations.md) | `section.abbreviations` | section |  |
| [abbreviations-title](abbreviations-title.md) | `section.abbreviations h*.title` | heading | `Abbreviations Title` |

## Chronology

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [chronology](chronology.md) | `section.chronology` | section |  |
| [chronology-title](chronology-title.md) | `section.chronology h*.title` | heading | `Chronology Title` |

## Other Front Matter

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [front-matter](front-matter.md) | `section.front-matter` | section |  |
| [front-matter-title](front-matter-title.md) | `section.front-matter h*.title` | heading | `Front Matter Title` |

## Prologue

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [prologue](prologue.md) | `section.prologue` | section |  |
| [prologue-title](prologue-title.md) | `section.prologue h*.title` | heading | `Prologue Title` |

## Part

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [part](part.md) | `section.part` | section |  |
| [part-title](part-title.md) | `section.part h*.title` | heading | `Part Title` |
| [part-number](part-number.md) | `section.part p.number` | paragraph | `Part Number` |
| [part-toc](part-toc.md) | `section.part nav.part-toc` | section |  |
| [part-toc-title](part-toc-title.md) | `section.part nav.part-toc h*.title` | heading | `Part TOC Title` |
| [part-toc-list](part-toc-list.md) | `section.part nav.part-toc ol.list` | list | `Part TOC List` |

## Chapter

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [chapter](chapter.md) | `section.chapter` | section |  |
| [chapter-title](chapter-title.md) | `section.chapter h*.title` | heading | `Chapter Title` |
| [chapter-number](chapter-number.md) | `section.chapter p.number` | paragraph | `Chapter Number` |

## Chapter Epigraph

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [epigraph](epigraph.md) | `section.chapter blockquote.epigraph` | group |  |
| [epigraph-text](epigraph-text.md) | `section.chapter blockquote.epigraph p.text` | paragraph | `Epigraph Text` |
| [epigraph-credits](epigraph-credits.md) | `section.chapter blockquote.epigraph p.credits` | paragraph | `Epigraph Credits` |

## Chapter Endnotes

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [chapter-endnotes](chapter-endnotes.md) | `section.chapter section.chapter-endnotes` | section |  |
| [chapter-endnotes-title](chapter-endnotes-title.md) | `section.chapter section.chapter-endnotes h*.title` | heading | `Chapter Endnotes Title` |
| [chapter-endnotes-list](chapter-endnotes-list.md) | `section.chapter section.chapter-endnotes ol.list` | list | `Chapter Endnotes List` |

## Chapter References

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [chapter-references](chapter-references.md) | `section.chapter section.chapter-references` | section |  |
| [chapter-references-title](chapter-references-title.md) | `section.chapter section.chapter-references h*.title` | heading | `Chapter References Title` |
| [chapter-references-entry](chapter-references-entry.md) | `section.chapter section.chapter-references p.entry` | paragraph | `Chapter References Entry` |

## Conclusion

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [conclusion](conclusion.md) | `section.conclusion` | section |  |
| [conclusion-title](conclusion-title.md) | `section.conclusion h*.title` | heading | `Conclusion Title` |

## Epilogue

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [epilogue](epilogue.md) | `section.epilogue` | section |  |
| [epilogue-title](epilogue-title.md) | `section.epilogue h*.title` | heading | `Epilogue Title` |

## Afterword

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [afterword](afterword.md) | `section.afterword` | section |  |
| [afterword-title](afterword-title.md) | `section.afterword h*.title` | heading | `Afterword Title` |

## Appendix

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [appendix](appendix.md) | `section.appendix` | section |  |
| [appendix-title](appendix-title.md) | `section.appendix h*.title` | heading | `Appendix Title` |
| [appendix-number](appendix-number.md) | `section.appendix p.number` | paragraph | `Appendix Number` |

## Endnotes

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [endnotes](endnotes.md) | `section.endnotes` | section |  |
| [endnotes-title](endnotes-title.md) | `section.endnotes h*.title` | heading | `Endnotes Title` |
| [endnote-list](endnote-list.md) | `section.endnotes ol.list` | list | `Endnotes List` |
| [endnote](endnote.md) | `li.endnote` | group |  |
| [endnote-text](endnote-text.md) | `li.endnote p.text` | paragraph | `Endnote Text` |

## Glossary

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [glossary](glossary.md) | `section.glossary` | section |  |
| [glossary-title](glossary-title.md) | `section.glossary h*.title` | heading | `Glossary Title` |
| [glossary-term](glossary-term.md) | `section.glossary dt.term` | paragraph | `Glossary Term` |
| [glossary-definition](glossary-definition.md) | `section.glossary dd.definition` | paragraph | `Glossary Definition` |

## Bibliography

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [bibliography](bibliography.md) | `section.bibliography` | section |  |
| [bibliography-title](bibliography-title.md) | `section.bibliography h*.title` | heading | `Bibliography Title` |
| [bibliography-entry](bibliography-entry.md) | `section.bibliography p.entry` | paragraph | `Bibliography Entry` |

## Contributors

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [contributors](contributors.md) | `section.contributors` | section |  |
| [contributors-title](contributors-title.md) | `section.contributors h*.title` | heading | `Contributors Title` |

## Index

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [index](index.md) | `section.index` | section |  |
| [index-title](index-title.md) | `section.index h*.title` | heading | `Index Title` |
| [index-group](index-group.md) | `section.index section.index-group` | section |  |
| [index-letter](index-letter.md) | `section.index h*.letter` | heading | `Index Letter` |
| [index-list](index-list.md) | `section.index ul.list` | list | `Index List` |
| [index-entry](index-entry.md) | `section.index li.entry` | group |  |

## About the Author

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [about-the-author](about-the-author.md) | `section.about-the-author` | section |  |
| [about-the-author-title](about-the-author-title.md) | `section.about-the-author h*.title` | heading | `About the Author Title` |

## Other Back Matter

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [back-matter](back-matter.md) | `section.back-matter` | section |  |
| [back-matter-title](back-matter-title.md) | `section.back-matter h*.title` | heading | `Back Matter Title` |

## Sections and headings

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [section](section.md) | `section.section` | section |  |
| [head-a](head-a.md) | `h*.head-a` | heading | `Head A` |
| [head-b](head-b.md) | `h*.head-b` | heading | `Head B` |
| [head-c](head-c.md) | `h*.head-c` | heading | `Head C` |
| [head-d](head-d.md) | `h*.head-d` | heading | `Head D` |

## Title parts

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [number](number.md) | `span.number` | character |  |
| [label](label.md) | `span.label` | character |  |
| [ordinal](ordinal.md) | `span.ordinal` | character |  |
| [title-proper](title-proper.md) | `span.title` | character |  |
| [subtitle](subtitle.md) | `p.subtitle` | paragraph | `Subtitle` |
| [authors](authors.md) | `p.authors` | paragraph | `Authors` |

## Boxed matter

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [box](box.md) | `aside.box` | section |  |
| [box-title](box-title.md) | `aside.box h*.title` | heading | `Box Title` |
| [box-text-first](box-text-first.md) | `aside.box p.text-first` | paragraph | `Box Text First` |
| [box-text](box-text.md) | `aside.box p.text` | paragraph | `Box Text` |
| [box-list](box-list.md) | `aside.box ul.list` | list | `Box List` |
| [conformance](conformance.md) | `aside.conformance` | section |  |
| [conformance-title](conformance-title.md) | `aside.conformance h*.title` | heading | `Conformance Title` |
| [conformance-text](conformance-text.md) | `aside.conformance p.text` | paragraph | `Conformance Text` |
| [advanced](advanced.md) | `aside.advanced` | section |  |
| [advanced-title](advanced-title.md) | `aside.advanced h*.title` | heading | `Advanced Title` |
| [advanced-text](advanced-text.md) | `aside.advanced p.text` | paragraph | `Advanced Text` |
| [specimen](specimen.md) | `aside.specimen` | section |  |
| [specimen-title](specimen-title.md) | `aside.specimen h*.title` | heading | `Specimen Title` |

## Pull Quotes

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [pullquote](pullquote.md) | `aside.pullquote` | section |  |
| [pullquote-text](pullquote-text.md) | `aside.pullquote p.text` | paragraph | `Pull Quote Text` |

## Footnotes

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [footnote](footnote.md) | `aside.footnote` | section |  |
| [footnote-text](footnote-text.md) | `aside.footnote p.text` | paragraph | `Footnote Text` |

## Paragraphs

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [text-first](text-first.md) | `p.text-first` | paragraph | `Text First` |
| [text](text.md) | `p.text` | paragraph | `Text` |
| [text-break](text-break.md) | `p.text-break` | paragraph | `Text Break` |
| [block](block.md) | `p.block` | paragraph | `Block` |
| [signature](signature.md) | `p.signature` | paragraph | `Signature` |
| [source](source.md) | `p.source` | paragraph | `Source` |
| [columns](columns.md) | `div.columns` | group |  |
| [column](column.md) | `div.columns div.column` | group |  |

## Quotes

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [quote](quote.md) | `blockquote` | group |  |
| [quote-text](quote-text.md) | `blockquote p.text` | paragraph | `Quote Text` |

## Poetry

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [poetry](poetry.md) | `div.poetry` | group |  |
| [poetry-title](poetry-title.md) | `div.poetry p.title` | paragraph | `Poetry Title` |
| [poetry-line-1](poetry-line-1.md) | `div.poetry p.line-1` | paragraph | `Poetry Line 1` |
| [poetry-line-1-break](poetry-line-1-break.md) | `div.poetry p.line-1-break` | paragraph | `Poetry Line 1 Break` |
| [poetry-line-2](poetry-line-2.md) | `div.poetry p.line-2` | paragraph | `Poetry Line 2` |
| [poetry-line-2-break](poetry-line-2-break.md) | `div.poetry p.line-2-break` | paragraph | `Poetry Line 2 Break` |
| [poetry-credits](poetry-credits.md) | `div.poetry p.credits` | paragraph | `Poetry Credits` |

## Dialogue

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [dialogue](dialogue.md) | `div.dialogue` | group |  |
| [dialogue-title](dialogue-title.md) | `div.dialogue p.title` | paragraph | `Dialogue Title` |
| [dialogue-speech-1](dialogue-speech-1.md) | `div.dialogue p.speech-1` | paragraph | `Dialogue Speech 1` |
| [dialogue-speech-2](dialogue-speech-2.md) | `div.dialogue p.speech-2` | paragraph | `Dialogue Speech 2` |
| [dialogue-speech-break](dialogue-speech-break.md) | `div.dialogue p.speech-break` | paragraph | `Dialogue Speech Break` |

## Lists

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [list-number](list-number.md) | `ol.list-number` | list | `List Number` |
| [list-alpha-upper](list-alpha-upper.md) | `ol.list-alpha-upper` | list | `List Alpha Upper` |
| [list-alpha-lower](list-alpha-lower.md) | `ol.list-alpha-lower` | list | `List Alpha Lower` |
| [list-roman-upper](list-roman-upper.md) | `ol.list-roman-upper` | list | `List Roman Upper` |
| [list-roman-lower](list-roman-lower.md) | `ol.list-roman-lower` | list | `List Roman Lower` |
| [list-legal](list-legal.md) | `ol.list-legal` | list | `List Legal` |
| [list-legal-number](list-legal-number.md) | `span.list-legal-number` | character |  |
| [list-unnumbered](list-unnumbered.md) | `ol.list-unnumbered` | list | `List Unnumbered` |
| [list](list.md) | `ul.list` | list | `List` |
| [list-bullet](list-bullet.md) | `ul.list-bullet` | list | `List Bullet` |
| [list-definition](list-definition.md) | `dl.list-definition` | list | `List Definition` |
| [list-term](list-term.md) | `dl.list-term` | list | `List Term` |

## Figures

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [figure](figure.md) | `figure.figure` | object |  |
| [figure-caption](figure-caption.md) | `figure.figure figcaption.caption` | paragraph | `Figure Caption` |
| [figure-media](figure-media.md) | `figure.figure p.media` | paragraph | `Figure Media` |
| [figure-alt](figure-alt.md) | `figure.figure p.alt` | paragraph | `Figure Alt` |
| [figure-credits](figure-credits.md) | `figure.figure p.credits` | paragraph | `Figure Credits` |
| [figure-note](figure-note.md) | `figure.figure p.note` | paragraph | `Figure Note` |
| [long-description](long-description.md) | `details` | object |  |
| [long-description-text](long-description-text.md) | `details p.text` | paragraph | `Long Description Text` |

## Images

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [image](image.md) | `img` | object |  |
| [image-inline](image-inline.md) | `img.image-inline` | object |  |
| [image-left](image-left.md) | `img.image-left` | object |  |
| [image-right](image-right.md) | `img.image-right` | object |  |

## Tables

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [table-skip](table-skip.md) | `p.table-skip` | paragraph |  |
| [table-figure](table-figure.md) | `figure.table` | object |  |
| [table-caption](table-caption.md) | `figure.table figcaption.caption` | paragraph | `Table Caption` |
| [table-wrapper](table-wrapper.md) | `figure.table div.table` | group |  |
| [table](table.md) | `table` | table | `Table` |
| [header-cell](header-cell.md) | `th` | cell |  |
| [data-cell](data-cell.md) | `td` | cell |  |
| [table-head](table-head.md) | `figure.table p.head` | paragraph | `Table Head` |
| [table-subhead](table-subhead.md) | `figure.table p.subhead` | paragraph | `Table Subhead` |
| [table-text](table-text.md) | `figure.table p.text` | paragraph | `Table Text` |
| [table-credits](table-credits.md) | `figure.table p.credits` | paragraph | `Table Credits` |
| [table-note](table-note.md) | `figure.table p.note` | paragraph | `Table Note` |

## Audio and Video

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [audio-figure](audio-figure.md) | `figure.audio` | object |  |
| [audio-caption](audio-caption.md) | `figure.audio figcaption.caption` | paragraph | `Audio Caption` |
| [video-figure](video-figure.md) | `figure.video` | object |  |
| [video-caption](video-caption.md) | `figure.video figcaption.caption` | paragraph | `Video Caption` |
| [audio](audio.md) | `audio` | object |  |
| [video](video.md) | `video` | object |  |
| [media-track](media-track.md) | `track` | object |  |
| [transcript](transcript.md) | `details.transcript` | object |  |

## Equations

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [equation](equation.md) | `math:math` | object |  |
| [block-equation](block-equation.md) | `p.block-equation` | paragraph | `Block Equation` |
| [equation-inline](equation-inline.md) | `span.equation-inline` | character | `Equation Inline` |

## Inline styles

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [emphasis](emphasis.md) | `i` | character | `Emphasis` |
| [strong](strong.md) | `b` | character | `Strong` |
| [superscript](superscript.md) | `sup` | character | `Superscript` |
| [subscript](subscript.md) | `sub` | character | `Subscript` |
| [small-caps](small-caps.md) | `span.small-caps` | character | `Small Caps` |
| [citation](citation.md) | `cite` | character | `Citation` |
| [language](language.md) | `span.lang` | character |  |
| [right-to-left](right-to-left.md) | `span.rtl` | character |  |

## Links and references

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [link](link.md) | `a` | character |  |
| [url](url.md) | `span.url` | character | `URL` |
| [note-ref](note-ref.md) | `span.note-reference` | character | `Note Reference` |

## Markers

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [anchor](anchor.md) | `span.anchor` | character |  |
| [pagebreak](pagebreak.md) | `span.pagebreak` | character |  |

## Code

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [code-listing](code-listing.md) | `pre.code-listing` | paragraph | `Code Listing` |
| [listing](listing.md) | `figure.listing` | object |  |
| [listing-caption](listing-caption.md) | `figure.listing figcaption.caption` | paragraph | `Listing Caption` |
| [code-inline](code-inline.md) | `code` | character | `Code` |
| [code-name](code-name.md) | `code.code-name` | character | `Code Name` |
| [code-path](code-path.md) | `code.code-path` | character | `Code Path` |

## Terms and excerpts

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [term](term.md) | `dfn` | character | `Term` |
| [specification-excerpt](specification-excerpt.md) | `blockquote.specification` | group |  |
| [specification-text](specification-text.md) | `blockquote.specification p.text` | paragraph | `Specification Text` |

