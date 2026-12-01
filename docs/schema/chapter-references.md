<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# chapter-references

A chapter's references.

| | |
|---|---|
| Selector | `section.chapter section.chapter-references` |
| Kind | section |
| Within | [`chapter`](chapter.md) |
| `epub:type` | `bibliography` |
| `role` | `doc-bibliography` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Chapter References`: the first part of the style names of everything within it |
| Code | `<chapter-references>` |
| In a manuscript | `Chapter References Title`, or the code `<chapter-references>` |

## Structure

- opens with a heading, one of [`chapter-references-title`](chapter-references-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`chapter-references-title`](chapter-references-title.md) or [`chapter-references-entry`](chapter-references-entry.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.chapter-references.attribute.epub-type` | failure | `chapter-references` (section.chapter section.chapter-references) carries epub:type `bibliography`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.chapter-references.attribute.role` | failure | `chapter-references` (section.chapter section.chapter-references) carries role `doc-bibliography`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.chapter-references.labelled` | failure | `chapter-references` (section.chapter section.chapter-references) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.chapter-references.heading` | failure | `chapter-references` (section.chapter section.chapter-references) opens with its heading, one of `chapter-references-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
