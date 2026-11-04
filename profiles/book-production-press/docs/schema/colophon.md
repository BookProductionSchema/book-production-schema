<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# colophon

The colophon, within the copyright page.

| | |
|---|---|
| Element and class | `section.colophon` |
| Kind | section |
| `epub:type` | `colophon` |
| `role` | `doc-colophon` |
| Word and InDesign style | `Copyright Colophon` (opens the section; its heading is `.colophon`) |
| Section code | `<colophon>` |
| Outline level in a manuscript | 2 |

## Structure

- sits directly inside [`copyright`](copyright.md)
- carries `aria-label` or `aria-labelledby`

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.colophon.meaning` | failure | `colophon` (section.colophon) carries epub:type `colophon` and role `doc-colophon`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |
| `vocab.colophon.parents` | failure | `colophon` (section.colophon) sits directly inside `copyright`. | Book Production Schema base profile (structure) |
| `vocab.colophon.labelled` | failure | `colophon` (section.colophon) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
