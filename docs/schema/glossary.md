<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# glossary

The glossary.

| | |
|---|---|
| Selector | `section.glossary` |
| Kind | section |
| `epub:type` | `glossary` |
| `role` | `doc-glossary` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Glossary`: the first part of the style names of everything within it |
| Code | `<glossary>` |
| In a manuscript | `Glossary Title`, or the code `<glossary>` |

## Structure

- opens with a heading, one of [`glossary-title`](glossary-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`glossary-title`](glossary-title.md) or [`glossary-term`](glossary-term.md) or [`glossary-definition`](glossary-definition.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.glossary.attribute.epub-type` | failure | `glossary` (section.glossary) carries epub:type `glossary`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.glossary.attribute.role` | failure | `glossary` (section.glossary) carries role `doc-glossary`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.glossary.labelled` | failure | `glossary` (section.glossary) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.glossary.heading` | failure | `glossary` (section.glossary) opens with its heading, one of `glossary-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
