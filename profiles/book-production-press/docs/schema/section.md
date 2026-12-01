<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# section

An interior section below a chapter, at any depth; its heading is one of the heads, by the editor's choice.

| | |
|---|---|
| Selector | `section.section` |
| Kind | section |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Code | `<section>` |
| In a manuscript | `Head A` or `Head B`, or the code `<section>` |

## Structure

- opens with a heading, one of [`head-a`](head-a.md) or [`head-b`](head-b.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.section.labelled` | failure | `section` (section.section) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.section.heading` | failure | `section` (section.section) opens with its heading, one of `head-a` or `head-b`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
