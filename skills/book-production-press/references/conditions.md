<!-- Generated from book-production-press 0.2.0 and the house's editorial guide (`editorial-guide/marking.md`); regenerate, do not edit. -->

# Conditions

Some content belongs in one medium, one edition or one rendering target only. In the canonical XML an element is conditioned by `bps:cond`, whose value is a space-separated list of condition names, each matched whole; content with no `bps:cond` belongs in every rendering. Names of one kind are alternatives and kinds combine, so `print edition-1` is in the printed first edition only. A rendering declares the conditions it satisfies: an EPUB declares `digital`, and keeps only what that admits.

## The conditions of this profile

| Condition | Kind | What it is for |
|---|---|---|
| `print` | medium | Content that appears only in print. |
| `digital` | medium | Content that appears only in digital renderings. |
| `kindle` | target | Content only the Kindle rendering carries. |
| `adobe` | target | Content only the Adobe Digital Editions rendering carries. |
| `nook` | target | Content only the Nook rendering carries. |
| `kobo` | target | Content only the Kobo rendering carries. |
| `app` | target | Content only an app export carries. |
| `edition-1` | edition | Content that appears only in the first edition. |

## In a Word manuscript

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
