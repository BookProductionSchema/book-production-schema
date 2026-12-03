<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# loi

The list of illustrations, required when numbered figures exist. It lists each figure by its label, its number and its caption's title, and a caption with no title marked by its first paragraph.

| | |
|---|---|
| Selector | `nav.loi` |
| Kind | section |
| `epub:type` | `loi` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `LOI`: the first part of the style names of everything within it |
| Code | `<loi>` |
| In a manuscript | `LOI Title`, or the code `<loi>` |

## Structure

- opens with a heading, one of [`loi-title`](loi-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`loi-title`](loi-title.md) or [`loi-list`](loi-list.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.loi.attribute.epub-type` | failure | `loi` (nav.loi) carries epub:type `loi`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.loi.labelled` | failure | `loi` (nav.loi) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.loi.heading` | failure | `loi` (nav.loi) opens with its heading, one of `loi-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
nav =
  element nav { nav.attrs, attribute class { bps.class.nav }?, nav.content }
```
