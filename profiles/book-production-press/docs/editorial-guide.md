<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# Editorial guide

*The guide of `book-production-press 0.2.0`. The house's own text is written by hand in `editorial-guide/` beside its profile; everything else follows from the profile and regenerates with it.*

## 1. How a manuscript is styled

Every paragraph has a style from the template, and every run of text that is not plain has a character style. Nothing is formatted by hand: no bold or italic that is not a style, no spaces or tabs for indents, no typed numbers for lists or headings.

A section (a chapter, a box) opens with the style of its heading, `Chapter Title` or `Box Title`, or with its code in a paragraph of the `Section` style, `<chapter 1>` to `</chapter>`; the heads inside it, `Head A` and `Head B`, open its subsections, and nest by their outline levels: a head of a lower rank opens a subsection, and a head of a higher rank closes the subsections back to its own. A feature with no heading, a figure or a block of a copyright page, opens with its first paragraph in the styles spelled under its name and closes at the first paragraph not in them, or is marked with its code. A list is its level styles, one per depth, `List Number 1` inside `List Number 2`.

### How this house marks sections

A section opens with its title in the section's title style: `Introduction Title`, `Chapter Title`, `Head A`, `Box Title`. The title style is the mark, and a book of this house needs no other:

- **A chapter** is its number line in `Chapter Number`, its title in `Chapter Title`, and everything up to the next chapter's.
- **A section of a chapter** is its head, `Head A`, and everything up to the next `Head A`; a `Head B` opens a section inside it. Once a chapter has a head, every paragraph after it belongs to a section, so put what the whole chapter has to say before its first head.
- **A box** is its title in `Box Title` and the paragraphs in the box's own styles after it (`Box Text First`, `Box Text`, `Box List 1`). It ends at the first paragraph that is not in them, so give every box a title, and keep a figure, a table or a quotation outside it. Two boxes do not stand one straight after the other: a paragraph of text goes between, since nothing but a code could say where the first ends.
- **A list** is its paragraphs in the list's level styles (`List Number 1`, `List Bullet 1`, `List 1`, and the deeper levels'). A list that has a head has it in a paragraph of its own directly above, in `List Head`.
- **A quotation, a figure and a table** are the paragraphs in their own styles (`Quote Text`; `Figure Caption`, `Figure Media`, `Figure Alt`, `Figure Credits`; `Table Caption`, the table, `Table Note`), and each ends at the first paragraph that is not. Two quotations do not stand one straight after the other: a paragraph of text goes between.
- **A caption's title** is marked with the character style `Caption Title`, at the head of the caption; the caption's other words follow it in the same paragraph, with no line break typed between, and a caption need have no title. A second paragraph in the caption's style, straight after the first, is a second paragraph of the same caption. The lists of a book's figures and tables take a caption's title, and a caption with no title marked is listed by its first paragraph whole.

The base has section codes, a section's name in angle brackets in a paragraph of the `Section` style, for what a title style cannot say. This house's books are written so that none is needed, and a manuscript of the house has no paragraph in `Section` but a condition's.

### How this house marks conditional content

Some text belongs in one edition or one medium only: a page reference only in print, a link only in the digital edition, the first edition's statement only in the first edition. Word has no feature that marks text for any condition you name, so the house marks it with a condition code, the one code its manuscripts use.

- `<cond print>` opens and `</cond>` closes. The name is one or more of the house's conditions: the media `print` and `digital`, the edition `edition-1`, and the targets `kindle`, `adobe`, `nook`, `kobo` and `app`. `<cond digital kindle>` is digital and only for Kindle.
- **Around paragraphs**, each code goes in a paragraph of its own, styled `Section`:

  `<cond print>`
  This printed edition is the source of the page numbers in the digital edition's page list.
  `</cond>`

- **Within a paragraph**, type the codes around the words they condition, in the paragraph's own style: `as shown <cond print>on page 12</cond><cond digital>in the figure</cond>`.
- Do not hide conditional text with Word's hidden-text formatting, and do not use `IF` fields or content controls for it: each is lost or misread when the manuscript is converted.


## 2. Which style for what

### Cover

| Use | For |
|---|---|
| the code `<cover>`, or a break | The cover document, first in the spine and not linear; one image. |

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

### Contents page

| Use | For |
|---|---|
| `TOC Title`, or the code `<toc>` | The contents. |
| `TOC 1`, `TOC 2` (the list style `TOC List`) | The ordered list of contents items. |

### Introduction

| Use | For |
|---|---|
| `Introduction Title`, or the code `<introduction>` | An introduction. |

### Chapter

| Use | For |
|---|---|
| `Chapter Title`, or the code `<chapter>` | A chapter; a numbered chapter's title carries the number group. |
| `Chapter Number` | The number line of a chapter opener. |

### Bibliography

| Use | For |
|---|---|
| `Bibliography Title`, or the code `<bibliography>` | Works cited. |
| `Bibliography Entry` | One work cited. |

### About the Author

| Use | For |
|---|---|
| `About the Author Title`, or the code `<about-the-author>` | About the author. |

### Sections and headings

| Use | For |
|---|---|
| `Head A` or `Head B`, or the code `<section>` | An interior section below a chapter, at any depth; its heading is one of the heads, by the editor's choice. |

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

### Quotes

| Use | For |
|---|---|
| the code `<quote>`, or the styles spelled `Quote …` | A block quotation of one or more paragraphs. |
| `Quote Text` | A paragraph of a block quotation. |

### Lists

| Use | For |
|---|---|
| `List Head` | The head of a list, in a paragraph of its own directly above the list. |
| `List Number 1`, `List Number 2`, `List Number 3` (the list style `List Number`) | A numbered list. |
| `List 1`, `List 2`, `List 3` (the list style `List`) | An unordered list with no marker. |
| `List Bullet 1`, `List Bullet 2`, `List Bullet 3` (the list style `List Bullet`) | A bulleted list. |

### Figures

| Use | For |
|---|---|
| the code `<figure>`, or the styles spelled `Figure …` | A figure: one image and its caption; never a table. |
| `Figure Caption` | The caption of a figure: its paragraphs, the first with the label, the number and, where one is marked, the title. |
| `Figure Media` | The paragraph that holds the figure's image. |
| `Figure Alt` | The alternative text, as typed in the manuscript; the converter moves it to the image's alt. |
| `Figure Credits` | The credit line of a figure. |

### Tables

| Use | For |
|---|---|
| the code `<table-figure>`, or the styles spelled `Table …` | A table with its caption. |
| `Table Caption` | The caption of a table: its paragraphs, the first with the label, the number and, where one is marked, the title. |
| `Table` | A data table, in its wrapper; thead and tbody as row groups; header cells scoped. |
| `Table Head` | A paragraph in a header cell. |
| `Table Text` | A paragraph in a data cell. |
| `Table Note` | A footnote of the table's own, on something in the table, set under it. It is no part of the caption and is not in the list of tables. |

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

Use Word's footnotes, bookmarks for anything a cross-reference points at, its cross-reference fields, hyperlinks, comments and tracked changes, as you already do. Each is carried into the book; comments and tracked changes are counted and reported when the manuscript is converted, never refused.

### Notes

A note is a note in Word, never a superscript number typed into the text. In this house every note is a footnote: use Insert Footnote at the word the note belongs to. The book sets the note after the paragraph that calls it, so a reader meets it where it is called, on the page or the screen. The house has no endnotes, so do not use Insert Endnote.

Never type the note's number, and never write a note's text as an ordinary paragraph at the end of a chapter: Word numbers notes, and the book numbers them again, per chapter.

A note is a sentence or two, with its source. A note that runs to several paragraphs is a sign that it wants to be a box instead, or a part of the text.

### Queries to the author

A query is a Word comment on the words it concerns, never text typed into the manuscript. Ask one question per comment, as a question: "Should this say which edition the figure is from?" The author answers in a reply to the comment and changes the text with Track Changes on. The comments and the changes are counted when the manuscript is converted, and none of them reaches the book.

## 4. What not to type

- Chapter, figure and table numbers, and the words "Chapter", "Figure", "Table" before them: they are generated.
- Page numbers, and "see page": a cross-reference field does it.
- List numbers and bullets: a list style does it.
- The entries of the contents, of a list of figures or tables and of the index, and the notes under a notes heading: they are made from the book. A manuscript written from a package shows them, each in its own style, for whoever designs the template: the contents and the lists typed and linked to what they list, the index as the result of its field. A conversion sets them aside and makes them again, so they need not be kept right by hand; anything else typed among them is not theirs, stays where it is, and is refused when the package is validated.
- There are two ways to have a contents in a manuscript, and either may be used. Word's own, generated from the headings (a `TOC` field, which a list of figures is too), is for a draft: what Word shows for it is dropped when the manuscript is converted, with a notice that it was there, and nothing more is said of it. Or the contents may be typed and styled by hand, each entry in its level's style and linked to the heading it lists (Insert, Link, to the heading or to a bookmark on it) or not linked at all. Neither is the contents of the book: the contents of the typeset pages and of the EPUB is always made from the book's headings, by the house's rules.
- A contents typed by hand is compared with the one made from the book, and so is a part's contents and a list of figures or tables. Where they differ the conversion says so, in notices (`ingest.contents.differs`): an entry typed for a heading the book's contents leaves out; a heading the book's contents lists that has no typed entry; an entry whose words are not its heading's (case, spacing, punctuation, and a number or a label before the title, make no difference, and neither does a page number after a tab); an entry at another level; an entry in another place; and an entry that matches no heading. A notice names the entry by its number in the typed contents and the heading by its `id`. A notice is never an error and holds nothing up: it says that the book's contents will not be what was typed there. If the typed entry is right, the heading is what to change, or the house's rule for what its contents lists, which is stated in its profile; if the book's contents is right, nothing needs doing.
- A style name from an earlier template: `TOC Level 1` (now `TOC 1`) and `TOC Level 2` (now `TOC 2`). Each is Word's own style now, and a manuscript that still has the old name is not converted: every paragraph in it is reported as a style the profile does not name (`ingest.style.unmapped`), the entries under the contents' or the index's heading among them. Attach the current template and give those paragraphs the new style, or delete the entries, which are made again.
- Blank paragraphs for space: a style's spacing, or `Text Break` after a space break.

In this house, also:

- The cover: it is not a page of the manuscript. Its image and its description, which is read to a reader who cannot see it, are given with the manuscript, beside it.
- The lines of the contents: under its title, `TOC Title`, insert Word's own table of contents, and never type or correct a line of it. The book lists the introduction, the chapters and the back matter again from their own titles.
