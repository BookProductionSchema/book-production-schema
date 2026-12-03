<!-- Generated from book-production-press 0.2.0 and the standard's profile; regenerate, do not edit. -->

# The vocabulary of book-production-press 0.2.0

Every part of a book the profile names. **Selector** is how it is written in a content document: its container's element and class, then its own; a heading's element is its depth, `h1` to `h6`, written `h*`. **Meaning** is its `epub:type` and ARIA `role`. **Word** is the Word style that carries it, spelled under its container's feature (and the InDesign name when that differs); for a section, the heading style that opens it and its code; for a list, the list style and the paragraph style of each level; empty when nobody types it. **Code** is the code that opens a section, a group or an object in a manuscript. **Within** is the container it occurs inside; an entry with none occurs anywhere.

## Cover

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| cover | `section.cover` |  | the code `<cover>`, or a break | `<cover>` |  | The cover document, first in the spine and not linear; one image. |
| cover-image | `img.cover` | `cover` / `doc-cover` | the code `<cover-image>` | `<cover-image>` |  | The cover image, in a paragraph of the cover document. |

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

## Contents page

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| toc | `nav.toc` | `toc` / `doc-toc` | `TOC Title`, or the code `<toc>` | `<toc>` |  | The contents. |
| toc-title | `nav.toc h*.title` |  | `TOC Title` |  | `toc` | The heading that opens toc. |
| toc-list | `nav.toc ol.list` |  | `TOC List`: `TOC Level 1`, `TOC Level 2` |  | `toc` | The ordered list of contents items. |

## Introduction

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| introduction | `section.introduction` | `introduction` / `doc-introduction` | `Introduction Title`, or the code `<introduction>` | `<introduction>` |  | An introduction. |
| introduction-title | `section.introduction h*.title` |  | `Introduction Title` |  | `introduction` | The heading that opens introduction. |

## Chapter

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| chapter | `section.chapter` | `chapter` / `doc-chapter` | `Chapter Title`, or the code `<chapter>` | `<chapter>` |  | A chapter; a numbered chapter's title carries the number group. |
| chapter-title | `section.chapter h*.title` |  | `Chapter Title` |  | `chapter` | The heading that opens chapter. |
| chapter-number | `section.chapter p.number` |  | `Chapter Number` |  | `chapter` | The number line of a chapter opener. |

## Bibliography

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| bibliography | `section.bibliography` | `bibliography` / `doc-bibliography` | `Bibliography Title`, or the code `<bibliography>` | `<bibliography>` |  | Works cited. |
| bibliography-title | `section.bibliography h*.title` |  | `Bibliography Title` |  | `bibliography` | The heading that opens bibliography. |
| bibliography-entry | `section.bibliography p.entry` | `biblioentry` | `Bibliography Entry` |  | `bibliography` | One work cited. |

## About the Author

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| about-the-author | `section.about-the-author` | `contributors` | `About the Author Title`, or the code `<about-the-author>` | `<about-the-author>` |  | About the author. |
| about-the-author-title | `section.about-the-author h*.title` |  | `About the Author Title` |  | `about-the-author` | The heading that opens about the author. |

## Sections and headings

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| section | `section.section` |  | `Head A` or `Head B`, or the code `<section>` | `<section>` |  | An interior section below a chapter, at any depth; its heading is one of the heads, by the editor's choice. |
| head-a | `h*.head-a` |  | `Head A` |  |  | An interior head of rank A; which rank a section takes is the editor's choice, and its depth is its nesting. |
| head-b | `h*.head-b` |  | `Head B` |  |  | An interior head of rank B; which rank a section takes is the editor's choice, and its depth is its nesting. |

## Title parts

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| number | `span.number` |  |  |  |  | The label and ordinal together, inside a title. |
| label | `span.label` | `label` |  |  |  | The generated word of a title or caption: Chapter, Figure, Table. Generated, never typed. |
| ordinal | `span.ordinal` | `ordinal` |  |  |  | The generated number of a title or caption. Generated, never typed. |
| title-proper | `span.title` | `title` | `Caption Title` |  |  | A caption's title, marked in the caption after its label and its number, which are generated; a caption need have none. The same element is the title proper beside a numbered title's number, where it is generated and never typed. |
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

## Quotes

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| quote | `blockquote` |  | the code `<quote>`, or its members' styles (`Quote Text`) | `<quote>` |  | A block quotation of one or more paragraphs. |
| quote-text | `blockquote p.text` |  | `Quote Text` |  | `quote` | A paragraph of a block quotation. |

## Lists

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| list-head | `p.list-head` |  | `List Head` |  |  | The head of a list, in a paragraph of its own directly above the list. |
| list-number | `ol.list-number` |  | `List Number`: `List Number 1`, `List Number 2`, `List Number 3` |  |  | A numbered list. |
| list | `ul.list` |  | `List`: `List 1`, `List 2`, `List 3` |  |  | An unordered list with no marker. |
| list-bullet | `ul.list-bullet` |  | `List Bullet`: `List Bullet 1`, `List Bullet 2`, `List Bullet 3` |  |  | A bulleted list. |

## Figures

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| figure | `figure.figure` |  | the code `<figure>`, or its members' styles (`Figure Caption`, `Figure Media`, `Figure Alt`, `Figure Credits`) | `<figure>` |  | A figure: one image and its caption; never a table. |
| figure-caption | `figure.figure figcaption.caption` |  | `Figure Caption` |  | `figure` | The caption of a figure: its paragraphs, the first with the label, the number and, where one is marked, the title. |
| figure-media | `figure.figure p.media` |  | `Figure Media` |  | `figure` | The paragraph that holds the figure's image. |
| figure-alt | `figure.figure p.alt` |  | `Figure Alt` |  | `figure` | The alternative text, as typed in the manuscript; the converter moves it to the image's alt. |
| figure-credits | `figure.figure p.credits` | `credits` / `doc-credits` | `Figure Credits` |  | `figure` | The credit line of a figure. |

## Images

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| image | `img` |  | the code `<image>` | `<image>` |  | An image: alt always; empty alt only when presentational; no title. |
| image-inline | `img.image-inline` |  | the code `<image-inline>` | `<image-inline>` |  | An image in the line of text. |

## Tables

| Name | Selector | Meaning | Word | Code | Within | What it is |
|---|---|---|---|---|---|---|
| table-skip | `p.table-skip` |  |  |  |  | The skip link before a table, to an id after it. Generated. |
| table-figure | `figure.table` |  | the code `<table-figure>`, or its members' styles (`Table Caption`, `Table Head`, `Table Text`, `Table Note`) | `<table-figure>` |  | A table with its caption. |
| table-caption | `figure.table figcaption.caption` |  | `Table Caption` |  | `table-figure` | The caption of a table: its paragraphs, the first with the label, the number and, where one is marked, the title. |
| table-wrapper | `figure.table div.table` |  | the code `<table-wrapper>` | `<table-wrapper>` | `table-figure` | The scrollable wrapper around a data table, focusable so it scrolls from the keyboard. |
| table | `table` | `table` | `Table` |  |  | A data table, in its wrapper; thead and tbody as row groups; header cells scoped. |
| header-cell | `th` |  |  |  |  | A header cell, scoped by the algorithm: colgroup, rowgroup, row or col. |
| data-cell | `td` |  |  |  |  | A data cell. |
| table-head | `figure.table p.head` |  | `Table Head` |  | `table-figure` | A paragraph in a header cell. |
| table-text | `figure.table p.text` |  | `Table Text` |  | `table-figure` | A paragraph in a data cell. |
| table-note | `figure.table p.note` |  | `Table Note` |  | `table-figure` | A footnote of the table's own, on something in the table, set under it. It is no part of the caption and is not in the list of tables. |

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

