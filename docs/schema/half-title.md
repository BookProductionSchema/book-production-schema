<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# half-title

The half-title page.

| | |
|---|---|
| Selector | `section.half-title` |
| Kind | section |
| `epub:type` | `halftitlepage` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Half Title`: the first part of the style names of everything within it |
| Code | `<half-title>` |
| In a manuscript | `Half Title`, or the code `<half-title>` |

## Structure

- opens with a heading, one of [`half-title-title`](half-title-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`half-title-title`](half-title-title.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.half-title.attribute.epub-type` | failure | `half-title` (section.half-title) carries epub:type `halftitlepage`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.half-title.labelled` | failure | `half-title` (section.half-title) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.half-title.heading` | failure | `half-title` (section.half-title) opens with its heading, one of `half-title-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
