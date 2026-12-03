<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# Editorial guide (skeleton)

*The guide of `bps-base 0.4.0`; the sections marked for completion are written by a working editor. Everything else follows from the profile and regenerates with it.*

## 1. How a manuscript is styled

Every paragraph has a style from the template, and every run of text that is not plain has a character style. Nothing is formatted by hand: no bold or italic that is not a style, no spaces or tabs for indents, no typed numbers for lists or headings.

A section (a chapter, a box) opens with the style of its heading, `Chapter Title` or `Box Title`, or with its code in a paragraph of the `Section` style, `<chapter 1>` to `</chapter>`; the heads inside it, `Head A` to `Head D`, open its subsections, and nest by their outline levels: a head of a lower rank opens a subsection, and a head of a higher rank closes the subsections back to its own. A feature with no heading, a figure or a block of a copyright page, opens with its first paragraph in the styles spelled under its name and closes at the first paragraph not in them, or is marked with its code. A list is its level styles, one per depth, `List Number 1` inside `List Number 2`.

*To be completed by a working editor: the house's own conventions and examples.*


## 2. Which style for what

### Cover

| Use | For |
|---|---|
| the code `<cover>`, or a break | The cover document, first in the spine and not linear; one image. |

### Endorsements page

| Use | For |
|---|---|
| `Endorsements Title`, or the code `<endorsements>` | The praise page. |
| `Endorsements Text` | One endorsement. |
| `Endorsements Credits` | Who gave an endorsement. |

### Half-title page

| Use | For |
|---|---|
| `Half Title`, or the code `<half-title>` | The half-title page. |

### Series page

| Use | For |
|---|---|
| `Series Page Title`, or the code `<series-page>` | The list of the series the book belongs to; precedes the title page. |

### Title page

| Use | For |
|---|---|
| `Title Page Title`, or the code `<title-page>` | The title page: title, subtitle, edition, authors, publisher. |
| `Title Page Edition` | The edition line of the title page. |
| `Title Page Publisher` | The publisher line of the title page. |

### Copyright page

| Use | For |
|---|---|
| `Copyright Title`, or the code `<copyright>` | The copyright page; front or back by the house's choice. |
| `Copyright Text` | A paragraph of the copyright page. |
| `Copyright Head` | A run-in head on the copyright page. |
| `Copyright Break` | A copyright paragraph after a space break, full out. |
| the code `<notice>`, or a break | The publisher's notice, within the copyright page. |
| `Copyright Notice` | A paragraph of the copyright page's notice. |
| the code `<cip>`, or a break | The cataloguing-in-publication data, within the copyright page. |
| `Copyright CIP` | A paragraph of the copyright page's cataloguing-in-publication data. |
| the code `<colophon>`, or a break | The colophon, within the copyright page. |
| `Copyright Colophon` | A paragraph of the copyright page's colophon. |

### Dedication page

| Use | For |
|---|---|
| the code `<dedication>`, or a break | The dedication; follows the title page. |
| `Dedication Text` | A paragraph of dedication text. |

### Epigraph page

| Use | For |
|---|---|
| the code `<epigraph-page>`, or a break | The book's epigraph, on a page of its own in the front matter. |
| `Epigraph Page Text` | A paragraph of the epigraph page. |
| `Epigraph Page Credits` | The source of the epigraph page's quotation. |

### Contents page

| Use | For |
|---|---|
| `TOC Title`, or the code `<toc>` | The contents. |
| `TOC 1`, `TOC 2` (the list style `TOC List`) | The ordered list of contents items. |
| `TOC Front` | A front-matter item in the contents. |
| `TOC Part` | A part in the contents. |
| `TOC Authors` | A chapter's authors, inside a contents item. |
| `TOC Back` | A back-matter item in the contents. |

### Lists of illustrations, tables, audio, video

| Use | For |
|---|---|
| `LOI Title`, or the code `<loi>` | The list of illustrations, required when numbered figures exist. It lists each figure by its label, its number and its caption's title, and a caption with no title marked by its first paragraph. |
| `Table of Figures` (the list style `LOI List`) | The list's items, one to each figure: its label, its number and its caption's title, as words. An item has no marker of its own. |
| `LOT Title`, or the code `<lot>` | The list of tables, required when numbered tables exist. It lists each table by its label, its number and its caption's title, and a caption with no title marked by its first paragraph. |
| `Table of Figures` (the list style `LOT List`) | The list's items, one to each table: its label, its number and its caption's title, as words. An item has no marker of its own. |
| `LOA Title`, or the code `<loa>` | The list of audio. |
| `Table of Figures` (the list style `LOA List`) | The list's items, one to each recording: its label, its number and its caption's title, as words. An item has no marker of its own. |
| `LOV Title`, or the code `<lov>` | The list of video. |
| `Table of Figures` (the list style `LOV List`) | The list's items, one to each video: its label, its number and its caption's title, as words. An item has no marker of its own. |

### Foreword

| Use | For |
|---|---|
| `Foreword Title`, or the code `<foreword>` | A foreword. |

### Preface

| Use | For |
|---|---|
| `Preface Title`, or the code `<preface>` | A preface. |

### Acknowledgements

| Use | For |
|---|---|
| `Acknowledgements Title`, or the code `<acknowledgements>` | The acknowledgements. |

### Introduction

| Use | For |
|---|---|
| `Introduction Title`, or the code `<introduction>` | An introduction. |

### Abbreviations

| Use | For |
|---|---|
| `Abbreviations Title`, or the code `<abbreviations>` | A list of abbreviations as a term list. |

### Chronology

| Use | For |
|---|---|
| `Chronology Title`, or the code `<chronology>` | A chronology. |

### Other Front Matter

| Use | For |
|---|---|
| `Front Matter Title`, or the code `<front-matter>` | Any other front matter. |

### Prologue

| Use | For |
|---|---|
| `Prologue Title`, or the code `<prologue>` | A prologue. |

### Part

| Use | For |
|---|---|
| `Part Title`, or the code `<part>` | A part. In the base, parts and chapters stand side by side at the top level and the nav nests chapters under parts (flat hierarchy). |
| `Part Number` | The number line of a part opener. |
| `Part TOC Title`, or the code `<part-toc>` | A part's own contents list, inside its header. |
| `Part TOC Level 1` (the list style `Part TOC List`) | The list of a part's contents. |

### Chapter

| Use | For |
|---|---|
| `Chapter Title`, or the code `<chapter>` | A chapter; a numbered chapter's title carries the number group. |
| `Chapter Number` | The number line of a chapter opener. |

### Chapter Epigraph

| Use | For |
|---|---|
| the code `<epigraph>`, or the styles spelled `Epigraph …` | A chapter epigraph, under the chapter title; a quotation of one or more paragraphs and its source. |
| `Epigraph Text` | A paragraph of a chapter epigraph. |
| `Epigraph Credits` | The source of a chapter epigraph. |

### Chapter Endnotes

| Use | For |
|---|---|
| `Chapter Endnotes Title`, or the code `<chapter-endnotes>` | A chapter's own notes, at its end. |
| `Chapter Endnotes Note 1` (the list style `Chapter Endnotes List`) | The ordered list of a chapter's notes; each item is an endnote. |

### Chapter References

| Use | For |
|---|---|
| `Chapter References Title`, or the code `<chapter-references>` | A chapter's references. |
| `Chapter References Entry` | One work in a chapter's references. |

### Conclusion

| Use | For |
|---|---|
| `Conclusion Title`, or the code `<conclusion>` | A conclusion. |

### Epilogue

| Use | For |
|---|---|
| `Epilogue Title`, or the code `<epilogue>` | An epilogue. |

### Afterword

| Use | For |
|---|---|
| `Afterword Title`, or the code `<afterword>` | An afterword. |

### Appendix

| Use | For |
|---|---|
| `Appendix Title`, or the code `<appendix>` | An appendix. |
| `Appendix Number` | The number line of an appendix. |

### Endnotes

| Use | For |
|---|---|
| `Endnotes Title`, or the code `<endnotes>` | The collected notes. |
| `Endnotes Note 1` (the list style `Endnotes List`) | The ordered list of endnotes. |
| the code `<endnote>`, or the styles spelled `Endnote …` | One endnote, generated from a Word endnote, in the collected notes or a chapter's own; its first link is a backlink. No role: DPUB-ARIA 1.1 deprecates doc-endnote, and the list's section carries doc-endnotes. |
| `Endnote Text` | The text of an endnote. |

### Glossary

| Use | For |
|---|---|
| `Glossary Title`, or the code `<glossary>` | The glossary. |
| `Glossary Term` | A glossary term. |
| `Glossary Definition` | A glossary term's definition. |

### Bibliography

| Use | For |
|---|---|
| `Bibliography Title`, or the code `<bibliography>` | Works cited. |
| `Bibliography Entry` | One work cited. |

### Contributors

| Use | For |
|---|---|
| `Contributors Title`, or the code `<contributors>` | Notes on the contributors. |

### Index

| Use | For |
|---|---|
| `Index Title`, or the code `<index>` | The index. |
| `Index Heading`, or the code `<index-group>` | One letter of the index, labelled. |
| `Index 1`, `Index 2`, `Index 3`, `Index 4` (the list style `Index List`) | A list of index entries at one level. |

### About the Author

| Use | For |
|---|---|
| `About the Author Title`, or the code `<about-the-author>` | About the author. |

### Other Back Matter

| Use | For |
|---|---|
| `Back Matter Title`, or the code `<back-matter>` | Any other back matter. |

### Sections and headings

| Use | For |
|---|---|
| `Head A`, `Head B`, `Head C` or `Head D`, or the code `<section>` | An interior section below a chapter, at any depth; its heading is one of the heads, by the editor's choice. |

### Title parts

| Use | For |
|---|---|
| `Caption Title` | A caption's title, marked in the caption after its label and its number, which are generated; a caption need have none. The same element is the title proper beside a numbered title's number, where it is generated and never typed. |
| `Subtitle` | A section subtitle, inside the section's header. |
| `Authors` | One author line of a section or the title page. |

### Boxed matter

| Use | For |
|---|---|
| `Box Title`, or the code `<box>` | Boxed matter set apart from the running text; labelled uniquely by the generator; heading levels inside continue by default. |
| `Box Text First` | The first paragraph in a box, or after a heading in one. |
| `Box Text` | A paragraph in a box. |
| `Box List 1` (the list style `Box List`) | A bulleted list in a box. |

### Pull Quotes

| Use | For |
|---|---|
| the code `<pullquote>`, or a break | A pull quote, repeating text from the page. |
| `Pull Quote Text` | A paragraph of pullquote text. |

### Footnotes

| Use | For |
|---|---|
| the code `<footnote>`, or a break | A note placed at the foot of the page in print and at the end of the section in EPUB. |
| `Footnote Text` | A paragraph of footnote text. |

### Paragraphs

| Use | For |
|---|---|
| `Text First` | The first paragraph after a heading or a block, set full out. |
| `Text` | An indented body paragraph. |
| `Text Break` | A full-out paragraph after a space break. |
| `Block` | An indented block. |
| `Signature` | A signature at the end of a section, lines by br. |
| `Source` | A source line. |
| the code `<columns>` | A multi-column block, such as addresses on a copyright page. |

### Quotes

| Use | For |
|---|---|
| the code `<quote>`, or the styles spelled `Quote …` | A block quotation of one or more paragraphs. |
| `Quote Text` | A paragraph of a block quotation. |

### Poetry

| Use | For |
|---|---|
| the code `<poetry>`, or the styles spelled `Poetry …` | A poem or a passage of verse, a paragraph to the line; a break line opens a stanza. |
| `Poetry Title` | The title of a poem. |
| `Poetry Line 1` | A line of verse. |
| `Poetry Line 1 Break` | The first line of a stanza. |
| `Poetry Line 2` | An indented line of verse. |
| `Poetry Line 2 Break` | The first indented line of a stanza. |
| `Poetry Credits` | The source of a poem. |

### Dialogue

| Use | For |
|---|---|
| the code `<dialogue>`, or the styles spelled `Dialogue …` | A dialogue, a paragraph to the speech. |
| `Dialogue Title` | The title of a dialogue. |
| `Dialogue Speech 1` | A speech. |
| `Dialogue Speech 2` | An indented speech. |
| `Dialogue Speech Break` | A speech after a break. |

### Lists

| Use | For |
|---|---|
| `List Head` | The head of a list, in a paragraph of its own directly above the list. |
| `List Number 1`, `List Number 2`, `List Number 3` (the list style `List Number`) | A numbered list. |
| `List Alpha Upper 1`, `List Alpha Upper 2`, `List Alpha Upper 3` (the list style `List Alpha Upper`) | A list lettered A, B, C. |
| `List Alpha Lower 1`, `List Alpha Lower 2`, `List Alpha Lower 3` (the list style `List Alpha Lower`) | A list lettered a, b, c. |
| `List Roman Upper 1`, `List Roman Upper 2`, `List Roman Upper 3` (the list style `List Roman Upper`) | A list numbered I, II, III. |
| `List Roman Lower 1`, `List Roman Lower 2`, `List Roman Lower 3` (the list style `List Roman Lower`) | A list numbered i, ii, iii. |
| `List Legal 1`, `List Legal 2`, `List Legal 3` (the list style `List Legal`) | A list numbered 1, 1.1, 1.1.1. |
| `List Unnumbered 1`, `List Unnumbered 2`, `List Unnumbered 3` (the list style `List Unnumbered`) | An ordered list whose numbers are not shown. |
| `List 1`, `List 2`, `List 3` (the list style `List`) | An unordered list with no marker. |
| `List Bullet 1`, `List Bullet 2`, `List Bullet 3` (the list style `List Bullet`) | A bulleted list. |
| `List Term` | A term in a definition list. |
| `List Definition` | The definition of a term in a definition list. |

### Figures

| Use | For |
|---|---|
| the code `<figure>`, or the styles spelled `Figure …` | A figure: one image and its caption; never a table. |
| `Figure Caption` | The caption of a figure: its paragraphs, the first with the label, the number and, where one is marked, the title. |
| `Figure Media` | The paragraph that holds the figure's image. |
| `Figure Alt` | The alternative text, as typed in the manuscript; the converter moves it to the image's alt. |
| `Figure Credits` | The credit line of a figure. |
| `Figure Note` | A footnote of the figure's own, on something in the figure, set under it. It is no part of the caption and is not in the list of illustrations. |
| the code `<long-description>`, or the styles spelled `Long Description …` | A figure's long description, immediately after the figure, which points at it with aria-details. |
| `Long Description Text` | A paragraph of a long description. |

### Tables

| Use | For |
|---|---|
| the code `<table-figure>`, or the styles spelled `Table …` | A table with its caption. |
| `Table Caption` | The caption of a table: its paragraphs, the first with the label, the number and, where one is marked, the title. |
| `Table` | A data table, in its wrapper; thead and tbody as row groups; header cells scoped. |
| `Table Head` | A paragraph in a header cell. |
| `Table Subhead` | A subheading paragraph in a cell. |
| `Table Text` | A paragraph in a data cell. |
| `Table Credits` | The credit line of a table. |
| `Table Note` | A footnote of the table's own, on something in the table, set under it. It is no part of the caption and is not in the list of tables. |

### Audio and Video

| Use | For |
|---|---|
| the code `<audio-figure>`, or the styles spelled `Audio …` | A sound recording with its caption, listed in the list of audio; the recording's transcript follows it inside the figure. |
| `Audio Caption` | The caption of a recording: its paragraphs, the first with the label, the number and, where one is marked, the title. |
| the code `<video-figure>`, or the styles spelled `Video …` | A video with its caption, listed in the list of video; the video's transcript follows it inside the figure. |
| `Video Caption` | The caption of a video: its paragraphs, the first with the label, the number and, where one is marked, the title. |

### Equations

| Use | For |
|---|---|
| `Block Equation` | A display equation: a MathML math element, display block. |
| `Equation Inline` | An inline equation: a MathML math element, display inline. |

### Inline styles

| Use | For |
|---|---|
| `Emphasis` | Emphasis (italic). |
| `Strong` | Strong (bold). |
| `Superscript` | Superscript. |
| `Subscript` | Subscript. |
| `Small Caps` | Small capitals. |
| `Citation` | The title of a cited work. |

### Links and references

| Use | For |
|---|---|
| `URL` | An external URL's text, inside its link, so a long URL can break. |
| `Note Reference` | The in-text note reference, holding the link to the note. |

## 3. Word's own features

Use Word's footnotes and endnotes, bookmarks for anything a cross-reference points at, its cross-reference fields, hyperlinks, index entry fields, equations, comments and tracked changes, as you already do. Each is carried into the book; comments and tracked changes are counted and reported when the manuscript is converted, never refused.

*To be completed by a working editor: when to use a footnote and when an endnote; how queries to the author are written.*

## 4. What not to type

- Chapter, figure and table numbers, and the words "Part", "Chapter", "Figure", "Table" before them: they are generated.
- Page numbers, and "see page": a cross-reference field does it.
- List numbers and bullets: a list style does it.
- The entries of the contents, of a list of figures or tables and of the index, and the notes under a notes heading: they are made from the book. A manuscript written from a package shows them, each in its own style, for whoever designs the template: the contents and the lists typed and linked to what they list, the index as the result of its field. A conversion sets them aside and makes them again, so they need not be kept right by hand; anything else typed among them is not theirs, stays where it is, and is refused when the package is validated.
- There are two ways to have a contents in a manuscript, and either may be used. Word's own, generated from the headings (a `TOC` field, which a list of figures is too), is for a draft: what Word shows for it is dropped when the manuscript is converted, with a notice that it was there, and nothing more is said of it. Or the contents may be typed and styled by hand, each entry in its level's style and linked to the heading it lists (Insert, Link, to the heading or to a bookmark on it) or not linked at all. Neither is the contents of the book: the contents of the typeset pages and of the EPUB is always made from the book's headings, by the house's rules.
- A contents typed by hand is compared with the one made from the book, and so is a part's contents and a list of figures or tables. Where they differ the conversion says so, in notices (`ingest.contents.differs`): an entry typed for a heading the book's contents leaves out; a heading the book's contents lists that has no typed entry; an entry whose words are not its heading's (case, spacing, punctuation, and a number or a label before the title, make no difference, and neither does a page number after a tab); an entry at another level; an entry in another place; and an entry that matches no heading. A notice names the entry by its number in the typed contents and the heading by its `id`. A notice is never an error and holds nothing up: it says that the book's contents will not be what was typed there. If the typed entry is right, the heading is what to change, or the house's rule for what its contents lists, which is stated in its profile; if the book's contents is right, nothing needs doing.
- A style name from an earlier template: `TOC Level 1` (now `TOC 1`), `TOC Level 2` (now `TOC 2`), `Index Letter` (now `Index Heading`), `Index Entry 1` (now `Index 1`), `Index Entry 2` (now `Index 2`), `Index Entry 3` (now `Index 3`) and `Index Entry 4` (now `Index 4`). Each is Word's own style now, and a manuscript that still has the old name is not converted: every paragraph in it is reported as a style the profile does not name (`ingest.style.unmapped`), the entries under the contents' or the index's heading among them. Attach the current template and give those paragraphs the new style, or delete the entries, which are made again.
- Blank paragraphs for space: a style's spacing, or `Text Break` after a space break.

*To be completed by a working editor.*
