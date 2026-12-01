<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# back-matter

Any other back matter.

| | |
|---|---|
| Selector | `section.back-matter` |
| Kind | section |
| `epub:type` | `backmatter` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Back Matter`: the first part of the style names of everything within it |
| Code | `<back-matter>` |
| In a manuscript | `Back Matter Title`, or the code `<back-matter>` |

## Structure

- opens with a heading, one of [`back-matter-title`](back-matter-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`back-matter-title`](back-matter-title.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.back-matter.attribute.epub-type` | failure | `back-matter` (section.back-matter) carries epub:type `backmatter`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.back-matter.labelled` | failure | `back-matter` (section.back-matter) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.back-matter.heading` | failure | `back-matter` (section.back-matter) opens with its heading, one of `back-matter-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
