<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# cover

The cover document, first in the spine and not linear; one image.

| | |
|---|---|
| Element and class | `section.cover` |
| Kind | section |
| Section code | `<cover>` |

## Structure

- contains [`cover-image`](cover-image.md)
- carries `aria-label` or `aria-labelledby`

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.cover.required-children` | failure | `cover` (section.cover) contains `cover-image`. | Book Production Schema base profile (structure) |
| `vocab.cover.labelled` | failure | `cover` (section.cover) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
