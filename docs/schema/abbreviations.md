<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# abbreviations

A list of abbreviations as a term list.

| | |
|---|---|
| Selector | `section.abbreviations` |
| Kind | section |
| `epub:type` | `glossary` |
| `role` | `doc-glossary` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Abbreviations`: the first part of the style names of everything within it |
| Code | `<abbreviations>` |
| In a manuscript | `Abbreviations Title`, or the code `<abbreviations>` |

## Structure

- opens with a heading, one of [`abbreviations-title`](abbreviations-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`abbreviations-title`](abbreviations-title.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.abbreviations.attribute.epub-type` | failure | `abbreviations` (section.abbreviations) carries epub:type `glossary`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.abbreviations.attribute.role` | failure | `abbreviations` (section.abbreviations) carries role `doc-glossary`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.abbreviations.labelled` | failure | `abbreviations` (section.abbreviations) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.abbreviations.heading` | failure | `abbreviations` (section.abbreviations) opens with its heading, one of `abbreviations-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
