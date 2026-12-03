---
name: book-production-schema
description: Use when writing, checking, repairing or converting to a book package in the Book Production Schema (BPS) - XHTML content documents in the BPS vocabulary with a control file, validated against the BPS grammar and Schematron - or when mapping Word styles to BPS elements, or reading a BPS profile. Open and Apache-licensed; needs only public tools.
---

<!-- Generated from bps-base 0.4.0; regenerate, do not edit. -->

# The Book Production Schema

The Book Production Schema (BPS) is an open standard for producing books. It names every part of a book once - a chapter, a footnote, a figure's caption, an index entry - and says how each is carried: as an XHTML element and class in the canonical XML, as a Word style, and as an EPUB `epub:type` and ARIA role. A publisher's house states what it requires in a profile, which extends the base.

This skill follows the profile `bps-base 0.4.0` (hash `dca149468bf43a8f8b2289e3bec2d33a19cfa0f1b2be5b70a6a5830cfcef0c7a`): 216 entries, 45 of them sections.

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

## Rules that save a round

- Use the vocabulary's elements and classes only; the grammar refuses a class it does not know, and a stray attribute or child.
- Write no inline style. The look is the stylesheet's.
- Every image has its `alt`; an empty `alt` only for a purely decorative image.
- The `bps:` extensions are written by tools, not typed; leave those already present as they are.
- Generated text (a chapter's label and number, the contents, the index list) is generated: do not type it where the vocabulary says so.

## The licence

The standard and this skill are Apache 2.0.
