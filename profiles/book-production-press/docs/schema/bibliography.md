<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# bibliography

Works cited.

| | |
|---|---|
| Selector | `section.bibliography` |
| Kind | section |
| `epub:type` | `bibliography` |
| `role` | `doc-bibliography` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Bibliography`: the first part of the style names of everything within it |
| Code | `<bibliography>` |
| In a manuscript | `Bibliography Title`, or the code `<bibliography>` |

## Structure

- opens with a heading, one of [`bibliography-title`](bibliography-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`bibliography-title`](bibliography-title.md) or [`bibliography-entry`](bibliography-entry.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.bibliography.attribute.epub-type` | failure | `bibliography` (section.bibliography) carries epub:type `bibliography`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.bibliography.attribute.role` | failure | `bibliography` (section.bibliography) carries role `doc-bibliography`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.bibliography.labelled` | failure | `bibliography` (section.bibliography) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.bibliography.heading` | failure | `bibliography` (section.bibliography) opens with its heading, one of `bibliography-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
