<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# questions

Questions for review at the end of a chapter.

| | |
|---|---|
| Selector | `section.chapter section.questions` |
| Kind | section |
| Within | [`chapter`](chapter.md) |
| `epub:type` | `assessments` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Questions`: the first part of the style names of everything within it |
| Code | `<questions>` |
| In a manuscript | `Questions Title`, or the code `<questions>` |

## Structure

- opens with a heading, one of [`questions-title`](questions-title.md)
- within it: [`questions-title`](questions-title.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.questions.attribute.epub-type` | failure | `questions` (section.chapter section.questions) carries epub:type `assessments`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.questions.labelled` | failure | `questions` (section.chapter section.questions) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.questions.heading` | failure | `questions` (section.chapter section.questions) opens with its heading, one of `questions-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
