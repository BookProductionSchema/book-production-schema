<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# dedication

The dedication; follows the title page.

| | |
|---|---|
| Selector | `section.dedication` |
| Kind | section |
| `epub:type` | `dedication` |
| `role` | `doc-dedication` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Dedication`: the first part of the style names of everything within it |
| Code | `<dedication>` |
| In a manuscript | the code `<dedication>`, or a break |

## Structure

- within it: [`dedication-text`](dedication-text.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.dedication.attribute.epub-type` | failure | `dedication` (section.dedication) carries epub:type `dedication`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.dedication.attribute.role` | failure | `dedication` (section.dedication) carries role `doc-dedication`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.dedication.labelled` | failure | `dedication` (section.dedication) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.dedication.heading` | failure | `dedication` (section.dedication) has no heading. | Book Production Schema vocabulary (structure.heading) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
