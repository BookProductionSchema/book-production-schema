<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# prologue

A prologue.

| | |
|---|---|
| Selector | `section.prologue` |
| Kind | section |
| `epub:type` | `prologue` |
| `role` | `doc-prologue` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Prologue`: the first part of the style names of everything within it |
| Code | `<prologue>` |
| In a manuscript | `Prologue Title`, or the code `<prologue>` |

## Structure

- opens with a heading, one of [`prologue-title`](prologue-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`prologue-title`](prologue-title.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.prologue.attribute.epub-type` | failure | `prologue` (section.prologue) carries epub:type `prologue`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.prologue.attribute.role` | failure | `prologue` (section.prologue) carries role `doc-prologue`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.prologue.labelled` | failure | `prologue` (section.prologue) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.prologue.heading` | failure | `prologue` (section.prologue) opens with its heading, one of `prologue-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
