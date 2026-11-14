<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# Vocabulary reference

The parts of a book that `book-production-press 0.2.0` names: what each means, how it is carried in XHTML, and the style an editor or typesetter uses for it. For vendors, editors and the course; the schema pages (`schema/`) have the detail.

**Selector** is the entry's container's element and class, then its own; a heading's element is its depth, `h1` to `h6`, written `h*`. **Word style** and **InDesign style** are the entry's own style, spelled under its container's feature; a section, a group or an object has no style of its own, only the feature its members' styles are spelled under. **Attributes** are what the element carries beyond its class, `epub:type` and `role`. **Structure** is what it opens with, contains and is listed in. **Within** is the container it occurs inside. **Levels** are a list's paragraph styles by depth.

## Cover

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| cover | The cover document, first in the spine and not linear; one image. | `section.cover` |  |  |  |  | `aria-label` or `aria-labelledby` | contains `cover-image` |  |  |
| cover-image | The cover image, in a paragraph of the cover document. | `img.cover` |  |  | `cover` | `doc-cover` |  |  |  |  |

## Endorsements page

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| endorsements | The praise page. | `section.endorsements` | feature `Endorsements` | feature `Endorsements` | `frontmatter` |  | `aria-label` or `aria-labelledby` | opens with `endorsements-title` |  |  |
| endorsements-title | The heading that opens endorsements. | `section.endorsements h*.title` | `Endorsements Title` | `Endorsements Title` |  |  |  |  | `endorsements` |  |
| endorsement-text | One endorsement. | `section.endorsements p.text` | `Endorsements Text` | `Endorsements Text` |  |  |  |  | `endorsements` |  |
| endorsement-credits | Who gave an endorsement. | `section.endorsements p.credits` | `Endorsements Credits` | `Endorsements Credits` | `credits` | `doc-credits` |  |  | `endorsements` |  |

## Half-title page

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| half-title | The half-title page. | `section.half-title` | feature `Half Title` | feature `Half Title` | `halftitlepage` |  | `aria-label` or `aria-labelledby` |  |  |  |
| half-title-text | A paragraph of half title text. | `section.half-title p.text` | `Half Title Text` | `Half Title Text` |  |  |  |  | `half-title` |  |

## Series page

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| series-page | The list of the series the book belongs to; precedes the title page. | `section.series-page` | feature `Series Page` | feature `Series Page` | `seriespage` |  | `aria-label` or `aria-labelledby` | opens with `series-page-title` |  |  |
| series-page-title | The heading that opens series page. | `section.series-page h*.title` | `Series Page Title` | `Series Page Title` |  |  |  |  | `series-page` |  |

## Title page

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| title-page | The title page: title, subtitle, edition, authors, publisher. | `section.title-page` | feature `Title Page` | feature `Title Page` | `titlepage` |  | `aria-label` or `aria-labelledby` | opens with `title-page-title` |  |  |
| title-page-title | The heading that opens title page. | `section.title-page h*.title` | `Title Page Title` | `Title Page Title` |  |  |  |  | `title-page` |  |
| title-page-edition | The edition line of the title page. | `section.title-page p.edition` | `Title Page Edition` | `Title Page Edition` |  |  |  |  | `title-page` |  |
| title-page-publisher | The publisher line of the title page. | `section.title-page p.publisher` | `Title Page Publisher` | `Title Page Publisher` |  |  |  |  | `title-page` |  |

## Copyright page

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| copyright | The copyright page; front or back by the house's choice. | `section.copyright` | feature `Copyright` | feature `Copyright` | `copyright-page` |  | `aria-label` or `aria-labelledby` | opens with `copyright-title`; holds only `copyright-text`, `copyright-head`, `copyright-break`, `notice`, `cip`, `colophon`, `columns`, `pagebreak` |  |  |
| copyright-title | The heading that opens copyright. | `section.copyright h*.title` | `Copyright Title` | `Copyright Title` |  |  |  |  | `copyright` |  |
| copyright-text | A paragraph of the copyright page. | `section.copyright p.text` | `Copyright Text` | `Copyright Text` |  |  |  |  | `copyright` |  |
| copyright-head | A run-in head on the copyright page. | `section.copyright p.head` | `Copyright Head` | `Copyright Head` |  |  |  |  | `copyright` |  |
| copyright-break | A copyright paragraph after a space break, full out. | `section.copyright p.break` | `Copyright Break` | `Copyright Break` |  |  |  |  | `copyright` |  |
| notice | The publisher's notice, within the copyright page. | `section.copyright section.notice` |  |  | `notice` | `doc-notice` | `aria-label` or `aria-labelledby` |  | `copyright` |  |
| copyright-notice | A paragraph of the copyright page's notice. | `section.copyright p.notice` | `Copyright Notice` | `Copyright Notice` |  |  |  |  | `copyright` |  |
| cip | The cataloguing-in-publication data, within the copyright page. | `section.copyright section.cip` |  |  |  |  | `aria-label` or `aria-labelledby` |  | `copyright` |  |
| copyright-cip | A paragraph of the copyright page's cataloguing-in-publication data. | `section.copyright p.cip` | `Copyright CIP` | `Copyright CIP` |  |  |  |  | `copyright` |  |
| colophon | The colophon, within the copyright page. | `section.copyright section.colophon` |  |  | `colophon` | `doc-colophon` | `aria-label` or `aria-labelledby` |  | `copyright` |  |
| copyright-colophon | A paragraph of the copyright page's colophon. | `section.copyright p.colophon` | `Copyright Colophon` | `Copyright Colophon` |  |  |  |  | `copyright` |  |

## Dedication page

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| dedication | The dedication; follows the title page. | `section.dedication` | feature `Dedication` | feature `Dedication` | `dedication` | `doc-dedication` | `aria-label` or `aria-labelledby` |  |  |  |
| dedication-text | A paragraph of dedication text. | `section.dedication p.text` | `Dedication Text` | `Dedication Text` |  |  |  |  | `dedication` |  |

## Epigraph page

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| epigraph-page | The book's epigraph, on a page of its own in the front matter. | `section.epigraph-page` | feature `Epigraph Page` | feature `Epigraph Page` | `epigraph` | `doc-epigraph` | `aria-label` or `aria-labelledby` |  |  |  |
| epigraph-page-text | A paragraph of the epigraph page. | `section.epigraph-page p.text` | `Epigraph Page Text` | `Epigraph Page Text` |  |  |  |  | `epigraph-page` |  |
| epigraph-page-credits | The source of the epigraph page's quotation. | `section.epigraph-page p.credits` | `Epigraph Page Credits` | `Epigraph Page Credits` | `credits` | `doc-credits` |  |  | `epigraph-page` |  |

## Contents page

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| toc | The contents. | `nav.toc` | feature `TOC` | feature `TOC` | `toc` | `doc-toc` | `aria-label` or `aria-labelledby` | opens with `toc-title`; contains `toc-list`; holds only `toc-list` |  |  |
| toc-title | The heading that opens toc. | `nav.toc h*.title` | `TOC Title` | `TOC Title` |  |  |  |  | `toc` |  |
| toc-list | The ordered list of contents items. | `nav.toc ol.list` | `TOC List` | `TOC List` |  |  |  |  | `toc` | 1: `TOC Level 1` (``); 2: `TOC Level 2` (``) |
| toc-front | A front-matter item in the contents. | `nav.toc li.front` | `TOC Front` | `TOC Front` |  |  |  |  | `toc` |  |
| toc-part | A part in the contents. | `nav.toc li.part` | `TOC Part` | `TOC Part` |  |  |  |  | `toc` |  |
| toc-authors | A chapter's authors, inside a contents item. | `nav.toc span.authors` | `TOC Authors` | `TOC Authors` |  |  |  |  | `toc` |  |
| toc-back | A back-matter item in the contents. | `nav.toc li.back` | `TOC Back` | `TOC Back` |  |  |  |  | `toc` |  |

## Lists of illustrations, tables, audio, video

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| loi | The list of illustrations, required when numbered figures exist. | `nav.loi` | feature `LOI` | feature `LOI` | `loi` |  | `aria-label` or `aria-labelledby` | opens with `loi-title` |  |  |
| loi-title | The heading that opens loi. | `nav.loi h*.title` | `LOI Title` | `LOI Title` |  |  |  |  | `loi` |  |
| lot | The list of tables, required when numbered tables exist. | `nav.lot` | feature `LOT` | feature `LOT` | `lot` |  | `aria-label` or `aria-labelledby` | opens with `lot-title` |  |  |
| lot-title | The heading that opens lot. | `nav.lot h*.title` | `LOT Title` | `LOT Title` |  |  |  |  | `lot` |  |
| loa | The list of audio. | `nav.loa` | feature `LOA` | feature `LOA` | `loa` |  | `aria-label` or `aria-labelledby` | opens with `loa-title` |  |  |
| loa-title | The heading that opens loa. | `nav.loa h*.title` | `LOA Title` | `LOA Title` |  |  |  |  | `loa` |  |
| lov | The list of video. | `nav.lov` | feature `LOV` | feature `LOV` | `lov` |  | `aria-label` or `aria-labelledby` | opens with `lov-title` |  |  |
| lov-title | The heading that opens lov. | `nav.lov h*.title` | `LOV Title` | `LOV Title` |  |  |  |  | `lov` |  |

## Foreword

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| foreword | A foreword. | `section.foreword` | feature `Foreword` | feature `Foreword` | `foreword` | `doc-foreword` | `aria-label` or `aria-labelledby` | opens with `foreword-title` |  |  |
| foreword-title | The heading that opens foreword. | `section.foreword h*.title` | `Foreword Title` | `Foreword Title` |  |  |  |  | `foreword` |  |

## Preface

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| preface | A preface. | `section.preface` | feature `Preface` | feature `Preface` | `preface` | `doc-preface` | `aria-label` or `aria-labelledby` | opens with `preface-title` |  |  |
| preface-title | The heading that opens preface. | `section.preface h*.title` | `Preface Title` | `Preface Title` |  |  |  |  | `preface` |  |

## Acknowledgements

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| acknowledgements | The acknowledgements. | `section.acknowledgements` | feature `Acknowledgements` | feature `Acknowledgements` | `acknowledgments` | `doc-acknowledgments` | `aria-label` or `aria-labelledby` | opens with `acknowledgements-title` |  |  |
| acknowledgements-title | The heading that opens acknowledgements. | `section.acknowledgements h*.title` | `Acknowledgements Title` | `Acknowledgements Title` |  |  |  |  | `acknowledgements` |  |

## Introduction

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| introduction | An introduction. | `section.introduction` | feature `Introduction` | feature `Introduction` | `introduction` | `doc-introduction` | `aria-label` or `aria-labelledby` | opens with `introduction-title` |  |  |
| introduction-title | The heading that opens introduction. | `section.introduction h*.title` | `Introduction Title` | `Introduction Title` |  |  |  |  | `introduction` |  |

## Abbreviations

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| abbreviations | A list of abbreviations as a term list. | `section.abbreviations` | feature `Abbreviations` | feature `Abbreviations` | `glossary` | `doc-glossary` | `aria-label` or `aria-labelledby` | opens with `abbreviations-title` |  |  |
| abbreviations-title | The heading that opens abbreviations. | `section.abbreviations h*.title` | `Abbreviations Title` | `Abbreviations Title` |  |  |  |  | `abbreviations` |  |

## Chronology

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| chronology | A chronology. | `section.chronology` | feature `Chronology` | feature `Chronology` | `frontmatter` |  | `aria-label` or `aria-labelledby` | opens with `chronology-title` |  |  |
| chronology-title | The heading that opens chronology. | `section.chronology h*.title` | `Chronology Title` | `Chronology Title` |  |  |  |  | `chronology` |  |

## Other Front Matter

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| front-matter | Any other front matter. | `section.front-matter` | feature `Front Matter` | feature `Front Matter` | `frontmatter` |  | `aria-label` or `aria-labelledby` | opens with `front-matter-title` |  |  |
| front-matter-title | The heading that opens front matter. | `section.front-matter h*.title` | `Front Matter Title` | `Front Matter Title` |  |  |  |  | `front-matter` |  |

## Prologue

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| prologue | A prologue. | `section.prologue` | feature `Prologue` | feature `Prologue` | `prologue` | `doc-prologue` | `aria-label` or `aria-labelledby` | opens with `prologue-title` |  |  |
| prologue-title | The heading that opens prologue. | `section.prologue h*.title` | `Prologue Title` | `Prologue Title` |  |  |  |  | `prologue` |  |

## Part

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| part | A part. In the base, parts and chapters stand side by side at the top level and the nav nests chapters under parts (flat hierarchy). | `section.part` | feature `Part` | feature `Part` | `part` | `doc-part` | `aria-label` or `aria-labelledby` | opens with `part-title` |  |  |
| part-title | The heading that opens part. | `section.part h*.title` | `Part Title` | `Part Title` |  |  |  |  | `part` |  |
| part-number | The number line of a part opener. | `section.part p.number` | `Part Number` | `Part Number` |  |  |  |  | `part` |  |
| part-toc | A part's own contents list, inside its header. | `section.part nav.part-toc` | feature `Part TOC` | feature `Part TOC` |  |  | `aria-label` or `aria-labelledby` | may open with `part-toc-title`; holds only `toc-list` | `part` |  |
| part-toc-title | The heading that opens part toc. | `section.part nav.part-toc h*.title` | `Part TOC Title` | `Part TOC Title` |  |  |  |  | `part-toc` |  |
| part-toc-list | The list of a part's contents. | `section.part nav.part-toc ol.list` | `Part TOC List` | `Part TOC List` |  |  |  |  | `part-toc` | 1: `Part TOC Level 1` (``) |

## Chapter

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| chapter | A chapter; a numbered chapter's title carries the number group. | `section.chapter` | feature `Chapter` | feature `Chapter` | `chapter` | `doc-chapter` | `aria-label` or `aria-labelledby` | opens with `chapter-title` |  |  |
| chapter-title | The heading that opens chapter. | `section.chapter h*.title` | `Chapter Title` | `Chapter Title` |  |  |  |  | `chapter` |  |
| chapter-number | The number line of a chapter opener. | `section.chapter p.number` | `Chapter Number` | `Chapter Number` |  |  |  |  | `chapter` |  |

## Chapter Epigraph

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| epigraph | A chapter epigraph, under the chapter title; a quotation of one or more paragraphs and its source. | `section.chapter blockquote.epigraph` | feature `Epigraph` | feature `Epigraph` | `epigraph` | `doc-epigraph` |  |  | `chapter` |  |
| epigraph-text | A paragraph of a chapter epigraph. | `section.chapter blockquote.epigraph p.text` | `Epigraph Text` | `Epigraph Text` |  |  |  |  | `epigraph` |  |
| epigraph-credits | The source of a chapter epigraph. | `section.chapter blockquote.epigraph p.credits` | `Epigraph Credits` | `Epigraph Credits` | `credits` | `doc-credits` |  |  | `epigraph` |  |

## Chapter Endnotes

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| chapter-endnotes | A chapter's own notes, at its end. | `section.chapter section.chapter-endnotes` | feature `Chapter Endnotes` | feature `Chapter Endnotes` | `endnotes` | `doc-endnotes` | `aria-label` or `aria-labelledby` | opens with `chapter-endnotes-title`; contains `chapter-endnotes-list` | `chapter` |  |
| chapter-endnotes-title | The heading that opens chapter endnotes. | `section.chapter section.chapter-endnotes h*.title` | `Chapter Endnotes Title` | `Chapter Endnotes Title` |  |  |  |  | `chapter-endnotes` |  |
| chapter-endnotes-list | The ordered list of a chapter's notes; each item is an endnote. | `section.chapter section.chapter-endnotes ol.list` | `Chapter Endnotes List` | `Chapter Endnotes List` |  |  |  |  | `chapter-endnotes` | 1: `Chapter Endnotes Note 1` (decimal `%1.`) |

## Chapter References

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| chapter-references | A chapter's references. | `section.chapter section.chapter-references` | feature `Chapter References` | feature `Chapter References` | `bibliography` | `doc-bibliography` | `aria-label` or `aria-labelledby` | opens with `chapter-references-title` | `chapter` |  |
| chapter-references-title | The heading that opens chapter references. | `section.chapter section.chapter-references h*.title` | `Chapter References Title` | `Chapter References Title` |  |  |  |  | `chapter-references` |  |
| chapter-references-entry | One work in a chapter's references. | `section.chapter section.chapter-references p.entry` | `Chapter References Entry` | `Chapter References Entry` | `biblioentry` |  |  |  | `chapter-references` |  |

## Conclusion

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| conclusion | A conclusion. | `section.conclusion` | feature `Conclusion` | feature `Conclusion` | `conclusion` | `doc-conclusion` | `aria-label` or `aria-labelledby` | opens with `conclusion-title` |  |  |
| conclusion-title | The heading that opens conclusion. | `section.conclusion h*.title` | `Conclusion Title` | `Conclusion Title` |  |  |  |  | `conclusion` |  |

## Epilogue

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| epilogue | An epilogue. | `section.epilogue` | feature `Epilogue` | feature `Epilogue` | `epilogue` | `doc-epilogue` | `aria-label` or `aria-labelledby` | opens with `epilogue-title` |  |  |
| epilogue-title | The heading that opens epilogue. | `section.epilogue h*.title` | `Epilogue Title` | `Epilogue Title` |  |  |  |  | `epilogue` |  |

## Afterword

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| afterword | An afterword. | `section.afterword` | feature `Afterword` | feature `Afterword` | `afterword` | `doc-afterword` | `aria-label` or `aria-labelledby` | opens with `afterword-title` |  |  |
| afterword-title | The heading that opens afterword. | `section.afterword h*.title` | `Afterword Title` | `Afterword Title` |  |  |  |  | `afterword` |  |

## Appendix

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| appendix | An appendix. | `section.appendix` | feature `Appendix` | feature `Appendix` | `appendix` | `doc-appendix` | `aria-label` or `aria-labelledby` | opens with `appendix-title` |  |  |
| appendix-title | The heading that opens appendix. | `section.appendix h*.title` | `Appendix Title` | `Appendix Title` |  |  |  |  | `appendix` |  |
| appendix-number | The number line of an appendix. | `section.appendix p.number` | `Appendix Number` | `Appendix Number` |  |  |  |  | `appendix` |  |

## Endnotes

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| endnotes | The collected notes. | `section.endnotes` | feature `Endnotes` | feature `Endnotes` | `endnotes` | `doc-endnotes` | `aria-label` or `aria-labelledby` | opens with `endnotes-title`; contains `endnote-list` |  |  |
| endnotes-title | The heading that opens endnotes. | `section.endnotes h*.title` | `Endnotes Title` | `Endnotes Title` |  |  |  |  | `endnotes` |  |
| endnote-list | The ordered list of endnotes. | `section.endnotes ol.list` | `Endnotes List` | `Endnotes List` |  |  |  |  | `endnotes` | 1: `Endnotes Note 1` (decimal `%1.`) |
| endnote | One endnote, generated from a Word endnote, in the collected notes or a chapter's own; its first link is a backlink. No role: DPUB-ARIA 1.1 deprecates doc-endnote, and the list's section carries doc-endnotes. | `li.endnote` | feature `Endnote` | feature `Endnote` | `endnote` |  |  |  |  |  |
| endnote-text | The text of an endnote. | `li.endnote p.text` | `Endnote Text` | `Endnote Text` |  |  |  |  | `endnote` |  |

## Glossary

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| glossary | The glossary. | `section.glossary` | feature `Glossary` | feature `Glossary` | `glossary` | `doc-glossary` | `aria-label` or `aria-labelledby` | opens with `glossary-title` |  |  |
| glossary-title | The heading that opens glossary. | `section.glossary h*.title` | `Glossary Title` | `Glossary Title` |  |  |  |  | `glossary` |  |
| glossary-term | A glossary term. | `section.glossary dt.term` | `Glossary Term` | `Glossary Term` |  | `term` |  |  | `glossary` |  |
| glossary-definition | A glossary term's definition. | `section.glossary dd.definition` | `Glossary Definition` | `Glossary Definition` |  | `definition` |  |  | `glossary` |  |

## Bibliography

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| bibliography | Works cited. | `section.bibliography` | feature `Bibliography` | feature `Bibliography` | `bibliography` | `doc-bibliography` | `aria-label` or `aria-labelledby` | opens with `bibliography-title` |  |  |
| bibliography-title | The heading that opens bibliography. | `section.bibliography h*.title` | `Bibliography Title` | `Bibliography Title` |  |  |  |  | `bibliography` |  |
| bibliography-entry | One work cited. | `section.bibliography p.entry` | `Bibliography Entry` | `Bibliography Entry` | `biblioentry` |  |  |  | `bibliography` |  |

## Contributors

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| contributors | Notes on the contributors. | `section.contributors` | feature `Contributors` | feature `Contributors` | `contributors` |  | `aria-label` or `aria-labelledby` | opens with `contributors-title` |  |  |
| contributors-title | The heading that opens contributors. | `section.contributors h*.title` | `Contributors Title` | `Contributors Title` |  |  |  |  | `contributors` |  |

## Index

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| index | The index. | `section.index` | feature `Index` | feature `Index` | `index` | `doc-index` | `aria-label` or `aria-labelledby` | opens with `index-title`; holds only `index-group`, `index-list`, `pagebreak` |  |  |
| index-title | The heading that opens index. | `section.index h*.title` | `Index Title` | `Index Title` |  |  |  |  | `index` |  |
| index-group | One letter of the index, labelled. | `section.index section.index-group` |  |  | `index-group` |  | `aria-label` or `aria-labelledby` | opens with `index-letter` | `index` |  |
| index-letter | The heading that opens index group. | `section.index h*.letter` | `Index Letter` | `Index Letter` |  |  |  |  | `index` |  |
| index-list | A list of index entries at one level. | `section.index ul.list` | `Index List` | `Index List` |  |  |  |  | `index` | 1: `Index Entry 1` (``); 2: `Index Entry 2` (``); 3: `Index Entry 3` (``); 4: `Index Entry 4` (``) |
| index-entry | An index entry: its text, its locators, and the subentries nested in it as a list. | `section.index li.entry` |  |  | `index-entry` |  |  |  | `index` |  |

## About the Author

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| about-the-author | About the author. | `section.about-the-author` | feature `About the Author` | feature `About the Author` | `contributors` |  | `aria-label` or `aria-labelledby` | opens with `about-the-author-title` |  |  |
| about-the-author-title | The heading that opens about the author. | `section.about-the-author h*.title` | `About the Author Title` | `About the Author Title` |  |  |  |  | `about-the-author` |  |

## Other Back Matter

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| back-matter | Any other back matter. | `section.back-matter` | feature `Back Matter` | feature `Back Matter` | `backmatter` |  | `aria-label` or `aria-labelledby` | opens with `back-matter-title` |  |  |
| back-matter-title | The heading that opens back matter. | `section.back-matter h*.title` | `Back Matter Title` | `Back Matter Title` |  |  |  |  | `back-matter` |  |

## Sections and headings

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| section | An interior section below a chapter, at any depth; its heading is one of the heads, by the editor's choice. | `section.section` |  |  |  |  | `aria-label` or `aria-labelledby` | opens with `head-a`, `head-b`, `head-c` or `head-d` |  |  |
| head-a | An interior head of rank A; which rank a section takes is the editor's choice, and its depth is its nesting. | `h*.head-a` | `Head A` | `Head A` |  |  |  |  |  |  |
| head-b | An interior head of rank B; which rank a section takes is the editor's choice, and its depth is its nesting. | `h*.head-b` | `Head B` | `Head B` |  |  |  |  |  |  |
| head-c | An interior head of rank C; which rank a section takes is the editor's choice, and its depth is its nesting. | `h*.head-c` | `Head C` | `Head C` |  |  |  |  |  |  |
| head-d | An interior head of rank D; which rank a section takes is the editor's choice, and its depth is its nesting. | `h*.head-d` | `Head D` | `Head D` |  |  |  |  |  |  |

## Title parts

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| number | The label and ordinal together, inside a title. | `span.number` |  |  |  |  |  | contains `ordinal` |  |  |
| label | The generated word of a title or caption: Chapter, Figure, Table. Generated, never typed. | `span.label` |  |  | `label` |  |  |  |  |  |
| ordinal | The generated number of a title or caption. Generated, never typed. | `span.ordinal` |  |  | `ordinal` |  |  |  |  |  |
| title-proper | The title proper inside a numbered title, beside its number. | `span.title` |  |  | `title` |  |  |  |  |  |
| subtitle | A section subtitle, inside the section's header. | `p.subtitle` | `Subtitle` | `Subtitle` | `subtitle` | `doc-subtitle` |  |  |  |  |
| authors | One author line of a section or the title page. | `p.authors` | `Authors` | `Authors` | `contributors` |  |  |  |  |  |

## Boxed matter

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| box | Boxed matter set apart from the running text; labelled uniquely by the generator; heading levels inside continue by default. | `aside.box` | feature `Box` | feature `Box` |  |  | `aria-label` or `aria-labelledby` | may open with `box-title` |  |  |
| box-title | The heading that opens box. | `aside.box h*.title` | `Box Title` | `Box Title` |  |  |  |  | `box` |  |
| box-text-first | The first paragraph in a box, or after a heading in one. | `aside.box p.text-first` | `Box Text First` | `Box Text First` |  |  |  |  | `box` |  |
| box-text | A paragraph in a box. | `aside.box p.text` | `Box Text` | `Box Text` |  |  |  |  | `box` |  |
| box-list | A bulleted list in a box. | `aside.box ul.list` | `Box List` | `Box List` |  |  |  |  | `box` | 1: `Box List 1` (`•`) |
| conformance | What conformance to the standard requires, as numbered statements. | `aside.conformance` | feature `Conformance` | feature `Conformance` |  |  | `aria-label` or `aria-labelledby` | may open with `conformance-title` |  |  |
| conformance-title | The heading that opens a conformance statement, when it has one. | `aside.conformance h*.title` | `Conformance Title` | `Conformance Title` |  |  |  |  | `conformance` |  |
| conformance-text | A paragraph of a conformance statement. | `aside.conformance p.text` | `Conformance Text` | `Conformance Text` |  |  |  |  | `conformance` |  |
| advanced | A passage a first reading may skip, marked in the margin in print and by its label in the EPUB. | `aside.advanced` | feature `Advanced` | feature `Advanced` |  |  | `aria-label` or `aria-labelledby` | may open with `advanced-title` |  |  |
| advanced-title | The heading that opens a passage a first reading may skip. | `aside.advanced h*.title` | `Advanced Title` | `Advanced Title` |  |  |  |  | `advanced` |  |
| advanced-text | A paragraph of a passage a first reading may skip. | `aside.advanced p.text` | `Advanced Text` | `Advanced Text` |  |  |  |  | `advanced` |  |
| specimen | A vocabulary entry shown in use, in the reference part; it holds whatever flow the entry it shows may sit in. | `aside.specimen` | feature `Specimen` | feature `Specimen` |  |  | `aria-label` or `aria-labelledby` | may open with `specimen-title` |  |  |
| specimen-title | The heading that opens a specimen. | `aside.specimen h*.title` | `Specimen Title` | `Specimen Title` |  |  |  |  | `specimen` |  |

## Pull Quotes

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| pullquote | A pull quote, repeating text from the page. | `aside.pullquote` | feature `Pull Quote` | feature `Pull Quote` | `pullquote` | `doc-pullquote` | `aria-label` or `aria-labelledby` |  |  |  |
| pullquote-text | A paragraph of pullquote text. | `aside.pullquote p.text` | `Pull Quote Text` | `Pull Quote Text` |  |  |  |  | `pullquote` |  |

## Footnotes

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| footnote | A note placed at the foot of the page in print and at the end of the section in EPUB. | `aside.footnote` | feature `Footnote` | feature `Footnote` | `footnote` | `doc-footnote` |  |  |  |  |
| footnote-text | A paragraph of footnote text. | `aside.footnote p.text` | `Footnote Text` | `Footnote Text` |  |  |  |  | `footnote` |  |

## Paragraphs

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| text-first | The first paragraph after a heading or a block, set full out. | `p.text-first` | `Text First` | `Text First` |  |  |  |  |  |  |
| text | An indented body paragraph. | `p.text` | `Text` | `Text` |  |  |  |  |  |  |
| text-break | A full-out paragraph after a space break. | `p.text-break` | `Text Break` | `Text Break` |  |  |  |  |  |  |
| block | An indented block. | `p.block` | `Block` | `Block` |  |  |  |  |  |  |
| signature | A signature at the end of a section, lines by br. | `p.signature` | `Signature` | `Signature` |  |  |  |  |  |  |
| source | A source line. | `p.source` | `Source` | `Source` | `credits` | `doc-credits` |  |  |  |  |
| columns | A multi-column block, such as addresses on a copyright page. | `div.columns` | feature `Columns` | feature `Columns` |  |  |  | holds only `column` |  |  |
| column | One column of a multi-column block. | `div.columns div.column` |  |  |  |  |  |  | `columns` |  |

## Quotes

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| quote | A block quotation of one or more paragraphs. | `blockquote` | feature `Quote` | feature `Quote` |  |  |  |  |  |  |
| quote-text | A paragraph of a block quotation. | `blockquote p.text` | `Quote Text` | `Quote Text` |  |  |  |  | `quote` |  |

## Poetry

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| poetry | A poem or a passage of verse, a paragraph to the line; a break line opens a stanza. | `div.poetry` | feature `Poetry` | feature `Poetry` |  |  |  |  |  |  |
| poetry-title | The title of a poem. | `div.poetry p.title` | `Poetry Title` | `Poetry Title` |  |  |  |  | `poetry` |  |
| poetry-line-1 | A line of verse. | `div.poetry p.line-1` | `Poetry Line 1` | `Poetry Line 1` |  |  |  |  | `poetry` |  |
| poetry-line-1-break | The first line of a stanza. | `div.poetry p.line-1-break` | `Poetry Line 1 Break` | `Poetry Line 1 Break` |  |  |  |  | `poetry` |  |
| poetry-line-2 | An indented line of verse. | `div.poetry p.line-2` | `Poetry Line 2` | `Poetry Line 2` |  |  |  |  | `poetry` |  |
| poetry-line-2-break | The first indented line of a stanza. | `div.poetry p.line-2-break` | `Poetry Line 2 Break` | `Poetry Line 2 Break` |  |  |  |  | `poetry` |  |
| poetry-credits | The source of a poem. | `div.poetry p.credits` | `Poetry Credits` | `Poetry Credits` | `credits` | `doc-credits` |  |  | `poetry` |  |

## Dialogue

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| dialogue | A dialogue, a paragraph to the speech. | `div.dialogue` | feature `Dialogue` | feature `Dialogue` |  |  |  |  |  |  |
| dialogue-title | The title of a dialogue. | `div.dialogue p.title` | `Dialogue Title` | `Dialogue Title` |  |  |  |  | `dialogue` |  |
| dialogue-speech-1 | A speech. | `div.dialogue p.speech-1` | `Dialogue Speech 1` | `Dialogue Speech 1` |  |  |  |  | `dialogue` |  |
| dialogue-speech-2 | An indented speech. | `div.dialogue p.speech-2` | `Dialogue Speech 2` | `Dialogue Speech 2` |  |  |  |  | `dialogue` |  |
| dialogue-speech-break | A speech after a break. | `div.dialogue p.speech-break` | `Dialogue Speech Break` | `Dialogue Speech Break` |  |  |  |  | `dialogue` |  |

## Lists

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| list-number | A numbered list. | `ol.list-number` | `List Number` | `List Number` |  |  |  |  |  | 1: `List Number 1` (decimal `%1.`); 2: `List Number 2` (lower-alpha `%2.`); 3: `List Number 3` (lower-roman `%3.`) |
| list-alpha-upper | A list lettered A, B, C. | `ol.list-alpha-upper` | `List Alpha Upper` | `List Alpha Upper` |  |  |  |  |  | 1: `List Alpha Upper 1` (upper-alpha `%1.`); 2: `List Alpha Upper 2` (decimal `%2.`); 3: `List Alpha Upper 3` (lower-roman `%3.`) |
| list-alpha-lower | A list lettered a, b, c. | `ol.list-alpha-lower` | `List Alpha Lower` | `List Alpha Lower` |  |  |  |  |  | 1: `List Alpha Lower 1` (lower-alpha `%1.`); 2: `List Alpha Lower 2` (lower-roman `%2.`); 3: `List Alpha Lower 3` (decimal `%3.`) |
| list-roman-upper | A list numbered I, II, III. | `ol.list-roman-upper` | `List Roman Upper` | `List Roman Upper` |  |  |  |  |  | 1: `List Roman Upper 1` (upper-roman `%1.`); 2: `List Roman Upper 2` (upper-alpha `%2.`); 3: `List Roman Upper 3` (decimal `%3.`) |
| list-roman-lower | A list numbered i, ii, iii. | `ol.list-roman-lower` | `List Roman Lower` | `List Roman Lower` |  |  |  |  |  | 1: `List Roman Lower 1` (lower-roman `%1.`); 2: `List Roman Lower 2` (lower-alpha `%2.`); 3: `List Roman Lower 3` (decimal `%3.`) |
| list-legal | A list numbered 1, 1.1, 1.1.1. | `ol.list-legal` | `List Legal` | `List Legal` |  |  |  |  |  | 1: `List Legal 1` (decimal `%1.`); 2: `List Legal 2` (decimal `%1.%2.`); 3: `List Legal 3` (decimal `%1.%2.%3.`) |
| list-legal-number | A hand-set legal number, emitted by a renderer for a target without CSS counters. Generated, never typed. | `span.list-legal-number` |  |  |  |  |  |  |  |  |
| list-unnumbered | An ordered list whose numbers are not shown. | `ol.list-unnumbered` | `List Unnumbered` | `List Unnumbered` |  |  |  |  |  | 1: `List Unnumbered 1` (``); 2: `List Unnumbered 2` (``); 3: `List Unnumbered 3` (``) |
| list | An unordered list with no marker. | `ul.list` | `List` | `List` |  |  |  |  |  | 1: `List 1` (`•`); 2: `List 2` (`–`); 3: `List 3` (`▪`) |
| list-bullet | A bulleted list. | `ul.list-bullet` | `List Bullet` | `List Bullet` |  |  |  |  |  | 1: `List Bullet 1` (`•`); 2: `List Bullet 2` (`•`); 3: `List Bullet 3` (`•`) |
| list-definition | A stacked term list. | `dl.list-definition` | `List Definition` | `List Definition` |  |  |  |  |  |  |
| list-term | A two-column term list. | `dl.list-term` | `List Term` | `List Term` |  |  |  |  |  |  |

## Figures

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| figure | A figure: one image and its caption; never a table. | `figure.figure` | feature `Figure` | feature `Figure` |  |  |  | contains `figure-caption`; listed in `loi` |  |  |
| figure-caption | The caption of a figure, with its label and number. | `figure.figure figcaption.caption` | `Figure Caption` | `Figure Caption` |  |  |  |  | `figure` |  |
| figure-media | The paragraph that holds the figure's image. | `figure.figure p.media` | `Figure Media` | `Figure Media` |  |  |  |  | `figure` |  |
| figure-alt | The alternative text, as typed in the manuscript; the converter moves it to the image's alt. | `figure.figure p.alt` | `Figure Alt` | `Figure Alt` |  |  |  |  | `figure` |  |
| figure-credits | The credit line of a figure. | `figure.figure p.credits` | `Figure Credits` | `Figure Credits` | `credits` | `doc-credits` |  |  | `figure` |  |
| figure-note | A note under a figure. | `figure.figure p.note` | `Figure Note` | `Figure Note` |  |  |  |  | `figure` |  |
| long-description | A figure's long description, immediately after the figure, which points at it with aria-details. | `details` | feature `Long Description` | feature `Long Description` |  |  |  |  |  |  |
| long-description-text | A paragraph of a long description. | `details p.text` | `Long Description Text` | `Long Description Text` |  |  |  |  | `long-description` |  |

## Images

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| image | An image: alt always; empty alt only when presentational; no title. | `img` |  |  |  |  |  |  |  |  |
| image-inline | An image in the line of text. | `img.image-inline` |  |  |  |  |  |  |  |  |
| image-left | An image floated left. | `img.image-left` |  |  |  |  | `bps:placement="left"` |  |  |  |
| image-right | An image floated right. | `img.image-right` |  |  |  |  | `bps:placement="right"` |  |  |  |

## Tables

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| table-skip | The skip link before a table, to an id after it. Generated. | `p.table-skip` |  |  |  |  |  |  |  |  |
| table-figure | A table with its caption. | `figure.table` | feature `Table` | feature `Table` |  |  |  | contains `table-caption`; listed in `lot` |  |  |
| table-caption | The caption of a table, with its label and number. | `figure.table figcaption.caption` | `Table Caption` | `Table Caption` |  |  |  |  | `table-figure` |  |
| table-wrapper | The scrollable wrapper around a data table, focusable so it scrolls from the keyboard. | `figure.table div.table` |  |  |  |  |  |  | `table-figure` |  |
| table | A data table, in its wrapper; thead and tbody as row groups; header cells scoped. | `table` | `Table` | `Table` |  | `table` |  |  |  |  |
| header-cell | A header cell, scoped by the algorithm: colgroup, rowgroup, row or col. | `th` |  |  |  |  | `scope` one of `col`, `row`, `colgroup`, `rowgroup` |  |  |  |
| data-cell | A data cell. | `td` |  |  |  |  |  |  |  |  |
| table-head | A paragraph in a header cell. | `figure.table p.head` | `Table Head` | `Table Head` |  |  |  |  | `table-figure` |  |
| table-subhead | A subheading paragraph in a cell. | `figure.table p.subhead` | `Table Subhead` | `Table Subhead` |  |  |  |  | `table-figure` |  |
| table-text | A paragraph in a data cell. | `figure.table p.text` | `Table Text` | `Table Text` |  |  |  |  | `table-figure` |  |
| table-credits | The credit line of a table. | `figure.table p.credits` | `Table Credits` | `Table Credits` | `credits` | `doc-credits` |  |  | `table-figure` |  |
| table-note | A note under a table. | `figure.table p.note` | `Table Note` | `Table Note` |  |  |  |  | `table-figure` |  |

## Audio and Video

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| audio-figure | A sound recording with its caption, listed in the list of audio; the recording's transcript follows it inside the figure. | `figure.audio` | feature `Audio` | feature `Audio` |  |  |  | contains `audio-caption`; listed in `loa` |  |  |
| audio-caption | The caption of a recording, with its label and number. | `figure.audio figcaption.caption` | `Audio Caption` | `Audio Caption` |  |  |  |  | `audio-figure` |  |
| video-figure | A video with its caption, listed in the list of video; the video's transcript follows it inside the figure. | `figure.video` | feature `Video` | feature `Video` |  |  |  | contains `video-caption`; listed in `lov` |  |  |
| video-caption | The caption of a video, with its label and number. | `figure.video figcaption.caption` | `Video Caption` | `Video Caption` |  |  |  |  | `video-figure` |  |
| audio | A sound recording with the reading system's controls; its transcript follows it, named by aria-details, and the list of audio links it. | `audio` |  |  |  |  |  |  |  |  |
| video | A video with the reading system's controls, a poster and captions; its transcript follows it, named by aria-details, and the list of video links it. | `video` |  |  |  |  |  |  |  |  |
| media-track | A video's timed text track: WebVTT, kind captions, with srclang and label. | `track` |  |  |  |  |  |  |  |  |
| transcript | The transcript of an audio or video item, immediately after it, which names it with aria-details; its summary says what it transcribes. | `details.transcript` |  |  |  |  |  |  |  |  |

## Equations

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| equation | An equation in MathML, display block or inline, with alttext; the source of every rendering. | `math:math` |  |  |  |  |  |  |  |  |
| block-equation | A display equation: a MathML math element, display block. | `p.block-equation` | `Block Equation` | `Block Equation` |  |  |  |  |  |  |
| equation-inline | An inline equation: a MathML math element, display inline. | `span.equation-inline` | `Equation Inline` | `Equation Inline` |  |  |  |  |  |  |

## Inline styles

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| emphasis | Emphasis (italic). | `i` | `Emphasis` | `Emphasis` |  |  |  |  |  |  |
| strong | Strong (bold). | `b` | `Strong` | `Strong` |  |  |  |  |  |  |
| superscript | Superscript. | `sup` | `Superscript` | `Superscript` |  |  |  |  |  |  |
| subscript | Subscript. | `sub` | `Subscript` | `Subscript` |  |  |  |  |  |  |
| small-caps | Small capitals. | `span.small-caps` | `Small Caps` | `Small Caps` |  |  |  |  |  |  |
| citation | The title of a cited work. | `cite` | `Citation` | `Citation` |  |  |  |  |  |  |
| language | A run in another language than its surroundings that carries no character style; a styled run states its language on its own element. From a manuscript, a run's proofing language is kept only where it differs from the document's language. | `span.lang` |  |  |  |  | `lang` from the `language` value set |  |  |  |
| right-to-left | A right-to-left run that carries no character style, followed by a left-to-right mark where needed; a styled run states its direction on its own element. | `span.rtl` |  |  |  |  | `dir="rtl"` |  |  |  |

## Links and references

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| link | A link; internal links are fragment-only within a file and resolve. No class: a link's look is its context's. A cross-reference is a link that states, in bps:format, how its text is filled from its target: its title, its number or its page. | `a` |  |  |  |  |  |  |  |  |
| url | An external URL's text, inside its link, so a long URL can break. | `span.url` | `URL` | `URL` |  |  |  |  |  |  |
| note-ref | The in-text note reference, holding the link to the note. | `span.note-reference` | `Note Reference` | `Note Reference` |  |  |  |  |  |  |

## Markers

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| anchor | A link target that is a point and not an element, with the id a link names and no content: a Word bookmark, an InDesign hyperlink destination. | `span.anchor` |  |  |  |  | `id` (any value) |  |  |  |
| pagebreak | The print page marker, empty, labelled with the bare folio. Produced by the return path, never typed. | `span.pagebreak` |  |  | `pagebreak` | `doc-pagebreak` | `aria-label` or `aria-labelledby` |  |  |  |

## Code

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| code-listing | Program text or markup, set as it is written, line for line; its language in data-language. | `pre.code-listing` | `Code Listing` | `Code Listing` |  |  |  |  |  |  |
| listing | A numbered, captioned code listing: one code listing and its caption, listed with the figures. | `figure.listing` | feature `Listing` | feature `Listing` |  |  |  | contains `listing-caption`; listed in `loi` |  |  |
| listing-caption | The caption of a listing, with its label and number. | `figure.listing figcaption.caption` | `Listing Caption` | `Listing Caption` |  |  |  |  | `listing` |  |
| code-inline | Code in the running text: a value, an expression, a command. | `code` | `Code` | `Code` |  |  |  |  |  |  |
| code-name | The name of an element, attribute, class, field, check or style, in the running text. | `code.code-name` | `Code Name` | `Code Name` |  |  |  |  |  |  |
| code-path | A file or directory path, in the running text. | `code.code-path` | `Code Path` | `Code Path` |  |  |  |  |  |  |

## Terms and excerpts

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| term | The defining instance of a term, linked to its glossary entry where the glossary has one. | `dfn` | `Term` | `Term` |  |  |  |  |  |  |
| specification-excerpt | Words quoted from a public specification, with its address in cite and a closing source paragraph naming it. | `blockquote.specification` | feature `Specification` | feature `Specification` |  |  | `cite` (any value), `aria-label` or `aria-labelledby` |  |  |  |
| specification-text | A paragraph of a specification excerpt. | `blockquote.specification p.text` | `Specification Text` | `Specification Text` |  |  |  |  | `specification-excerpt` |  |

