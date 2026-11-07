<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# colophon

The colophon, within the copyright page.

| | |
|---|---|
| Selector | `section.copyright section.colophon` |
| Kind | section |
| Within | [`copyright`](copyright.md) |
| `epub:type` | `colophon` |
| `role` | `doc-colophon` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Code | `<colophon>` |
| In a manuscript | the code `<colophon>`, or a break |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.colophon.attribute.epub-type` | failure | `colophon` (section.copyright section.colophon) carries epub:type `colophon`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.colophon.attribute.role` | failure | `colophon` (section.copyright section.colophon) carries role `doc-colophon`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.colophon.labelled` | failure | `colophon` (section.copyright section.colophon) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.colophon.heading` | failure | `colophon` (section.copyright section.colophon) has no heading. | Book Production Schema vocabulary (structure.heading) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
