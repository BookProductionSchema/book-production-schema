<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# lov

The list of video.

| | |
|---|---|
| Selector | `nav.lov` |
| Kind | section |
| `epub:type` | `lov` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `LOV`: the first part of the style names of everything within it |
| Code | `<lov>` |
| In a manuscript | `LOV Title`, or the code `<lov>` |

## Structure

- opens with a heading, one of [`lov-title`](lov-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`lov-title`](lov-title.md) or [`lov-list`](lov-list.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.lov.attribute.epub-type` | failure | `lov` (nav.lov) carries epub:type `lov`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.lov.labelled` | failure | `lov` (nav.lov) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.lov.heading` | failure | `lov` (nav.lov) opens with its heading, one of `lov-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
nav =
  element nav { nav.attrs, attribute class { bps.class.nav }?, nav.content }
```
