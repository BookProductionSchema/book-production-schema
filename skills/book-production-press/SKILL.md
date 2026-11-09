---
name: book-production-press
description: Use when writing, checking, repairing or converting a book of Book Production Press (the house profile book-production-press) in the Book Production Schema (BPS) - XHTML content documents in the BPS vocabulary and the house's own, validated against the house's grammar and Schematron - or when marking a Word manuscript in the house's template. Covers the house's entries, rules, conditions, reference scheme and style guide beside the base's. Open and Apache-licensed; needs only public tools.
---

<!-- Generated from book-production-press 0.2.0; regenerate, do not edit. -->

# Book Production Press

This is the skill of Book Production Press, a house of the Book Production Schema. Its profile, `book-production-press`, extends the base: a book of the house uses the house's own entries, rules and templates beside everything the base names. Read [the house's style guide](references/style-guide.md), and [this house](#this-house) below, before you write.

The Book Production Schema (BPS) is an open standard for producing books. It names every part of a book once - a chapter, a footnote, a figure's caption, an index entry - and says how each is carried: as an XHTML element and class in the canonical XML, as a Word style, and as an EPUB `epub:type` and ARIA role. A publisher's house states what it requires in a profile, which extends the base.

This skill follows the profile `book-production-press 0.2.0` (hash `d8eb72f91c7fd7fe9d16d7fd23236c3a0f940ef9e2faa521b0550429880654c0`): 227 entries, 48 of them sections.

## The loop

1. **Write or repair the package.** A package is a control file, `package.xml`, and one XHTML content document per top-level part of the book, with its images and stylesheet. Read [the package model](references/package.md), and give the control file every item of [the metadata the profile requires](references/metadata.md): `validate.sh` does not check the metadata, and the audit does.
2. **Mark every part of the book with its entry.** Each entry is an element and a class, selected inside its container where it has one: `section.chapter`, `p.text-first`, `aside.box p.text`. A section's heading is `h1` to `h6` by its depth, never its look, with the heading entry's class. Find entries by what they mean in [the vocabulary](references/vocabulary.md).
3. **Validate.** `scripts/validate.sh <package-directory>` runs the grammar (Jing) and the Schematron (Saxon) over every content document and the control file, and prints every finding. It needs Java and the public tools named at its head.
4. **Read each finding, fix the cause, validate again**, until it prints none. A Schematron finding names its rule (`fig.img.alt`), its severity and the element; a grammar finding names the line. One cause often makes several findings.

## Auditing an EPUB

A built EPUB is audited by the public tools and by the profile's checks. `scripts/epubcheck.sh <book.epub>` runs EPUBCheck and `scripts/ace.sh <book.epub>` runs DAISY Ace. The profile's own checks are specified in [the checks](references/checks.md), and [fixing](references/fixing.md) says how each finding is repaired. To repair an EPUB, unzip it, fix the files, and repack it with `scripts/pack.sh <directory> <book.epub>`, which writes the `mimetype` entry first and uncompressed as EPUB requires.

## When the source is a Word manuscript

Each Word paragraph and character style maps to exactly one entry, and each section is opened by a section code (`<chapter 1>`), by the style of its heading entry (`Chapter Title`), or by Word's own structure, in that order; sections opened by headings nest by the outline levels of the heading styles. See [Word styles and codes](references/word-styles.md).

## The references

| Reference | What it holds |
|---|---|
| [vocabulary](references/vocabulary.md) | every entry: selector, meaning, Word style, code, the container it sits in |
| [word-styles](references/word-styles.md) | what a converter produces for each style, code and Word feature |
| [package](references/package.md) | the control file, the spine, includes and the package's checks |
| [extensions](references/extensions.md) | the `bps:` namespace: what tooling may write beyond XHTML |
| [profile-format](references/profile-format.md) | how a profile is written, layered and identified |
| [profile-fields](references/profile-fields.md) | every field of a profile |
| [metadata](references/metadata.md) | the package metadata the profile requires and prohibits |
| [checks](references/checks.md) | the audit's checks: purpose, severity, citation, fixtures |
| [fixing](references/fixing.md) | how each check's finding is repaired |
| [style-guide](references/style-guide.md) | the house's rules in sentences, its look, and its reference scheme |
| [conditions](references/conditions.md) | the house's conditions, and how a manuscript marks them |

## Rules that save a round

- Use the vocabulary's elements and classes only; the grammar refuses a class it does not know, and a stray attribute or child.
- Write no inline style. The look is the stylesheet's.
- Every image has its `alt`; an empty `alt` only for a purely decorative image.
- The `bps:` extensions are written by tools, not typed; leave those already present as they are.
- Generated text (a chapter's label and number, the contents, the index list) is generated: do not type it where the vocabulary says so.

## This house

The house's profile is `book-production-press 0.2.0`, and its lineage `bps-base > book-production-press`: everything below is what the house adds to the base or changes in it, from the house's own profile file.

### Its own entries

| Entry | Selector | Word style | What it is for |
|---|---|---|---|
| `code-listing` | `pre.code-listing` | `Code Listing` | Program text or markup, set as it is written, line for line; its language in data-language. |
| `listing` | `figure.listing` | the code `<listing>`, or its members' styles (`Listing Caption`) | A numbered, captioned code listing: one code listing and its caption, listed with the figures. |
| `listing-caption` | `figure.listing figcaption.caption` | `Listing Caption` | The caption of a listing, with its label and number. |
| `code-inline` | `code` | `Code` | Code in the running text: a value, an expression, a command. |
| `code-name` | `code.code-name` | `Code Name` | The name of an element, attribute, class, field, check or style, in the running text. |
| `code-path` | `code.code-path` | `Code Path` | A file or directory path, in the running text. |
| `term` | `dfn` | `Term` | The defining instance of a term, linked to its glossary entry where the glossary has one. |
| `specification-excerpt` | `blockquote.specification` | the code `<specification-excerpt>`, or its members' styles (`Specification Text`) | Words quoted from a public specification, with its address in cite and a closing source paragraph naming it. |
| `specification-text` | `blockquote.specification p.text` | `Specification Text` | A paragraph of a specification excerpt. |
| `conformance` | `aside.conformance` | `Conformance Title`, or the code `<conformance>` | What conformance to the standard requires, as numbered statements, each a unit of the house's reference scheme. |
| `conformance-title` | `aside.conformance h*.title` | `Conformance Title` | The heading that opens a conformance statement, when it has one. |
| `conformance-text` | `aside.conformance p.text` | `Conformance Text` | A paragraph of a conformance statement. |
| `advanced` | `aside.advanced` | `Advanced Title`, or the code `<advanced>` | A passage a first reading may skip, marked in the margin in print and by its label in the EPUB. |
| `advanced-title` | `aside.advanced h*.title` | `Advanced Title` | The heading that opens a passage a first reading may skip. |
| `advanced-text` | `aside.advanced p.text` | `Advanced Text` | A paragraph of a passage a first reading may skip. |
| `specimen` | `aside.specimen` | `Specimen Title`, or the code `<specimen>` | A vocabulary entry shown in use, in the reference part; it holds whatever flow the entry it shows may sit in. |
| `specimen-title` | `aside.specimen h*.title` | `Specimen Title` | The heading that opens a specimen. |

### Its rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `bpp.listing.language` | warning | Every code listing names its language in data-language. | Book Production Press style guide (README.md, Code) |
| `bpp.listing.structure` | failure | A listing holds one code listing and a caption, and no image. | Book Production Press style guide (README.md, Code); HTML figure element |
| `bpp.specification.cited` | failure | A specification excerpt ends with a source paragraph naming the specification, its version and its section. | Book Production Press style guide (README.md, Quotation) |
| `struct.spans.nesting` | warning | Character styles do not nest: an element that carries one holds no other, so each run maps to one character style. | Book Production Schema vocabulary §1 (lossless round trip to character styles) |

### What it changes in the base

- The check `cover.alt`: its severity is failure.
- The check `nav.landmarks.present`: its `required` is `["toc","bodymatter","index"]`.
- A warning from `fig.image.pixels` or `table.as-text` must be reviewed by a person: it makes the determination conditional, not clean.
- The package must state `dc:publisher`: Every book the house publishes names the house as its publisher, exactly.
- The package must state `dc:rights`: The house's books are the standard's own documentation, under the Apache License 2.0 with the rest of it.
- The metadata rule `accessibility-summary` takes the house's own value ([metadata](references/metadata.md)).
- The metadata rule `accessibility-hazard` takes the house's own value ([metadata](references/metadata.md)).

### Its Word template

An editor works in `profiles/book-production-press/templates/word/book-production-press.dotx`, which carries every style of the resolved profile. Beside it, `profiles/book-production-press/templates/word/book-production-press-windows.dotx` and `profiles/book-production-press/templates/word/book-production-press-mac.dotx` carry the house's keyboard shortcuts:

| Style | Windows | Mac |
|---|---|---|
| `Strong` | Ctrl+B | Cmd+B |
| `Emphasis` | Ctrl+I | Cmd+I |
| `Small Caps` | Ctrl+Shift+K | Cmd+Shift+K |
| `Superscript` | Ctrl+Shift+= | Cmd+Shift+= |
| `Subscript` | Ctrl+= | Cmd+= |
| `Code Listing` | Ctrl+Alt+Shift+P | Cmd+Option+Shift+P |
| `Code` | Ctrl+Alt+Shift+C | Cmd+Option+Shift+C |
| `Code Name` | Ctrl+Alt+Shift+N | Cmd+Option+Shift+N |
| `Term` | Ctrl+Alt+Shift+T | Cmd+Option+Shift+T |
| `Specification Text` | Ctrl+Alt+Shift+X | Cmd+Option+Shift+X |

### Its conditions, its reference scheme and its style guide

[Its conditions](references/conditions.md) say which content belongs in one medium, edition or target, and how a Word manuscript marks it with condition codes (`<cond print>` ... `</cond>`). [Its style guide](references/style-guide.md) states its rules in sentences, gives the reason for its look, and declares its reference scheme, the form of the addresses `bps:unit` carries.

## The licence

The standard and this skill are Apache 2.0.
