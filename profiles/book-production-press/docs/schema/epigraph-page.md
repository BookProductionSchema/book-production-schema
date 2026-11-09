<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# epigraph-page

The book's epigraph, on a page of its own in the front matter.

| | |
|---|---|
| Selector | `section.epigraph-page` |
| Kind | section |
| `epub:type` | `epigraph` |
| `role` | `doc-epigraph` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Epigraph Page`: the first part of the style names of everything within it |
| Code | `<epigraph-page>` |
| In a manuscript | the code `<epigraph-page>`, or a break |

## Structure

- within it: [`epigraph-page-text`](epigraph-page-text.md) or [`epigraph-page-credits`](epigraph-page-credits.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.epigraph-page.attribute.epub-type` | failure | `epigraph-page` (section.epigraph-page) carries epub:type `epigraph`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.epigraph-page.attribute.role` | failure | `epigraph-page` (section.epigraph-page) carries role `doc-epigraph`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.epigraph-page.labelled` | failure | `epigraph-page` (section.epigraph-page) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.epigraph-page.heading` | failure | `epigraph-page` (section.epigraph-page) has no heading. | Book Production Schema vocabulary (structure.heading) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
