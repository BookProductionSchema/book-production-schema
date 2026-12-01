<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# chapter-endnotes

A chapter's own notes, at its end.

| | |
|---|---|
| Selector | `section.chapter section.chapter-endnotes` |
| Kind | section |
| Within | [`chapter`](chapter.md) |
| `epub:type` | `endnotes` |
| `role` | `doc-endnotes` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Chapter Endnotes`: the first part of the style names of everything within it |
| Code | `<chapter-endnotes>` |
| In a manuscript | `Chapter Endnotes Title`, or the code `<chapter-endnotes>` |

## Structure

- opens with a heading, one of [`chapter-endnotes-title`](chapter-endnotes-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- contains [`chapter-endnotes-list`](chapter-endnotes-list.md)
- within it: [`chapter-endnotes-title`](chapter-endnotes-title.md) or [`chapter-endnotes-list`](chapter-endnotes-list.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.chapter-endnotes.attribute.epub-type` | failure | `chapter-endnotes` (section.chapter section.chapter-endnotes) carries epub:type `endnotes`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.chapter-endnotes.attribute.role` | failure | `chapter-endnotes` (section.chapter section.chapter-endnotes) carries role `doc-endnotes`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.chapter-endnotes.labelled` | failure | `chapter-endnotes` (section.chapter section.chapter-endnotes) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.chapter-endnotes.required` | failure | `chapter-endnotes` (section.chapter section.chapter-endnotes) holds `chapter-endnotes-list`. | Book Production Schema vocabulary (structure.required) |
| `vocab.chapter-endnotes.heading` | failure | `chapter-endnotes` (section.chapter section.chapter-endnotes) opens with its heading, one of `chapter-endnotes-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
