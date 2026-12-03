<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# lot

The list of tables, required when numbered tables exist. It lists each table by its label, its number and its caption's title, and a caption with no title marked by its first paragraph.

| | |
|---|---|
| Selector | `nav.lot` |
| Kind | section |
| `epub:type` | `lot` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `LOT`: the first part of the style names of everything within it |
| Code | `<lot>` |
| In a manuscript | `LOT Title`, or the code `<lot>` |

## Structure

- opens with a heading, one of [`lot-title`](lot-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`lot-title`](lot-title.md) or [`lot-list`](lot-list.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.lot.attribute.epub-type` | failure | `lot` (nav.lot) carries epub:type `lot`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.lot.labelled` | failure | `lot` (nav.lot) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.lot.heading` | failure | `lot` (nav.lot) opens with its heading, one of `lot-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
nav =
  element nav { nav.attrs, attribute class { bps.class.nav }?, nav.content }
```
