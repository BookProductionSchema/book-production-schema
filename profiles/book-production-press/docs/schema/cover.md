<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# cover

The cover document, first in the spine and not linear; one image.

| | |
|---|---|
| Selector | `section.cover` |
| Kind | section |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Code | `<cover>` |
| In a manuscript | the code `<cover>`, or a break |

## Structure

- contains [`cover-image`](cover-image.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.cover.labelled` | failure | `cover` (section.cover) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.cover.required` | failure | `cover` (section.cover) holds `cover-image`. | Book Production Schema vocabulary (structure.required) |
| `vocab.cover.heading` | failure | `cover` (section.cover) has no heading. | Book Production Schema vocabulary (structure.heading) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
