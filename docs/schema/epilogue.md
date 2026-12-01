<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# epilogue

An epilogue.

| | |
|---|---|
| Selector | `section.epilogue` |
| Kind | section |
| `epub:type` | `epilogue` |
| `role` | `doc-epilogue` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Epilogue`: the first part of the style names of everything within it |
| Code | `<epilogue>` |
| In a manuscript | `Epilogue Title`, or the code `<epilogue>` |

## Structure

- opens with a heading, one of [`epilogue-title`](epilogue-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`epilogue-title`](epilogue-title.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.epilogue.attribute.epub-type` | failure | `epilogue` (section.epilogue) carries epub:type `epilogue`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.epilogue.attribute.role` | failure | `epilogue` (section.epilogue) carries role `doc-epilogue`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.epilogue.labelled` | failure | `epilogue` (section.epilogue) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.epilogue.heading` | failure | `epilogue` (section.epilogue) opens with its heading, one of `epilogue-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
