<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# review

A chapter review.

| | |
|---|---|
| Selector | `section.chapter section.review` |
| Kind | section |
| Within | [`chapter`](chapter.md) |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Review`: the first part of the style names of everything within it |
| Code | `<review>` |
| In a manuscript | `Review Title`, or the code `<review>` |

## Structure

- opens with a heading, one of [`review-title`](review-title.md)
- within it: [`review-title`](review-title.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.review.labelled` | failure | `review` (section.chapter section.review) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.review.heading` | failure | `review` (section.chapter section.review) opens with its heading, one of `review-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
