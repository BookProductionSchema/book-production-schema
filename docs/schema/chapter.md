<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# chapter

A chapter; a numbered chapter's title carries the number group.

| | |
|---|---|
| Selector | `section.chapter` |
| Kind | section |
| `epub:type` | `chapter` |
| `role` | `doc-chapter` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Chapter`: the first part of the style names of everything within it |
| Code | `<chapter>` |
| In a manuscript | `Chapter Title`, or the code `<chapter>` |
| Severity | failure |

## Structure

- opens with a heading, one of [`chapter-title`](chapter-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`chapter-title`](chapter-title.md) or [`chapter-number`](chapter-number.md) or [`epigraph`](epigraph.md) or [`chapter-endnotes`](chapter-endnotes.md) or [`chapter-references`](chapter-references.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.chapter.attribute.epub-type` | failure | `chapter` (section.chapter) carries epub:type `chapter`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.chapter.attribute.role` | failure | `chapter` (section.chapter) carries role `doc-chapter`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.chapter.labelled` | failure | `chapter` (section.chapter) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.chapter.heading` | failure | `chapter` (section.chapter) opens with its heading, one of `chapter-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
