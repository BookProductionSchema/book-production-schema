<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# answers

Answers to the questions, linked to them both ways.

| | |
|---|---|
| Selector | `section.answers` |
| Kind | section |
| `epub:type` | `answers` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Answers`: the first part of the style names of everything within it |
| Code | `<answers>` |
| In a manuscript | `Answers Title`, or the code `<answers>` |

## Structure

- opens with a heading, one of [`answers-title`](answers-title.md)
- within it: [`answers-title`](answers-title.md) or [`answer-text`](answer-text.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.answers.attribute.epub-type` | failure | `answers` (section.answers) carries epub:type `answers`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.answers.labelled` | failure | `answers` (section.answers) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.answers.heading` | failure | `answers` (section.answers) opens with its heading, one of `answers-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
