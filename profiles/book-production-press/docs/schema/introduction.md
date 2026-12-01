<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# introduction

An introduction.

| | |
|---|---|
| Selector | `section.introduction` |
| Kind | section |
| `epub:type` | `introduction` |
| `role` | `doc-introduction` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Introduction`: the first part of the style names of everything within it |
| Code | `<introduction>` |
| In a manuscript | `Introduction Title`, or the code `<introduction>` |

## Structure

- opens with a heading, one of [`introduction-title`](introduction-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`introduction-title`](introduction-title.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.introduction.attribute.epub-type` | failure | `introduction` (section.introduction) carries epub:type `introduction`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.introduction.attribute.role` | failure | `introduction` (section.introduction) carries role `doc-introduction`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.introduction.labelled` | failure | `introduction` (section.introduction) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.introduction.heading` | failure | `introduction` (section.introduction) opens with its heading, one of `introduction-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
