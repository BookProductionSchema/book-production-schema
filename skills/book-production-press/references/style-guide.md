<!-- Generated from book-production-press 0.2.0: the house's style guide, its `README.md`; regenerate, do not edit. -->

# Book Production Press

The house profile of Book Production Press, the Book Production Schema's own imprint and the house of the demonstration title: a plain nonfiction book, produced to the standard. The profile is `book-production-press.yaml`; this file is the house's style guide, which the house's rules cite, and says how the house's files are made.

## What the house keeps, and why

The base holds what most publishers are likely to need, and a plain nonfiction book needs about a third of it. The house adds no entry of its own. It switches off every base entry its books do not use, each with `disabled` in the profile, so that its schema, its Word template, its editorial guide and its exemplar hold what such a book needs and no more. Nothing is cut from the base: a house that needs parts, an index or mathematics switches less off.

| What a book of the house has | The base's entries it keeps |
|---|---|
| a cover | `cover`, `cover-image` |
| a title page | `title-page` with its title, `subtitle`, `authors`, `title-page-edition`, `title-page-publisher` |
| a plain copyright page | `copyright` with its title and `copyright-text` |
| the contents | `toc` with its title and `toc-list` |
| an introduction | `introduction` with its title |
| chapters | `chapter` with `chapter-number` and its title, whose number is `number`, `label`, `ordinal` and `title-proper` |
| two levels of head | `section`, with `head-a` and `head-b` |
| text | `text-first`, `text`, `text-break` |
| a quotation | `quote` with `quote-text` |
| lists | `list-number`, `list-bullet`, and `list`, which has no marker; `list-head`, the head over a list |
| a figure | `figure` with its caption, `figure-media`, `figure-alt` and `figure-credits`; `image`, and `image-inline` in a line of text |
| a table | `table-figure` with its caption, `table-wrapper`, `table`, `header-cell`, `data-cell`, `table-head`, `table-text`, `table-note`, and the generated `table-skip` |
| a box with a title | `box` with `box-title`, `box-text-first`, `box-text` and `box-list` |
| footnotes | `footnote` with `footnote-text`, and `note-ref` |
| the inline styles | `emphasis`, `strong`, `superscript`, `subscript`, `small-caps`, `citation`, `language` |
| links | `link`, `url`, `anchor` |
| page markers, from the typeset book | `pagebreak` |
| a bibliography | `bibliography` with its title and `bibliography-entry` |
| a page about the author | `about-the-author` with its title |

That is 76 of the base's 216 entries. Everything else is off: parts, the half title, the dedication and the epigraph page, the other sections of the front and back matter, the lists of illustrations and tables, endnotes, the glossary and the index, Heads C and D, verse, dialogue and pull quotes, the other lists, long descriptions, recordings and mathematics.

Four of the entries the house keeps name, in their structure, an entry it has switched off, and the profile mends each with a patch of its own (never by changing the base): the copyright page admits its paragraphs and a page marker, a section's heading is `head-a` or `head-b`, and a figure and a table are in no list, since the house has no list of illustrations or of tables.

## The house's rules

These are the rules the house's patches state, in sentences. A rule cites the heading it comes from.

### Covers and navigation

- The cover's text alternative names the book and its author. The house judges a poor one a failure, not the base's warning: its books are the standard's own showcase for accessibility.
- The landmarks name the contents as well as where the body begins.
- An image over Apple Books' 5.6-million-pixel limit, and a table over the measure Kindle recommends, are for a person to decide: a warning from either makes a title conditional (`audit.determination.must_review`, beside the base's own `cover.pixels.min`).

### Metadata

- The publisher is `Book Production Press`, exactly.
- The rights statement names the Apache License, Version 2.0, under which the house publishes, as the standard and its documentation are published.
- The accessibility summary is the house's own sentence, exactly: "This publication meets EPUB Accessibility 1.1 and WCAG 2.2 Level AA. It has a table of contents, a page list, structured headings and landmarks, and every image has alternative text. It contains no hazards." It claims what the house's books have: the house has switched off long descriptions, recordings and video, so the sentence speaks of none.
- The accessibility hazard is `none`. The house certifies through the audit's record, so it states no `a11y:certifiedBy`.

### The specimen and the cover

- The house's specimen is the plain form (`specimen.form: plain`): the demonstration title, a book as an author of the house writes one. Its manuscript has no section code, no run-in labels and no parts.
- A cover is not a page of a manuscript. It is given with the manuscript, beside it: its image, and its description, which becomes the image's text alternative and names the book and its author.

### Conditions

- Beside the base's media, `print` and `digital`, the house has one edition, `edition-1`. A title states which edition it is, and what its manuscript conditions on the edition is in that edition alone.
- In a Word manuscript, conditional content is marked by condition codes in the section-code grammar: `<cond print>` opens and `</cond>` closes, around blocks in paragraphs of their own, or inline around a run. They are the only codes a manuscript of the house needs, and the demonstration title, which conditions nothing, has none.

## The house's look

The house stylesheet, `css/house.scss`, compiles every one of the base's partials under the house's settings (`css/house/_settings.scss`, which configures the base's `_settings.scss` before any partial loads it). The house adds no entry, so it has no partial of its own. The compiled `css/house.css` is complete and holds the rules of what the house keeps: the rule of an entry the house has switched off is left out when the stylesheet is built (`css/README.md`, "A house's stylesheet"), since it would style a class no book of the house may carry. A book of the house links `css/house.css` and `css/fonts.css`, and not the base's stylesheet beside them. It keeps the base's rules for every stylesheet: sizes in `em`, no media queries, no backgrounds or fixed colours (rules and borders take `currentColor`), nothing beyond what the DAISY Knowledge Base lists as safe.

The settings follow the key rules of Matthew Butterick's *Butterick's Practical Typography* ("Summary of key rules", practicaltypography.com) where they apply to a reflowable book, in which the reader chooses the type size and the reading system the width of the page.

| Setting | The house's value | Why |
|---|---|---|
| text size | the reader's (`1em`) | *Practical Typography* gives 10 to 12 points in print and 15 to 25 pixels on the web. In an EPUB the reader sets the size, so the house sets none, and every other size is a proportion of the reader's. |
| line spacing, `$line` | 1.35 | *Practical Typography*: 120 to 145 per cent of the point size. 135 per cent is the middle of that range. |
| measure, `$measure` | `33em`, about 66 characters | *Practical Typography*: 45 to 90 characters a line. The reading system sets the width of the running text from the screen and the reader's type size, and paginates the body itself, so the house sets no width on the body. The measure holds a block set narrower than the page inside the range on a wide screen. |
| first-line indent, `$indent` | `1.5em` | *Practical Typography*: indent paragraphs or put space between them, not both, and make an indent between one and four times the point size. The house indents, by one and a half. |
| space, `$space` | `1.35em` | A space break, and the space above and below a block, is one line of the text, so blocks fall back into step with the lines around them. |
| type scale, `$scale-1` to `$scale-3`, `$small` | 1.2, 1.44, 1.728; 0.833 | The house's judgement, kept from the base: a scale of 1.2 keeps the largest heading under twice the text, so headings are told apart by size, weight and space together rather than by size alone. |

**The fonts.** The house sets its books in the base's two families, Source Serif 4 and Source Sans 3 (Adobe, SIL Open Font License 1.1). `css/fonts.css` declares them, every file named from one `fonts/` folder beside it: a book of the house copies the base's `css/fonts/` beside its copy of `fonts.css`.

## How the house's files are made

The profile is written by hand. Everything else is generated from it, and the next release regenerates it, or is written by hand where it says so:

- `grammar/classes.rnc` and `grammar/schematron/house.sch`, generated for the resolved profile: the classes and the rules of what the house keeps. The house adds no XHTML element, so it names no grammar of its own, and a validation under the house composes these two with the base's grammar and its empty include point (`grammar/README.md`, "Validating under a house").
- `css/house.scss` and `css/house/_settings.scss` by hand, compiled to `css/house.css`, less the rules of the entries switched off; `css/fonts.css` by hand. The hashes and version comments of both are recorded in the profile's `stylesheets`, and every selector of `house.css` reaches an entry of the resolved profile.
- `templates/word/`: the Word templates and their manifest, generated from the profile over the base's saved skeleton, with the styles of what the house keeps and no others: `book-production-press.dotx`, which the profile names, and one per platform with the base's keyboard shortcuts, `book-production-press-windows.dotx` and `book-production-press-mac.dotx`. Its `README.md` says which to use and lists the shortcuts.
- `docs/`: the house's schema pages, conversion specification, vocabulary reference and editorial guide, generated from the resolved profile, for the entries the house keeps. The field reference is the standard's alone, since it documents the format.
- `editorial-guide/` by hand: the house's own text for its editorial guide, one file per section it completes (`marking.md`, `notes.md`, `typing.md`), which `docs/editorial-guide.md` carries in its place.
- `skills/book-production-press/` in the standard's root: the house skill for agents, generated.
- `exemplar/book-production-press/` in the standard's root: the demonstration title, generated from the resolved profile in the plain form, using every entry the house keeps: its package, its EPUB, its manuscript, and beside the manuscript its cover's image and description.
