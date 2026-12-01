<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# series-page

The list of the series the book belongs to; precedes the title page.

| | |
|---|---|
| Selector | `section.series-page` |
| Kind | section |
| `epub:type` | `seriespage` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Series Page`: the first part of the style names of everything within it |
| Code | `<series-page>` |
| In a manuscript | `Series Page Title`, or the code `<series-page>` |

## Structure

- opens with a heading, one of [`series-page-title`](series-page-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`series-page-title`](series-page-title.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.series-page.attribute.epub-type` | failure | `series-page` (section.series-page) carries epub:type `seriespage`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.series-page.labelled` | failure | `series-page` (section.series-page) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.series-page.heading` | failure | `series-page` (section.series-page) opens with its heading, one of `series-page-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
