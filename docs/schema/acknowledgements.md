<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# acknowledgements

The acknowledgements.

| | |
|---|---|
| Selector | `section.acknowledgements` |
| Kind | section |
| `epub:type` | `acknowledgments` |
| `role` | `doc-acknowledgments` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Acknowledgements`: the first part of the style names of everything within it |
| Code | `<acknowledgements>` |
| In a manuscript | `Acknowledgements Title`, or the code `<acknowledgements>` |

## Structure

- opens with a heading, one of [`acknowledgements-title`](acknowledgements-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`acknowledgements-title`](acknowledgements-title.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.acknowledgements.attribute.epub-type` | failure | `acknowledgements` (section.acknowledgements) carries epub:type `acknowledgments`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.acknowledgements.attribute.role` | failure | `acknowledgements` (section.acknowledgements) carries role `doc-acknowledgments`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.acknowledgements.labelled` | failure | `acknowledgements` (section.acknowledgements) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.acknowledgements.heading` | failure | `acknowledgements` (section.acknowledgements) opens with its heading, one of `acknowledgements-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
