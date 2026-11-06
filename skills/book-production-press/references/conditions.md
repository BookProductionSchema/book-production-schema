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

A section opens with its title in the section's title style: `Chapter Title`, `Head A`, `Box Title`, `Conformance Title`. The title style is the mark, so a chapter needs nothing else, and a box whose every paragraph is in the box's own styles (`Box Text`, `Box List`) ends at the first paragraph that is not.

Where that is not enough, a code says where the section starts and ends. A code is typed in a paragraph of its own, styled `Section`: the section's name in angle brackets opens it, and the same name after a slash closes it.

- `<conformance Conformance 2.1>` … `</conformance>`: a section with no title, its label after the name.
- `<box>`, then the box's title in `Box Title`, then a figure or a code listing, then `</box>`: a box that holds something in another feature's styles. The title after the code is the box's title, not a second box.
- A closing code has nothing after the name: `</box>`, never `</box Box 1>`.

Codes nest, and each closes in the order it opened.

### How this house marks conditional content

Some text belongs in one edition or one medium only: a page reference only in print, a link only in the digital edition, the first edition's statement only in the first edition. Word has no feature that marks text for any condition you name, so the house marks it with a condition code, in the same form as a section code.

- `<cond print>` opens and `</cond>` closes. The name is one or more of the house's conditions: the media `print` and `digital`, the edition `edition-1`, and the targets `kindle`, `adobe`, `nook`, `kobo` and `app`. `<cond digital kindle>` is digital and only for Kindle.
- **Around paragraphs**, each code goes in a paragraph of its own, styled `Section`:

  `<cond print>`
  This printed edition is the source of the page numbers in the digital edition's page list.
  `</cond>`

  A condition may hold a whole section, and a section may hold a condition; close the inner one first.
- **Within a paragraph**, type the codes around the words they condition, in the paragraph's own style: `as shown <cond print>on page 12</cond><cond digital>in the figure</cond>`.
- Do not hide conditional text with Word's hidden-text formatting, and do not use `IF` fields or content controls for it: each is lost or misread when the manuscript is converted.
