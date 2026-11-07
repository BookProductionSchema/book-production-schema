<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# chronology

A chronology.

| | |
|---|---|
| Selector | `section.chronology` |
| Kind | section |
| `epub:type` | `frontmatter` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Chronology`: the first part of the style names of everything within it |
| Code | `<chronology>` |
| In a manuscript | `Chronology Title`, or the code `<chronology>` |

## Structure

- opens with a heading, one of [`chronology-title`](chronology-title.md)
- within it: [`chronology-title`](chronology-title.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.chronology.attribute.epub-type` | failure | `chronology` (section.chronology) carries epub:type `frontmatter`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.chronology.labelled` | failure | `chronology` (section.chronology) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.chronology.heading` | failure | `chronology` (section.chronology) opens with its heading, one of `chronology-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
