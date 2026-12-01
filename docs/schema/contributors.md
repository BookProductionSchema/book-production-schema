<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# contributors

Notes on the contributors.

| | |
|---|---|
| Selector | `section.contributors` |
| Kind | section |
| `epub:type` | `contributors` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Contributors`: the first part of the style names of everything within it |
| Code | `<contributors>` |
| In a manuscript | `Contributors Title`, or the code `<contributors>` |

## Structure

- opens with a heading, one of [`contributors-title`](contributors-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`contributors-title`](contributors-title.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.contributors.attribute.epub-type` | failure | `contributors` (section.contributors) carries epub:type `contributors`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.contributors.labelled` | failure | `contributors` (section.contributors) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.contributors.heading` | failure | `contributors` (section.contributors) opens with its heading, one of `contributors-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
