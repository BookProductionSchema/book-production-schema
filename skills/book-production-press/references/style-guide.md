<!-- Generated from book-production-press 0.2.0: the house's style guide, its `README.md`; regenerate, do not edit. -->

# Book Production Press

The house profile of Book Production Press, the Book Production Schema's own imprint. Its one title is the exemplar: the documentation of the standard, produced to the standard. The profile is `book-production-press.yaml`; this file is the house's style guide, which the house's rules cite, and says how the house's files are made.

## What the house adds, and why

A book about a schema is full of things a novel never has. The house adds them to the base's vocabulary, and keeps every entry the base names, so its one book uses the whole standard.

| Entry | XHTML | Word style | What it is for |
|---|---|---|---|
| `code-listing` | `pre.code-listing` | `Code Listing` | program text or markup, line for line, its language in `data-language` |
| `listing` | `figure.listing` | (none: an object) | a numbered, captioned code listing, listed with the figures |
| `listing-caption` | `figcaption.caption` within the listing | `Listing Caption` | the listing's caption, with its label and number |
| `code-inline` | `code` | `Code` | a value, an expression or a command in the running text |
| `code-name` | `code.code-name` | `Code Name` | the name of an element, attribute, class, field, check or style |
| `code-path` | `code.code-path` | `Code Path` | a file or directory path |
| `term` | `dfn` | `Term` | the defining instance of a term |
| `specification-excerpt` | `blockquote.specification` | (none: a group, opened by its `Specification Text` or by codes) | words quoted from a public specification, their address in `cite` |
| `conformance` | `aside.conformance` | (none: a section, opened by `Conformance Title` or by codes) | what conformance requires, as numbered statements |
| `advanced` | `aside.advanced` | (none: a section, opened by `Advanced Title` or by codes) | a passage a first reading may skip |
| `specimen` | `aside.specimen` | (none: a section, opened by `Specimen Title` or by codes) | a vocabulary entry shown in use |

The headings of the boxes are the heading entries `conformance-title`, `advanced-title` and `specimen-title` (`Conformance Title`, `Advanced Title`, `Specimen Title`, each optional); the paragraphs inside the excerpts and the boxes are `Specification Text`, `Conformance Text` and `Advanced Text`. The house's own XHTML elements, `pre`, `code` and `dfn`, are defined in its grammar, `grammar/house.rnc`, which the base's grammar includes in place of its own empty include point.

## The house's rules

These are the rules the house's assertions and patches state, in sentences. An assertion cites the heading it comes from.

### Code

- Every code listing names its language, in `data-language`: `xml`, `rnc`, `yaml`, `css`, `shell`, `json`. A listing that is not in any language says `text`.
- A listing holds exactly one code listing and its caption, and no image. A picture of code is never code.
- Names in the running text are set as names: an element is `code-name`, a file is `code-path`, a value is `code-inline`.
- A listing or a piece of code carries only the house's classes, and a defined term none; the house grammar refuses any other. A code listing may stand on its own in the text, unnumbered; a numbered one is a `listing`.

### Quotation

- A specification excerpt gives the address of what it quotes in `cite`, and ends with a source paragraph naming the specification, its version and its section.
- An excerpt quotes; it never paraphrases. A paraphrase is the book's own text, with the specification cited.

### Covers and navigation

- The cover's text alternative names the book and its author. The house judges a poor one a failure, not the base's warning: its books are the standard's own showcase for accessibility.
- The landmarks name the contents and the index as well as where the body begins, because a technical book is consulted, not read straight through.

### Metadata

- The publisher is `Book Production Press`, exactly.
- The rights statement names the Apache License, Version 2.0, under which the standard and its documentation are published.
- The accessibility summary is the house's own sentence, exactly: "This publication meets EPUB Accessibility 1.1 and WCAG 2.2 Level AA. It has a table of contents, a page list, structured headings and landmarks; every image has alternative text, and the complex ones a long description; every recording has a transcript and every video captions. It contains no hazards."
- The accessibility hazard is `none`. The house certifies through the audit's record, so it states no `a11y:certifiedBy`.

### Conditions

- Beside the base's media, `print` and `digital`, the house has one edition, `edition-1`: the first edition's statement on the copyright page is conditional on it.
- In a Word manuscript, conditional content is marked by condition codes in the section-code grammar: `<cond print>` opens and `</cond>` closes, around blocks in paragraphs of their own, or inline around a run.

## The house's look

The house stylesheet, `css/house.scss`, compiles every one of the base's partials under the house's settings (`css/house/_settings.scss`, which configures the base's `_settings.scss` before any partial loads it), and adds one partial for each kind of thing the house adds: `_code.scss`, `_terms.scss`, `_specification.scss`, `_conformance.scss`, `_advanced.scss` and `_specimen.scss`. The compiled `css/house.css` is complete, the base's rules and the house's, so a book of the house links it and `css/fonts.css`, and not the base's stylesheet beside them. It keeps the base's rules for every stylesheet: sizes in `em`, no media queries, no backgrounds or fixed colours (rules and borders take `currentColor`), nothing beyond what the DAISY Knowledge Base lists as safe.

The settings follow the key rules of Matthew Butterick's *Butterick's Practical Typography* ("Summary of key rules", practicaltypography.com) where they apply to a reflowable book, in which the reader chooses the type size and the reading system the width of the page.

| Setting | The house's value | Why |
|---|---|---|
| text size | the reader's (`1em`) | *Practical Typography* gives 10 to 12 points in print and 15 to 25 pixels on the web. In an EPUB the reader sets the size, so the house sets none, and every other size is a proportion of the reader's. |
| line spacing, `$line` | 1.35 | *Practical Typography*: 120 to 145 per cent of the point size. 135 per cent is the middle of that range; code in the text is set smaller than the text (below), so the line need not open further to make room for it. |
| measure, `$measure` | `33em`, about 66 characters | *Practical Typography*: 45 to 90 characters a line. The reading system sets the width of the running text from the screen and the reader's type size, and paginates the body itself, so the house sets no width on the body. The measure holds the blocks the house sets apart, specimens and specification excerpts, inside the range on a wide screen. |
| first-line indent, `$indent` | `1.5em` | *Practical Typography*: indent paragraphs or put space between them, not both, and make an indent between one and four times the point size. The house indents, by one and a half. |
| space, `$space` | `1.35em` | A space break, and the space above and below a block, is one line of the text, so blocks fall back into step with the lines around them. |
| type scale, `$scale-1` to `$scale-3`, `$small` | 1.2, 1.44, 1.728; 0.833 | The house's judgement, kept from the base: a scale of 1.2 keeps the largest heading under twice the text, so headings are told apart by size, weight and space together rather than by size alone. |
| code, `$mono` | Source Code Pro, then Menlo, Consolas, DejaVu Sans Mono, `monospace` | *Practical Typography* keeps monospaced fonts for code and for text that must appear exactly as typed, which is what the house's code entries are. Source Code Pro is Adobe's monospaced face, derived from Source Sans, so it sits with the base's Source Serif 4 and Source Sans 3; it is under the same licence. |
| code size and line, `$code-size`, `$code-line` | `0.9em`; 1.3 | Every character of a monospaced face is as wide as its widest, so code at the text's size looks larger than the text around it. A listing's lines are closer than the text's, still inside the range, so that more of a program is seen at once. |
| specimen rule, `$specimen-rule` | a double rule, `0.2em` | A specimen shows the vocabulary in use, and may hold boxes of its own; a double rule above and below sets it apart from the base's single-ruled boxes. |
| margin mark, `$margin-mark` | a solid rule, `0.3em` | The house's mark for a passage a first reading may skip (below). |

**The house's marks.**

- A passage a first reading may skip, an `advanced` aside, is marked by a heavy rule down its left margin, and labelled by its title, which begins "On a second reading". The label is in the text, so a reading system that ignores the rule still shows it. The mark is the house's own and imitates no other book's sign.
- A specification excerpt is set in the sans, indented both sides, so that a specification's words are never taken for the book's.
- A conformance statement hangs its number, its later lines indented past it, so the statements can be found by number.
- Code is never hyphenated, since a hyphen added at a line's end would read as part of the code; a long line of a listing wraps rather than running off the page, and a path may break after any character, as a URL may. A name is set upright, even in italic text.
- A defined term is in italic at its defining instance.

**The fonts.** `css/fonts/` holds Source Code Pro (Adobe, SIL Open Font License 1.1, `css/fonts/source-code-pro-LICENSE.md`) in regular, italic, bold and bold italic, as WOFF2, from Adobe's release 2.042R-u/1.062R-i/1.026R-vf (`github.com/adobe-fonts/source-code-pro`), TrueType-flavoured like the base's. `css/fonts.css` declares the base's two families and Source Code Pro, every file named from one `fonts/` folder beside it: a book of the house copies the base's `css/fonts/` and this profile's into the one `fonts/` folder beside its copy of `fonts.css`.

## The reference scheme

The house names one reference scheme, `bps-conformance`, for the standard's conformance statements. An address is a chapter and a statement, `3.4`, its levels separated by a full stop. Each statement carries its address in `bps:unit`, with `bps:scheme="bps-conformance"`, on the element that is the statement; a statement that runs from a paragraph into its list is marked by a start and an end anchor carrying the same address. Other parts of the book cite a statement by a cross-reference, a link to the statement whose text is filled from it; a range (`3.2-3.5`) or a list is a cross-reference to each statement it names. The scheme is declared here rather than in the profile: a profile field would be read by a check that every address resolves, or by a pass that recognises references in prose, and the standard has neither yet.

## How the house's files are made

The profile is written by hand. Everything else is generated from it, and the next release regenerates it, or is written by hand where it says so:

- `grammar/house.rnc` by hand, its hash recorded in the profile (`grammar.house`); `grammar/classes.rnc` and `grammar/schematron/house.sch` generated for the resolved profile, base included. A validation under the house composes them with the base's grammar (`grammar/README.md`, "Validating under a house").
- `css/house.scss` and its partials under `css/house/` by hand, compiled to `css/house.css` by a Sass compiler (`sass css/house.scss css/house.css`); `css/fonts.css` by hand. The hashes and version comments of both are recorded in the profile's `stylesheets`, and every selector of `house.css` reaches an entry of the resolved profile.
- `templates/word/`: the Word templates and their manifest, generated from the profile over the base's saved skeleton: `book-production-press.dotx`, which the profile names, and one per platform with the house's keyboard shortcuts, `book-production-press-windows.dotx` and `book-production-press-mac.dotx`. Its `README.md` says which to use and lists the shortcuts.
- `docs/`: the house's schema pages, conversion specification, vocabulary reference and editorial guide, generated from the resolved profile, the base's entries beside the house's. The field reference is the standard's alone, since it documents the format.
- `editorial-guide/` by hand: the house's own text for its editorial guide, one file per section it completes (`marking.md`, `notes.md`, `typing.md`, `index.md`, `listings.md`), which `docs/editorial-guide.md` carries in its place.
- `skills/book-production-press/` in the standard's root: the house skill for agents, generated.
