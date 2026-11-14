<!-- Generated from book-production-press 0.2.0 and the standard's profile; regenerate, do not edit. -->

# The vocabulary of book-production-press 0.2.0

Every part of a book the profile names. **Selector** is how it is written in a content document: its container's element and class, then its own; a heading's element is its depth, `h1` to `h6`, written `h*`. **Meaning** is its `epub:type` and ARIA `role`. **Word** is the Word style that carries it, spelled under its container's feature (and the InDesign name when that differs); for a section, the heading style that opens it and its code; for a list, the list style and the paragraph style of each level; empty when nobody types it. **Code** is the code that opens a section, a group or an object in a manuscript. **Within** is the container it occurs inside; an entry with none occurs anywhere.

## Cover

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| cover | `section.cover` |  | the code `<cover>`, or a break | `<cover>` |  | The cover document, first in the spine and not linear; one image. |
| cover-image | `img.cover` | `cover` / `doc-cover` | the code `<cover-image>` | `<cover-image>` |  | The cover image, in a paragraph of the cover document. |

## Endorsements page

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| endorsements | `section.endorsements` | `frontmatter` | `Endorsements Title`, or the code `<endorsements>` | `<endorsements>` |  | The praise page. |
| endorsements-title | `section.endorsements h*.title` |  | `Endorsements Title` |  | `endorsements` | The heading that opens endorsements. |
| endorsement-text | `section.endorsements p.text` |  | `Endorsements Text` |  | `endorsements` | One endorsement. |
| endorsement-credits | `section.endorsements p.credits` | `credits` / `doc-credits` | `Endorsements Credits` |  | `endorsements` | Who gave an endorsement. |

## Half-title page

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| half-title | `section.half-title` | `halftitlepage` | the code `<half-title>`, or a break | `<half-title>` |  | The half-title page. |
| half-title-text | `section.half-title p.text` |  | `Half Title Text` |  | `half-title` | A paragraph of half title text. |

## Series page

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| series-page | `section.series-page` | `seriespage` | `Series Page Title`, or the code `<series-page>` | `<series-page>` |  | The list of the series the book belongs to; precedes the title page. |
| series-page-title | `section.series-page h*.title` |  | `Series Page Title` |  | `series-page` | The heading that opens series page. |

## Title page

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| title-page | `section.title-page` | `titlepage` | `Title Page Title`, or the code `<title-page>` | `<title-page>` |  | The title page: title, subtitle, edition, authors, publisher. |
| title-page-title | `section.title-page h*.title` |  | `Title Page Title` |  | `title-page` | The heading that opens title page. |
| title-page-edition | `section.title-page p.edition` |  | `Title Page Edition` |  | `title-page` | The edition line of the title page. |
| title-page-publisher | `section.title-page p.publisher` |  | `Title Page Publisher` |  | `title-page` | The publisher line of the title page. |

## Copyright page

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| copyright | `section.copyright` | `copyright-page` | `Copyright Title`, or the code `<copyright>` | `<copyright>` |  | The copyright page; front or back by the house's choice. |
| copyright-title | `section.copyright h*.title` |  | `Copyright Title` |  | `copyright` | The heading that opens copyright. |
| copyright-text | `section.copyright p.text` |  | `Copyright Text` |  | `copyright` | A paragraph of the copyright page. |
| copyright-head | `section.copyright p.head` |  | `Copyright Head` |  | `copyright` | A run-in head on the copyright page. |
| copyright-break | `section.copyright p.break` |  | `Copyright Break` |  | `copyright` | A copyright paragraph after a space break, full out. |
| notice | `section.copyright section.notice` | `notice` / `doc-notice` | the code `<notice>`, or a break | `<notice>` | `copyright` | The publisher's notice, within the copyright page. |
| copyright-notice | `section.copyright p.notice` |  | `Copyright Notice` |  | `copyright` | A paragraph of the copyright page's notice. |
| cip | `section.copyright section.cip` |  | the code `<cip>`, or a break | `<cip>` | `copyright` | The cataloguing-in-publication data, within the copyright page. |
| copyright-cip | `section.copyright p.cip` |  | `Copyright CIP` |  | `copyright` | A paragraph of the copyright page's cataloguing-in-publication data. |
| colophon | `section.copyright section.colophon` | `colophon` / `doc-colophon` | the code `<colophon>`, or a break | `<colophon>` | `copyright` | The colophon, within the copyright page. |
| copyright-colophon | `section.copyright p.colophon` |  | `Copyright Colophon` |  | `copyright` | A paragraph of the copyright page's colophon. |

## Dedication page

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| dedication | `section.dedication` | `dedication` / `doc-dedication` | the code `<dedication>`, or a break | `<dedication>` |  | The dedication; follows the title page. |
| dedication-text | `section.dedication p.text` |  | `Dedication Text` |  | `dedication` | A paragraph of dedication text. |

## Epigraph page

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| epigraph-page | `section.epigraph-page` | `epigraph` / `doc-epigraph` | the code `<epigraph-page>`, or a break | `<epigraph-page>` |  | The book's epigraph, on a page of its own in the front matter. |
| epigraph-page-text | `section.epigraph-page p.text` |  | `Epigraph Page Text` |  | `epigraph-page` | A paragraph of the epigraph page. |
| epigraph-page-credits | `section.epigraph-page p.credits` | `credits` / `doc-credits` | `Epigraph Page Credits` |  | `epigraph-page` | The source of the epigraph page's quotation. |

## Contents page

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| toc | `nav.toc` | `toc` / `doc-toc` | `TOC Title`, or the code `<toc>` | `<toc>` |  | The contents. |
| toc-title | `nav.toc h*.title` |  | `TOC Title` |  | `toc` | The heading that opens toc. |
| toc-list | `nav.toc ol.list` |  | `TOC List`: `TOC Level 1`, `TOC Level 2` |  | `toc` | The ordered list of contents items. |
| toc-front | `nav.toc li.front` |  | `TOC Front` |  | `toc` | A front-matter item in the contents. |
| toc-part | `nav.toc li.part` |  | `TOC Part` |  | `toc` | A part in the contents. |
| toc-authors | `nav.toc span.authors` |  | `TOC Authors` |  | `toc` | A chapter's authors, inside a contents item. |
| toc-back | `nav.toc li.back` |  | `TOC Back` |  | `toc` | A back-matter item in the contents. |

## Lists of illustrations, tables, audio, video

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| loi | `nav.loi` | `loi` | `LOI Title`, or the code `<loi>` | `<loi>` |  | The list of illustrations, required when numbered figures exist. |
| loi-title | `nav.loi h*.title` |  | `LOI Title` |  | `loi` | The heading that opens loi. |
| lot | `nav.lot` | `lot` | `LOT Title`, or the code `<lot>` | `<lot>` |  | The list of tables, required when numbered tables exist. |
| lot-title | `nav.lot h*.title` |  | `LOT Title` |  | `lot` | The heading that opens lot. |
| loa | `nav.loa` | `loa` | `LOA Title`, or the code `<loa>` | `<loa>` |  | The list of audio. |
| loa-title | `nav.loa h*.title` |  | `LOA Title` |  | `loa` | The heading that opens loa. |
| lov | `nav.lov` | `lov` | `LOV Title`, or the code `<lov>` | `<lov>` |  | The list of video. |
| lov-title | `nav.lov h*.title` |  | `LOV Title` |  | `lov` | The heading that opens lov. |

## Foreword

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| foreword | `section.foreword` | `foreword` / `doc-foreword` | `Foreword Title`, or the code `<foreword>` | `<foreword>` |  | A foreword. |
| foreword-title | `section.foreword h*.title` |  | `Foreword Title` |  | `foreword` | The heading that opens foreword. |

## Preface

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| preface | `section.preface` | `preface` / `doc-preface` | `Preface Title`, or the code `<preface>` | `<preface>` |  | A preface. |
| preface-title | `section.preface h*.title` |  | `Preface Title` |  | `preface` | The heading that opens preface. |

## Acknowledgements

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| acknowledgements | `section.acknowledgements` | `acknowledgments` / `doc-acknowledgments` | `Acknowledgements Title`, or the code `<acknowledgements>` | `<acknowledgements>` |  | The acknowledgements. |
| acknowledgements-title | `section.acknowledgements h*.title` |  | `Acknowledgements Title` |  | `acknowledgements` | The heading that opens acknowledgements. |

## Introduction

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| introduction | `section.introduction` | `introduction` / `doc-introduction` | `Introduction Title`, or the code `<introduction>` | `<introduction>` |  | An introduction. |
| introduction-title | `section.introduction h*.title` |  | `Introduction Title` |  | `introduction` | The heading that opens introduction. |

## Abbreviations

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| abbreviations | `section.abbreviations` | `glossary` / `doc-glossary` | `Abbreviations Title`, or the code `<abbreviations>` | `<abbreviations>` |  | A list of abbreviations as a term list. |
| abbreviations-title | `section.abbreviations h*.title` |  | `Abbreviations Title` |  | `abbreviations` | The heading that opens abbreviations. |

## Chronology

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| chronology | `section.chronology` | `frontmatter` | `Chronology Title`, or the code `<chronology>` | `<chronology>` |  | A chronology. |
| chronology-title | `section.chronology h*.title` |  | `Chronology Title` |  | `chronology` | The heading that opens chronology. |

## Other Front Matter

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| front-matter | `section.front-matter` | `frontmatter` | `Front Matter Title`, or the code `<front-matter>` | `<front-matter>` |  | Any other front matter. |
| front-matter-title | `section.front-matter h*.title` |  | `Front Matter Title` |  | `front-matter` | The heading that opens front matter. |

## Prologue

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| prologue | `section.prologue` | `prologue` / `doc-prologue` | `Prologue Title`, or the code `<prologue>` | `<prologue>` |  | A prologue. |
| prologue-title | `section.prologue h*.title` |  | `Prologue Title` |  | `prologue` | The heading that opens prologue. |

## Part

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| part | `section.part` | `part` / `doc-part` | `Part Title`, or the code `<part>` | `<part>` |  | A part. In the base, parts and chapters stand side by side at the top level and the nav nests chapters under parts (flat hierarchy). |
| part-title | `section.part h*.title` |  | `Part Title` |  | `part` | The heading that opens part. |
| part-number | `section.part p.number` |  | `Part Number` |  | `part` | The number line of a part opener. |
| part-toc | `section.part nav.part-toc` |  | `Part TOC Title`, or the code `<part-toc>` | `<part-toc>` | `part` | A part's own contents list, inside its header. |
| part-toc-title | `section.part nav.part-toc h*.title` |  | `Part TOC Title` |  | `part-toc` | The heading that opens part toc. |
| part-toc-list | `section.part nav.part-toc ol.list` |  | `Part TOC List`: `Part TOC Level 1` |  | `part-toc` | The list of a part's contents. |

## Chapter

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| chapter | `section.chapter` | `chapter` / `doc-chapter` | `Chapter Title`, or the code `<chapter>` | `<chapter>` |  | A chapter; a numbered chapter's title carries the number group. |
| chapter-title | `section.chapter h*.title` |  | `Chapter Title` |  | `chapter` | The heading that opens chapter. |
| chapter-number | `section.chapter p.number` |  | `Chapter Number` |  | `chapter` | The number line of a chapter opener. |

## Chapter Epigraph

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| epigraph | `section.chapter blockquote.epigraph` | `epigraph` / `doc-epigraph` | the code `<epigraph>`, or its members' styles (`Epigraph Text`, `Epigraph Credits`) | `<epigraph>` | `chapter` | A chapter epigraph, under the chapter title; a quotation of one or more paragraphs and its source. |
| epigraph-text | `section.chapter blockquote.epigraph p.text` |  | `Epigraph Text` |  | `epigraph` | A paragraph of a chapter epigraph. |
| epigraph-credits | `section.chapter blockquote.epigraph p.credits` | `credits` / `doc-credits` | `Epigraph Credits` |  | `epigraph` | The source of a chapter epigraph. |

## Chapter Endnotes

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| chapter-endnotes | `section.chapter section.chapter-endnotes` | `endnotes` / `doc-endnotes` | `Chapter Endnotes Title`, or the code `<chapter-endnotes>` | `<chapter-endnotes>` | `chapter` | A chapter's own notes, at its end. |
| chapter-endnotes-title | `section.chapter section.chapter-endnotes h*.title` |  | `Chapter Endnotes Title` |  | `chapter-endnotes` | The heading that opens chapter endnotes. |
| chapter-endnotes-list | `section.chapter section.chapter-endnotes ol.list` |  | `Chapter Endnotes List`: `Chapter Endnotes Note 1` |  | `chapter-endnotes` | The ordered list of a chapter's notes; each item is an endnote. |

## Chapter References

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| chapter-references | `section.chapter section.chapter-references` | `bibliography` / `doc-bibliography` | `Chapter References Title`, or the code `<chapter-references>` | `<chapter-references>` | `chapter` | A chapter's references. |
| chapter-references-title | `section.chapter section.chapter-references h*.title` |  | `Chapter References Title` |  | `chapter-references` | The heading that opens chapter references. |
| chapter-references-entry | `section.chapter section.chapter-references p.entry` | `biblioentry` | `Chapter References Entry` |  | `chapter-references` | One work in a chapter's references. |

## Conclusion

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| conclusion | `section.conclusion` | `conclusion` / `doc-conclusion` | `Conclusion Title`, or the code `<conclusion>` | `<conclusion>` |  | A conclusion. |
| conclusion-title | `section.conclusion h*.title` |  | `Conclusion Title` |  | `conclusion` | The heading that opens conclusion. |

## Epilogue

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| epilogue | `section.epilogue` | `epilogue` / `doc-epilogue` | `Epilogue Title`, or the code `<epilogue>` | `<epilogue>` |  | An epilogue. |
| epilogue-title | `section.epilogue h*.title` |  | `Epilogue Title` |  | `epilogue` | The heading that opens epilogue. |

## Afterword

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| afterword | `section.afterword` | `afterword` / `doc-afterword` | `Afterword Title`, or the code `<afterword>` | `<afterword>` |  | An afterword. |
| afterword-title | `section.afterword h*.title` |  | `Afterword Title` |  | `afterword` | The heading that opens afterword. |

## Appendix

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| appendix | `section.appendix` | `appendix` / `doc-appendix` | `Appendix Title`, or the code `<appendix>` | `<appendix>` |  | An appendix. |
| appendix-title | `section.appendix h*.title` |  | `Appendix Title` |  | `appendix` | The heading that opens appendix. |
| appendix-number | `section.appendix p.number` |  | `Appendix Number` |  | `appendix` | The number line of an appendix. |

## Endnotes

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| endnotes | `section.endnotes` | `endnotes` / `doc-endnotes` | `Endnotes Title`, or the code `<endnotes>` | `<endnotes>` |  | The collected notes. |
| endnotes-title | `section.endnotes h*.title` |  | `Endnotes Title` |  | `endnotes` | The heading that opens endnotes. |
| endnote-list | `section.endnotes ol.list` |  | `Endnotes List`: `Endnotes Note 1` |  | `endnotes` | The ordered list of endnotes. |
| endnote | `li.endnote` | `endnote` | the code `<endnote>`, or its members' styles (`Endnote Text`) | `<endnote>` |  | One endnote, generated from a Word endnote, in the collected notes or a chapter's own; its first link is a backlink. No role: DPUB-ARIA 1.1 deprecates doc-endnote, and the list's section carries doc-endnotes. |
| endnote-text | `li.endnote p.text` |  | `Endnote Text` |  | `endnote` | The text of an endnote. |

## Glossary

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| glossary | `section.glossary` | `glossary` / `doc-glossary` | `Glossary Title`, or the code `<glossary>` | `<glossary>` |  | The glossary. |
| glossary-title | `section.glossary h*.title` |  | `Glossary Title` |  | `glossary` | The heading that opens glossary. |
| glossary-term | `section.glossary dt.term` | `term` | `Glossary Term` |  | `glossary` | A glossary term. |
| glossary-definition | `section.glossary dd.definition` | `definition` | `Glossary Definition` |  | `glossary` | A glossary term's definition. |

## Bibliography

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| bibliography | `section.bibliography` | `bibliography` / `doc-bibliography` | `Bibliography Title`, or the code `<bibliography>` | `<bibliography>` |  | Works cited. |
| bibliography-title | `section.bibliography h*.title` |  | `Bibliography Title` |  | `bibliography` | The heading that opens bibliography. |
| bibliography-entry | `section.bibliography p.entry` | `biblioentry` | `Bibliography Entry` |  | `bibliography` | One work cited. |

## Contributors

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| contributors | `section.contributors` | `contributors` | `Contributors Title`, or the code `<contributors>` | `<contributors>` |  | Notes on the contributors. |
| contributors-title | `section.contributors h*.title` |  | `Contributors Title` |  | `contributors` | The heading that opens contributors. |

## Index

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| index | `section.index` | `index` / `doc-index` | `Index Title`, or the code `<index>` | `<index>` |  | The index. |
| index-title | `section.index h*.title` |  | `Index Title` |  | `index` | The heading that opens index. |
| index-group | `section.index section.index-group` | `index-group` | `Index Letter`, or the code `<index-group>` | `<index-group>` | `index` | One letter of the index, labelled. |
| index-letter | `section.index h*.letter` |  | `Index Letter` |  | `index` | The heading that opens index group. |
| index-list | `section.index ul.list` |  | `Index List`: `Index Entry 1`, `Index Entry 2`, `Index Entry 3`, `Index Entry 4` |  | `index` | A list of index entries at one level. |
| index-entry | `section.index li.entry` | `index-entry` | the code `<index-entry>` | `<index-entry>` | `index` | An index entry: its text, its locators, and the subentries nested in it as a list. |

## About the Author

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| about-the-author | `section.about-the-author` | `contributors` | `About the Author Title`, or the code `<about-the-author>` | `<about-the-author>` |  | About the author. |
| about-the-author-title | `section.about-the-author h*.title` |  | `About the Author Title` |  | `about-the-author` | The heading that opens about the author. |

## Other Back Matter

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| back-matter | `section.back-matter` | `backmatter` | `Back Matter Title`, or the code `<back-matter>` | `<back-matter>` |  | Any other back matter. |
| back-matter-title | `section.back-matter h*.title` |  | `Back Matter Title` |  | `back-matter` | The heading that opens back matter. |

## Sections and headings

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| section | `section.section` |  | `Head A`, `Head B`, `Head C` or `Head D`, or the code `<section>` | `<section>` |  | An interior section below a chapter, at any depth; its heading is one of the heads, by the editor's choice. |
| head-a | `h*.head-a` |  | `Head A` |  |  | An interior head of rank A; which rank a section takes is the editor's choice, and its depth is its nesting. |
| head-b | `h*.head-b` |  | `Head B` |  |  | An interior head of rank B; which rank a section takes is the editor's choice, and its depth is its nesting. |
| head-c | `h*.head-c` |  | `Head C` |  |  | An interior head of rank C; which rank a section takes is the editor's choice, and its depth is its nesting. |
| head-d | `h*.head-d` |  | `Head D` |  |  | An interior head of rank D; which rank a section takes is the editor's choice, and its depth is its nesting. |

## Title parts

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| number | `span.number` |  |  |  |  | The label and ordinal together, inside a title. |
| label | `span.label` | `label` |  |  |  | The generated word of a title or caption: Chapter, Figure, Table. Generated, never typed. |
| ordinal | `span.ordinal` | `ordinal` |  |  |  | The generated number of a title or caption. Generated, never typed. |
| title-proper | `span.title` | `title` |  |  |  | The title proper inside a numbered title, beside its number. |
| subtitle | `p.subtitle` | `subtitle` / `doc-subtitle` | `Subtitle` |  |  | A section subtitle, inside the section's header. |
| authors | `p.authors` | `contributors` | `Authors` |  |  | One author line of a section or the title page. |

## Boxed matter

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| box | `aside.box` |  | `Box Title`, or the code `<box>` | `<box>` |  | Boxed matter set apart from the running text; labelled uniquely by the generator; heading levels inside continue by default. |
| box-title | `aside.box h*.title` |  | `Box Title` |  | `box` | The heading that opens box. |
| box-text-first | `aside.box p.text-first` |  | `Box Text First` |  | `box` | The first paragraph in a box, or after a heading in one. |
| box-text | `aside.box p.text` |  | `Box Text` |  | `box` | A paragraph in a box. |
| box-list | `aside.box ul.list` |  | `Box List`: `Box List 1` |  | `box` | A bulleted list in a box. |
| conformance | `aside.conformance` |  | `Conformance Title`, or the code `<conformance>` | `<conformance>` |  | What conformance to the standard requires, as numbered statements. |
| conformance-title | `aside.conformance h*.title` |  | `Conformance Title` |  | `conformance` | The heading that opens a conformance statement, when it has one. |
| conformance-text | `aside.conformance p.text` |  | `Conformance Text` |  | `conformance` | A paragraph of a conformance statement. |
| advanced | `aside.advanced` |  | `Advanced Title`, or the code `<advanced>` | `<advanced>` |  | A passage a first reading may skip, marked in the margin in print and by its label in the EPUB. |
| advanced-title | `aside.advanced h*.title` |  | `Advanced Title` |  | `advanced` | The heading that opens a passage a first reading may skip. |
| advanced-text | `aside.advanced p.text` |  | `Advanced Text` |  | `advanced` | A paragraph of a passage a first reading may skip. |
| specimen | `aside.specimen` |  | `Specimen Title`, or the code `<specimen>` | `<specimen>` |  | A vocabulary entry shown in use, in the reference part; it holds whatever flow the entry it shows may sit in. |
| specimen-title | `aside.specimen h*.title` |  | `Specimen Title` |  | `specimen` | The heading that opens a specimen. |

## Pull Quotes

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| pullquote | `aside.pullquote` | `pullquote` / `doc-pullquote` | the code `<pullquote>`, or a break | `<pullquote>` |  | A pull quote, repeating text from the page. |
| pullquote-text | `aside.pullquote p.text` |  | `Pull Quote Text` |  | `pullquote` | A paragraph of pullquote text. |

## Footnotes

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| footnote | `aside.footnote` | `footnote` / `doc-footnote` | the code `<footnote>`, or a break | `<footnote>` |  | A note placed at the foot of the page in print and at the end of the section in EPUB. |
| footnote-text | `aside.footnote p.text` |  | `Footnote Text` |  | `footnote` | A paragraph of footnote text. |

## Paragraphs

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| text-first | `p.text-first` |  | `Text First` |  |  | The first paragraph after a heading or a block, set full out. |
| text | `p.text` |  | `Text` |  |  | An indented body paragraph. |
| text-break | `p.text-break` |  | `Text Break` |  |  | A full-out paragraph after a space break. |
| block | `p.block` |  | `Block` |  |  | An indented block. |
| signature | `p.signature` |  | `Signature` |  |  | A signature at the end of a section, lines by br. |
| source | `p.source` | `credits` / `doc-credits` | `Source` |  |  | A source line. |
| columns | `div.columns` |  | the code `<columns>` | `<columns>` |  | A multi-column block, such as addresses on a copyright page. |
| column | `div.columns div.column` |  | the code `<column>` | `<column>` | `columns` | One column of a multi-column block. |

## Quotes

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| quote | `blockquote` |  | the code `<quote>`, or its members' styles (`Quote Text`) | `<quote>` |  | A block quotation of one or more paragraphs. |
| quote-text | `blockquote p.text` |  | `Quote Text` |  | `quote` | A paragraph of a block quotation. |

## Poetry

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| poetry | `div.poetry` |  | the code `<poetry>`, or its members' styles (`Poetry Title`, `Poetry Line 1`, `Poetry Line 1 Break`, `Poetry Line 2`, `Poetry Line 2 Break`, `Poetry Credits`) | `<poetry>` |  | A poem or a passage of verse, a paragraph to the line; a break line opens a stanza. |
| poetry-title | `div.poetry p.title` |  | `Poetry Title` |  | `poetry` | The title of a poem. |
| poetry-line-1 | `div.poetry p.line-1` |  | `Poetry Line 1` |  | `poetry` | A line of verse. |
| poetry-line-1-break | `div.poetry p.line-1-break` |  | `Poetry Line 1 Break` |  | `poetry` | The first line of a stanza. |
| poetry-line-2 | `div.poetry p.line-2` |  | `Poetry Line 2` |  | `poetry` | An indented line of verse. |
| poetry-line-2-break | `div.poetry p.line-2-break` |  | `Poetry Line 2 Break` |  | `poetry` | The first indented line of a stanza. |
| poetry-credits | `div.poetry p.credits` | `credits` / `doc-credits` | `Poetry Credits` |  | `poetry` | The source of a poem. |

## Dialogue

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| dialogue | `div.dialogue` |  | the code `<dialogue>`, or its members' styles (`Dialogue Title`, `Dialogue Speech 1`, `Dialogue Speech 2`, `Dialogue Speech Break`) | `<dialogue>` |  | A dialogue, a paragraph to the speech. |
| dialogue-title | `div.dialogue p.title` |  | `Dialogue Title` |  | `dialogue` | The title of a dialogue. |
| dialogue-speech-1 | `div.dialogue p.speech-1` |  | `Dialogue Speech 1` |  | `dialogue` | A speech. |
| dialogue-speech-2 | `div.dialogue p.speech-2` |  | `Dialogue Speech 2` |  | `dialogue` | An indented speech. |
| dialogue-speech-break | `div.dialogue p.speech-break` |  | `Dialogue Speech Break` |  | `dialogue` | A speech after a break. |

## Lists

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| list-number | `ol.list-number` |  | `List Number`: `List Number 1`, `List Number 2`, `List Number 3` |  |  | A numbered list. |
| list-alpha-upper | `ol.list-alpha-upper` |  | `List Alpha Upper`: `List Alpha Upper 1`, `List Alpha Upper 2`, `List Alpha Upper 3` |  |  | A list lettered A, B, C. |
| list-alpha-lower | `ol.list-alpha-lower` |  | `List Alpha Lower`: `List Alpha Lower 1`, `List Alpha Lower 2`, `List Alpha Lower 3` |  |  | A list lettered a, b, c. |
| list-roman-upper | `ol.list-roman-upper` |  | `List Roman Upper`: `List Roman Upper 1`, `List Roman Upper 2`, `List Roman Upper 3` |  |  | A list numbered I, II, III. |
| list-roman-lower | `ol.list-roman-lower` |  | `List Roman Lower`: `List Roman Lower 1`, `List Roman Lower 2`, `List Roman Lower 3` |  |  | A list numbered i, ii, iii. |
| list-legal | `ol.list-legal` |  | `List Legal`: `List Legal 1`, `List Legal 2`, `List Legal 3` |  |  | A list numbered 1, 1.1, 1.1.1. |
| list-legal-number | `span.list-legal-number` |  |  |  |  | A hand-set legal number, emitted by a renderer for a target without CSS counters. Generated, never typed. |
| list-unnumbered | `ol.list-unnumbered` |  | `List Unnumbered`: `List Unnumbered 1`, `List Unnumbered 2`, `List Unnumbered 3` |  |  | An ordered list whose numbers are not shown. |
| list | `ul.list` |  | `List`: `List 1`, `List 2`, `List 3` |  |  | An unordered list with no marker. |
| list-bullet | `ul.list-bullet` |  | `List Bullet`: `List Bullet 1`, `List Bullet 2`, `List Bullet 3` |  |  | A bulleted list. |
| list-definition | `dl.list-definition` |  | `List Definition` |  |  | A stacked term list. |
| list-term | `dl.list-term` |  | `List Term` |  |  | A two-column term list. |

## Figures

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| figure | `figure.figure` |  | the code `<figure>`, or its members' styles (`Figure Caption`, `Figure Media`, `Figure Alt`, `Figure Credits`, `Figure Note`) | `<figure>` |  | A figure: one image and its caption; never a table. |
| figure-caption | `figure.figure figcaption.caption` |  | `Figure Caption` |  | `figure` | The caption of a figure, with its label and number. |
| figure-media | `figure.figure p.media` |  | `Figure Media` |  | `figure` | The paragraph that holds the figure's image. |
| figure-alt | `figure.figure p.alt` |  | `Figure Alt` |  | `figure` | The alternative text, as typed in the manuscript; the converter moves it to the image's alt. |
| figure-credits | `figure.figure p.credits` | `credits` / `doc-credits` | `Figure Credits` |  | `figure` | The credit line of a figure. |
| figure-note | `figure.figure p.note` |  | `Figure Note` |  | `figure` | A note under a figure. |
| long-description | `details` |  | the code `<long-description>`, or its members' styles (`Long Description Text`) | `<long-description>` |  | A figure's long description, immediately after the figure, which points at it with aria-details. |
| long-description-text | `details p.text` |  | `Long Description Text` |  | `long-description` | A paragraph of a long description. |

## Images

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| image | `img` |  | the code `<image>` | `<image>` |  | An image: alt always; empty alt only when presentational; no title. |
| image-inline | `img.image-inline` |  | the code `<image-inline>` | `<image-inline>` |  | An image in the line of text. |
| image-left | `img.image-left` |  | the code `<image-left>` | `<image-left>` |  | An image floated left. |
| image-right | `img.image-right` |  | the code `<image-right>` | `<image-right>` |  | An image floated right. |

## Tables

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| table-skip | `p.table-skip` |  |  |  |  | The skip link before a table, to an id after it. Generated. |
| table-figure | `figure.table` |  | the code `<table-figure>`, or its members' styles (`Table Caption`, `Table Head`, `Table Subhead`, `Table Text`, `Table Credits`, `Table Note`) | `<table-figure>` |  | A table with its caption. |
| table-caption | `figure.table figcaption.caption` |  | `Table Caption` |  | `table-figure` | The caption of a table, with its label and number. |
| table-wrapper | `figure.table div.table` |  | the code `<table-wrapper>` | `<table-wrapper>` | `table-figure` | The scrollable wrapper around a data table, focusable so it scrolls from the keyboard. |
| table | `table` | `table` | `Table` |  |  | A data table, in its wrapper; thead and tbody as row groups; header cells scoped. |
| header-cell | `th` |  |  |  |  | A header cell, scoped by the algorithm: colgroup, rowgroup, row or col. |
| data-cell | `td` |  |  |  |  | A data cell. |
| table-head | `figure.table p.head` |  | `Table Head` |  | `table-figure` | A paragraph in a header cell. |
| table-subhead | `figure.table p.subhead` |  | `Table Subhead` |  | `table-figure` | A subheading paragraph in a cell. |
| table-text | `figure.table p.text` |  | `Table Text` |  | `table-figure` | A paragraph in a data cell. |
| table-credits | `figure.table p.credits` | `credits` / `doc-credits` | `Table Credits` |  | `table-figure` | The credit line of a table. |
| table-note | `figure.table p.note` |  | `Table Note` |  | `table-figure` | A note under a table. |

## Audio and Video

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| audio-figure | `figure.audio` |  | the code `<audio-figure>`, or its members' styles (`Audio Caption`) | `<audio-figure>` |  | A sound recording with its caption, listed in the list of audio; the recording's transcript follows it inside the figure. |
| audio-caption | `figure.audio figcaption.caption` |  | `Audio Caption` |  | `audio-figure` | The caption of a recording, with its label and number. |
| video-figure | `figure.video` |  | the code `<video-figure>`, or its members' styles (`Video Caption`) | `<video-figure>` |  | A video with its caption, listed in the list of video; the video's transcript follows it inside the figure. |
| video-caption | `figure.video figcaption.caption` |  | `Video Caption` |  | `video-figure` | The caption of a video, with its label and number. |
| audio | `audio` |  | the code `<audio>` | `<audio>` |  | A sound recording with the reading system's controls; its transcript follows it, named by aria-details, and the list of audio links it. |
| video | `video` |  | the code `<video>` | `<video>` |  | A video with the reading system's controls, a poster and captions; its transcript follows it, named by aria-details, and the list of video links it. |
| media-track | `track` |  | the code `<media-track>` | `<media-track>` |  | A video's timed text track: WebVTT, kind captions, with srclang and label. |
| transcript | `details.transcript` |  | the code `<transcript>` | `<transcript>` |  | The transcript of an audio or video item, immediately after it, which names it with aria-details; its summary says what it transcribes. |

## Equations

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| equation | `math:math` |  | the code `<equation>` | `<equation>` |  | An equation in MathML, display block or inline, with alttext; the source of every rendering. |
| block-equation | `p.block-equation` |  | `Block Equation` |  |  | A display equation: a MathML math element, display block. |
| equation-inline | `span.equation-inline` |  | `Equation Inline` |  |  | An inline equation: a MathML math element, display inline. |

## Inline styles

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| emphasis | `i` |  | `Emphasis` |  |  | Emphasis (italic). |
| strong | `b` |  | `Strong` |  |  | Strong (bold). |
| superscript | `sup` |  | `Superscript` |  |  | Superscript. |
| subscript | `sub` |  | `Subscript` |  |  | Subscript. |
| small-caps | `span.small-caps` |  | `Small Caps` |  |  | Small capitals. |
| citation | `cite` |  | `Citation` |  |  | The title of a cited work. |
| language | `span.lang` |  |  |  |  | A run in another language than its surroundings that carries no character style; a styled run states its language on its own element. From a manuscript, a run's proofing language is kept only where it differs from the document's language. |
| right-to-left | `span.rtl` |  |  |  |  | A right-to-left run that carries no character style, followed by a left-to-right mark where needed; a styled run states its direction on its own element. |

## Links and references

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| link | `a` |  |  |  |  | A link; internal links are fragment-only within a file and resolve. No class: a link's look is its context's. A cross-reference is a link that states, in bps:format, how its text is filled from its target: its title, its number or its page. |
| url | `span.url` |  | `URL` |  |  | An external URL's text, inside its link, so a long URL can break. |
| note-ref | `span.note-reference` |  | `Note Reference` |  |  | The in-text note reference, holding the link to the note. |

## Markers

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| anchor | `span.anchor` |  |  |  |  | A link target that is a point and not an element, with the id a link names and no content: a Word bookmark, an InDesign hyperlink destination. |
| pagebreak | `span.pagebreak` | `pagebreak` / `doc-pagebreak` |  |  |  | The print page marker, empty, labelled with the bare folio. Produced by the return path, never typed. |

## Code

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| code-listing | `pre.code-listing` |  | `Code Listing` |  |  | Program text or markup, set as it is written, line for line; its language in data-language. |
| listing | `figure.listing` |  | the code `<listing>`, or its members' styles (`Listing Caption`) | `<listing>` |  | A numbered, captioned code listing: one code listing and its caption, listed with the figures. |
| listing-caption | `figure.listing figcaption.caption` |  | `Listing Caption` |  | `listing` | The caption of a listing, with its label and number. |
| code-inline | `code` |  | `Code` |  |  | Code in the running text: a value, an expression, a command. |
| code-name | `code.code-name` |  | `Code Name` |  |  | The name of an element, attribute, class, field, check or style, in the running text. |
| code-path | `code.code-path` |  | `Code Path` |  |  | A file or directory path, in the running text. |

## Terms and excerpts

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| term | `dfn` |  | `Term` |  |  | The defining instance of a term, linked to its glossary entry where the glossary has one. |
| specification-excerpt | `blockquote.specification` |  | the code `<specification-excerpt>`, or its members' styles (`Specification Text`) | `<specification-excerpt>` |  | Words quoted from a public specification, with its address in cite and a closing source paragraph naming it. |
| specification-text | `blockquote.specification p.text` |  | `Specification Text` |  | `specification-excerpt` | A paragraph of a specification excerpt. |

