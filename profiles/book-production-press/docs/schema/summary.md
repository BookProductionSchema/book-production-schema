<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# summary

A chapter summary.

| | |
|---|---|
| Selector | `section.chapter section.summary` |
| Kind | section |
| Within | [`chapter`](chapter.md) |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Summary`: the first part of the style names of everything within it |
| Code | `<summary>` |
| In a manuscript | `Summary Title`, or the code `<summary>` |

## Structure

- opens with a heading, one of [`summary-title`](summary-title.md)
- within it: [`summary-title`](summary-title.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.summary.labelled` | failure | `summary` (section.chapter section.summary) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.summary.heading` | failure | `summary` (section.chapter section.summary) opens with its heading, one of `summary-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
