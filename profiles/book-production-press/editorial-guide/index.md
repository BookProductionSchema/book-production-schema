<!-- The house's own text for the editorial guide's section on index entries, written by hand
     (M3-S05). `pubstandard docs editorial` places it as a section of its own in the house's
     editorial guide; this file is the source, not the output. -->

## Index entries

The index is made from entries marked in the text, never typed as a list. Mark an entry with Word's Mark Entry (Alt+Shift+X), at the place the reader should be sent, so that each entry is an `XE` field where it is used and the index itself is an `INDEX` field the book regenerates.

- **The heading** is a noun or a noun phrase, in the singular, as a reader would look it up: "profile", "conformance statement", "Word template". An element, a class or a check is indexed by its name exactly, in code: `figure.listing`, `cover.alt`.
- **A subentry** narrows its heading, joined by a colon in Mark Entry's field: `profile:patches`. The house goes to four levels, and seldom needs more than two.
- **Mark the place, not the page.** Put the entry on the paragraph, list item or heading that treats the subject, not on a passing mention. A subject treated over several paragraphs is marked once, at its start.
- **See and see also** are cross-references, chosen in Mark Entry: "Cross-reference: see conformance statement". Use "see" when the heading has no locators of its own and "see also" when it has.
- **A term defined in the book** is indexed where it is defined, in its `Term` style, as well as wherever else it is treated.

Never type an index, page numbers or "passim": the book generates them, and a digital edition has no pages.
