# Book Production Press

The house profile of Book Production Press, the Book Production Schema's own imprint. Its one title is the exemplar: the documentation of the standard, produced to the standard (D40). The profile is `book-production-press.yaml`; this file is the house's style guide, which the house's rules cite, and says how the house's files are made.

## What the house adds, and why

A book about a schema is full of things a novel never has. The house adds them to the base's vocabulary, and keeps every entry the base names, so its one book uses the whole standard.

| Entry | XHTML | Word style | What it is for |
|---|---|---|---|
| `code-listing` | `pre.code-listing` | `Code Listing` | program text or markup, line for line, its language in `data-language` |
| `listing` | `figure.listing` | `Listing Caption` | a numbered, captioned code listing, listed with the figures |
| `code-inline` | `code` | `Code` | a value, an expression or a command in the running text |
| `code-name` | `code.code-name` | `Code Name` | the name of an element, attribute, class, field, check or style |
| `code-path` | `code.code-path` | `Code Path` | a file or directory path |
| `term` | `dfn` | `Term` | the defining instance of a term |
| `specification-excerpt` | `blockquote.specification` | `Specification Excerpt` | words quoted from a public specification |
| `conformance` | `aside.conformance` | `Conformance Title` | what conformance requires, as numbered statements |
| `advanced` | `aside.advanced` | `Advanced Title` | a passage a first reading may skip |
| `specimen` | `aside.specimen` | `Specimen Title` | a vocabulary entry shown in use |

The paragraphs inside the excerpts and the boxes are `Specification Text`, `Conformance Text` and `Advanced Text`. The house's own XHTML elements, `pre`, `code` and `dfn`, are defined in its grammar, `grammar/house.rnc`, which the base's grammar includes in place of its own empty include point.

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
- The rights statement names the Apache License, Version 2.0, under which the standard and its documentation are published (D8).
- The accessibility summary is the house's own sentence, exactly: "This publication meets EPUB Accessibility 1.1 and WCAG 2.2 Level AA. It has a table of contents, a page list, structured headings and landmarks; every image has alternative text, and the complex ones a long description; every recording has a transcript and every video captions. It contains no hazards."
- The accessibility hazard is `none`. The house certifies through the audit's record, so it states no `a11y:certifiedBy`.

### Conditions

- Beside the base's media, `print` and `digital`, the house has one edition, `edition-1`: the first edition's statement on the copyright page is conditional on it.
- In a Word manuscript, conditional content is marked by condition codes in the section-code grammar: `<cond print>` opens and `</cond>` closes, around blocks in paragraphs of their own, or inline around a run (M3-S09).

## The reference scheme

The house names one reference scheme, `bps-conformance`, for the standard's conformance statements. An address is a chapter and a statement, `3.4`, its levels separated by a full stop. Each statement is a `bps:unit` with its address as `ref`; a statement that runs from a paragraph into its list is marked by `bps:milestone` start and end. Other parts of the book cite statements by `bps:ref` with `scheme="bps-conformance"`, as a range (`3.2-3.5`) or a list. The scheme is declared here rather than in the profile: a profile field would be read by a check that every address resolves, or by a pass that recognises references in prose, which are the Bible vertical's needs (D31) and wait for it.

## How the house's files are made

The profile is written by hand. Everything else is generated from it, by `just standard` in `kruxia-production`, or written by hand where it says so:

- `grammar/house.rnc` by hand, its hash recorded in the profile (`grammar.house`); `grammar/classes.rnc` and `grammar/schematron/house.sch` generated for the resolved profile, base included. `pubcli validate --profile book-production-press.yaml` composes them with the base's grammar.
- `css/house.scss` by hand, compiled to `css/house.css`; its hash and version comment are recorded in the profile.
- `templates/word/`: the Word templates and their manifest, generated from the profile over the base's saved skeleton.
- `docs/`: the house's schema pages, conversion specification, vocabulary reference and editorial guide, generated.
- `skills/book-production-press/` in the standard's root: the house skill for agents, generated (D49).
