<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# epigraph

A book epigraph.

| | |
|---|---|
| Selector | `section.epigraph` |
| Kind | section |
| `epub:type` | `epigraph` |
| `role` | `doc-epigraph` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Epigraph`: the first part of the style names of everything within it |
| Code | `<epigraph>` |
| In a manuscript | the code `<epigraph>`, or a break |

## Structure

- within it: [`epigraph-text`](epigraph-text.md) or [`epigraph-credits`](epigraph-credits.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.epigraph.attribute.epub-type` | failure | `epigraph` (section.epigraph) carries epub:type `epigraph`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.epigraph.attribute.role` | failure | `epigraph` (section.epigraph) carries role `doc-epigraph`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.epigraph.labelled` | failure | `epigraph` (section.epigraph) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.epigraph.heading` | failure | `epigraph` (section.epigraph) has no heading. | Book Production Schema vocabulary (structure.heading) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
