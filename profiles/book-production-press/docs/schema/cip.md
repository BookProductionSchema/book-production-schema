<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# cip

The cataloguing-in-publication data, within the copyright page.

| | |
|---|---|
| Element and class | `section.cip` |
| Kind | section |
| Word and InDesign style | `Copyright CIP` (opens the section; its heading is `.cip`) |
| Section code | `<cip>` |
| Outline level in a manuscript | 2 |

## Structure

- sits directly inside [`copyright`](copyright.md)
- carries `aria-label` or `aria-labelledby`

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.cip.parents` | failure | `cip` (section.cip) sits directly inside `copyright`. | Book Production Schema base profile (structure) |
| `vocab.cip.labelled` | failure | `cip` (section.cip) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
