<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# cip

The cataloguing-in-publication data, within the copyright page.

| | |
|---|---|
| Selector | `section.copyright section.cip` |
| Kind | section |
| Within | [`copyright`](copyright.md) |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Code | `<cip>` |
| In a manuscript | the code `<cip>`, or a break |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.cip.labelled` | failure | `cip` (section.copyright section.cip) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.cip.heading` | failure | `cip` (section.copyright section.cip) has no heading. | Book Production Schema vocabulary (structure.heading) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
