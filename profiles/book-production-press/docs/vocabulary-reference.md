<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# Vocabulary reference

The parts of a book that `book-production-press 0.2.0` names: what each means, how it is carried in XHTML, and the style an editor or typesetter uses for it. For vendors, editors and the course; the schema pages (`schema/`) have the detail.

**Selector** is the entry's container's element and class, then its own; a heading's element is its depth, `h1` to `h6`, written `h*`. **Word style** and **InDesign style** are the entry's own style, spelled under its container's feature; a section, a group or an object has no style of its own, only the feature its members' styles are spelled under. **Attributes** are what the element carries beyond its class, `epub:type` and `role`. **Structure** is what it opens with, contains and is listed in. A print page marker (`pagebreak`) stands at the beginning of the page it names, before the first of that page's content: so a section opens with its heading once any page marker before the heading is passed over, and a section takes a page marker wherever a page begins in it, whether or not it is among what the section holds (DAISY Knowledge Base, navigation/pagebreaks: a marker is placed at the start of its page's content, and before a heading, never inside it). **Within** is the container it occurs inside. **Levels** are a list's paragraph styles by depth.

## Cover

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| cover | The cover document, first in the spine and not linear; one image. | `section.cover` |  |  |  |  | `aria-label` or `aria-labelledby` | contains `cover-image` |  |  |
| cover-image | The cover image, in a paragraph of the cover document. | `img.cover` |  | `Cover Image` (object style) | `cover` | `doc-cover` |  |  |  |  |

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
| copyright | The copyright page; front or back by the house's choice. | `section.copyright` | feature `Copyright` | feature `Copyright` | `copyright-page` |  | `aria-label` or `aria-labelledby` | opens with `copyright-title`; holds only `copyright-text`, `pagebreak` |  |  |
| copyright-title | The heading that opens copyright. | `section.copyright h*.title` | `Copyright Title` | `Copyright Title` |  |  |  |  | `copyright` |  |
| copyright-text | A paragraph of the copyright page. | `section.copyright p.text` | `Copyright Text` | `Copyright Text` |  |  |  |  | `copyright` |  |

## Contents page

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| toc | The contents. | `nav.toc` | feature `TOC` | feature `TOC` | `toc` | `doc-toc` | `aria-label` or `aria-labelledby` | opens with `toc-title`; contains `toc-list`; holds only `toc-list` |  |  |
| toc-title | The heading that opens toc. | `nav.toc h*.title` | `TOC Title` | `TOC Title` |  |  |  |  | `toc` |  |
| toc-list | The ordered list of contents items. | `nav.toc ol.list` | `TOC List` | `TOC List` |  |  |  |  | `toc` | 1: `TOC Level 1` (``); 2: `TOC Level 2` (``) |

## Introduction

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| introduction | An introduction. | `section.introduction` | feature `Introduction` | feature `Introduction` | `introduction` | `doc-introduction` | `aria-label` or `aria-labelledby` | opens with `introduction-title` |  |  |
| introduction-title | The heading that opens introduction. | `section.introduction h*.title` | `Introduction Title` | `Introduction Title` |  |  |  |  | `introduction` |  |

## Chapter

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| chapter | A chapter; a numbered chapter's title carries the number group. | `section.chapter` | feature `Chapter` | feature `Chapter` | `chapter` | `doc-chapter` | `aria-label` or `aria-labelledby` | opens with `chapter-title` |  |  |
| chapter-title | The heading that opens chapter. | `section.chapter h*.title` | `Chapter Title` | `Chapter Title` |  |  |  |  | `chapter` |  |
| chapter-number | The number line of a chapter opener. | `section.chapter p.number` | `Chapter Number` | `Chapter Number` |  |  |  |  | `chapter` |  |

## Bibliography

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| bibliography | Works cited. | `section.bibliography` | feature `Bibliography` | feature `Bibliography` | `bibliography` | `doc-bibliography` | `aria-label` or `aria-labelledby` | opens with `bibliography-title` |  |  |
| bibliography-title | The heading that opens bibliography. | `section.bibliography h*.title` | `Bibliography Title` | `Bibliography Title` |  |  |  |  | `bibliography` |  |
| bibliography-entry | One work cited. | `section.bibliography p.entry` | `Bibliography Entry` | `Bibliography Entry` | `biblioentry` |  |  |  | `bibliography` |  |

## About the Author

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| about-the-author | About the author. | `section.about-the-author` | feature `About the Author` | feature `About the Author` | `contributors` |  | `aria-label` or `aria-labelledby` | opens with `about-the-author-title` |  |  |
| about-the-author-title | The heading that opens about the author. | `section.about-the-author h*.title` | `About the Author Title` | `About the Author Title` |  |  |  |  | `about-the-author` |  |

## Sections and headings

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| section | An interior section below a chapter, at any depth; its heading is one of the heads, by the editor's choice. | `section.section` |  |  |  |  | `aria-label` or `aria-labelledby` | opens with `head-a` or `head-b` |  |  |
| head-a | An interior head of rank A; which rank a section takes is the editor's choice, and its depth is its nesting. | `h*.head-a` | `Head A` | `Head A` |  |  |  |  |  |  |
| head-b | An interior head of rank B; which rank a section takes is the editor's choice, and its depth is its nesting. | `h*.head-b` | `Head B` | `Head B` |  |  |  |  |  |  |

## Title parts

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| number | The label and ordinal together, inside a title. | `span.number` |  |  |  |  |  | contains `ordinal` |  |  |
| label | The generated word of a title or caption: Chapter, Figure, Table. Generated, never typed. | `span.label` |  |  | `label` |  |  |  |  |  |
| ordinal | The generated number of a title or caption. Generated, never typed. | `span.ordinal` |  |  | `ordinal` |  |  |  |  |  |
| title-proper | A caption's title, marked in the caption after its label and its number, which are generated; a caption need have none. The same element is the title proper beside a numbered title's number, where it is generated and never typed. | `span.title` | `Caption Title` | `Caption Title` | `title` |  |  |  |  |  |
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

## Quotes

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| quote | A block quotation of one or more paragraphs. | `blockquote` | feature `Quote` | feature `Quote` |  |  |  |  |  |  |
| quote-text | A paragraph of a block quotation. | `blockquote p.text` | `Quote Text` | `Quote Text` |  |  |  |  | `quote` |  |

## Lists

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| list-head | The head of a list, in a paragraph of its own directly above the list. | `p.list-head` | `List Head` | `List Head` |  |  |  |  |  |  |
| list-number | A numbered list. | `ol.list-number` | `List Number` | `List Number` |  |  |  |  |  | 1: `List Number 1` (decimal `%1.`); 2: `List Number 2` (lower-alpha `%2.`); 3: `List Number 3` (lower-roman `%3.`) |
| list | An unordered list with no marker. | `ul.list` | `List` | `List` |  |  |  |  |  | 1: `List 1` (`•`); 2: `List 2` (`–`); 3: `List 3` (`▪`) |
| list-bullet | A bulleted list. | `ul.list-bullet` | `List Bullet` | `List Bullet` |  |  |  |  |  | 1: `List Bullet 1` (`•`); 2: `List Bullet 2` (`•`); 3: `List Bullet 3` (`•`) |

## Figures

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| figure | A figure: one image and its caption; never a table. | `figure.figure` | feature `Figure` | feature `Figure` |  |  |  | contains `figure-caption` |  |  |
| figure-caption | The caption of a figure: its paragraphs, the first with the label, the number and, where one is marked, the title. | `figure.figure figcaption.caption` | `Figure Caption` | `Figure Caption` |  |  |  |  | `figure` |  |
| figure-media | The paragraph that holds the figure's image. | `figure.figure p.media` | `Figure Media` | `Figure Media` |  |  |  |  | `figure` |  |
| figure-alt | The alternative text, as typed in the manuscript; the converter moves it to the image's alt. | `figure.figure p.alt` | `Figure Alt` | `Figure Alt` |  |  |  |  | `figure` |  |
| figure-credits | The credit line of a figure. | `figure.figure p.credits` | `Figure Credits` | `Figure Credits` | `credits` | `doc-credits` |  |  | `figure` |  |

## Images

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| image | An image: alt always; empty alt only when presentational; no title. | `img` |  | `Image` (object style) |  |  |  |  |  |  |
| image-inline | An image in the line of text. | `img.image-inline` |  | `Image Inline` (object style) |  |  |  |  |  |  |

## Tables

| Name | What it is | Selector | Word style | InDesign style | `epub:type` | `role` | Attributes | Structure | Within | Levels |
|---|---|---|---|---|---|---|---|---|---|---|
| table-skip | The skip link before a table, to an id after it. Generated. | `p.table-skip` |  |  |  |  |  |  |  |  |
| table-figure | A table with its caption. | `figure.table` | feature `Table` | feature `Table` |  |  |  | contains `table-caption` |  |  |
| table-caption | The caption of a table: its paragraphs, the first with the label, the number and, where one is marked, the title. | `figure.table figcaption.caption` | `Table Caption` | `Table Caption` |  |  |  |  | `table-figure` |  |
| table-wrapper | The scrollable wrapper around a data table, focusable so it scrolls from the keyboard. | `figure.table div.table` |  |  |  |  |  |  | `table-figure` |  |
| table | A data table, in its wrapper; thead and tbody as row groups; header cells scoped. | `table` | `Table` | `Table` |  | `table` |  |  |  |  |
| header-cell | A header cell, scoped by the algorithm: colgroup, rowgroup, row or col. | `th` |  | `Header Cell` (cell style) |  |  | `scope` one of `col`, `row`, `colgroup`, `rowgroup` |  |  |  |
| data-cell | A data cell. | `td` |  | `Data Cell` (cell style) |  |  |  |  |  |  |
| table-head | A paragraph in a header cell. | `figure.table p.head` | `Table Head` | `Table Head` |  |  |  |  | `table-figure` |  |
| table-text | A paragraph in a data cell. | `figure.table p.text` | `Table Text` | `Table Text` |  |  |  |  | `table-figure` |  |
| table-note | A footnote of the table's own, on something in the table, set under it. It is no part of the caption and is not in the list of tables. | `figure.table p.note` | `Table Note` | `Table Note` |  |  |  |  | `table-figure` |  |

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

