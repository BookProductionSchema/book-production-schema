<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# conclusion

A conclusion.

| | |
|---|---|
| Selector | `section.conclusion` |
| Kind | section |
| `epub:type` | `conclusion` |
| `role` | `doc-conclusion` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Conclusion`: the first part of the style names of everything within it |
| Code | `<conclusion>` |
| In a manuscript | `Conclusion Title`, or the code `<conclusion>` |

## Structure

- opens with a heading, one of [`conclusion-title`](conclusion-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`conclusion-title`](conclusion-title.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.conclusion.attribute.epub-type` | failure | `conclusion` (section.conclusion) carries epub:type `conclusion`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.conclusion.attribute.role` | failure | `conclusion` (section.conclusion) carries role `doc-conclusion`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.conclusion.labelled` | failure | `conclusion` (section.conclusion) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.conclusion.heading` | failure | `conclusion` (section.conclusion) opens with its heading, one of `conclusion-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
