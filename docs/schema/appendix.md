<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# appendix

An appendix.

| | |
|---|---|
| Selector | `section.appendix` |
| Kind | section |
| `epub:type` | `appendix` |
| `role` | `doc-appendix` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Appendix`: the first part of the style names of everything within it |
| Code | `<appendix>` |
| In a manuscript | `Appendix Title`, or the code `<appendix>` |

## Structure

- opens with a heading, one of [`appendix-title`](appendix-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`appendix-title`](appendix-title.md) or [`appendix-number`](appendix-number.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.appendix.attribute.epub-type` | failure | `appendix` (section.appendix) carries epub:type `appendix`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.appendix.attribute.role` | failure | `appendix` (section.appendix) carries role `doc-appendix`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.appendix.labelled` | failure | `appendix` (section.appendix) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.appendix.heading` | failure | `appendix` (section.appendix) opens with its heading, one of `appendix-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
