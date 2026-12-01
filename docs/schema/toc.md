<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# toc

The contents.

| | |
|---|---|
| Selector | `nav.toc` |
| Kind | section |
| `epub:type` | `toc` |
| `role` | `doc-toc` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `TOC`: the first part of the style names of everything within it |
| Code | `<toc>` |
| In a manuscript | `TOC Title`, or the code `<toc>` |

## Structure

- opens with a heading, one of [`toc-title`](toc-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- contains [`toc-list`](toc-list.md)
- holds only [`toc-list`](toc-list.md) (its own content model in the grammar), and a page marker ([`pagebreak`](pagebreak.md)) wherever a page begins in it
- within it: [`toc-title`](toc-title.md) or [`toc-list`](toc-list.md) or [`toc-front`](toc-front.md) or [`toc-part`](toc-part.md) or [`toc-authors`](toc-authors.md) or [`toc-back`](toc-back.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.toc.attribute.epub-type` | failure | `toc` (nav.toc) carries epub:type `toc`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.toc.attribute.role` | failure | `toc` (nav.toc) carries role `doc-toc`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.toc.labelled` | failure | `toc` (nav.toc) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.toc.required` | failure | `toc` (nav.toc) holds `toc-list`. | Book Production Schema vocabulary (structure.required) |
| `vocab.toc.allowed` | failure | `toc` (nav.toc) holds only `toc-list`. | Book Production Schema vocabulary (structure.allowed); DAISY Knowledge Base navigation/pagebreaks (a page marker stands where its page begins, in any section) |
| `vocab.toc.heading` | failure | `toc` (nav.toc) opens with its heading, one of `toc-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
nav =
  element nav { nav.attrs, attribute class { bps.class.nav }?, nav.content }
```
