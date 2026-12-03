<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# loa

The list of audio.

| | |
|---|---|
| Selector | `nav.loa` |
| Kind | section |
| `epub:type` | `loa` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `LOA`: the first part of the style names of everything within it |
| Code | `<loa>` |
| In a manuscript | `LOA Title`, or the code `<loa>` |

## Structure

- opens with a heading, one of [`loa-title`](loa-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`loa-title`](loa-title.md) or [`loa-list`](loa-list.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.loa.attribute.epub-type` | failure | `loa` (nav.loa) carries epub:type `loa`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.loa.labelled` | failure | `loa` (nav.loa) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.loa.heading` | failure | `loa` (nav.loa) opens with its heading, one of `loa-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
nav =
  element nav { nav.attrs, attribute class { bps.class.nav }?, nav.content }
```
