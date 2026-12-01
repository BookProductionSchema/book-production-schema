<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# endnotes

The collected notes.

| | |
|---|---|
| Selector | `section.endnotes` |
| Kind | section |
| `epub:type` | `endnotes` |
| `role` | `doc-endnotes` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Endnotes`: the first part of the style names of everything within it |
| Code | `<endnotes>` |
| In a manuscript | `Endnotes Title`, or the code `<endnotes>` |

## Structure

- opens with a heading, one of [`endnotes-title`](endnotes-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- contains [`endnote-list`](endnote-list.md)
- within it: [`endnotes-title`](endnotes-title.md) or [`endnote-list`](endnote-list.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.endnotes.attribute.epub-type` | failure | `endnotes` (section.endnotes) carries epub:type `endnotes`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.endnotes.attribute.role` | failure | `endnotes` (section.endnotes) carries role `doc-endnotes`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.endnotes.labelled` | failure | `endnotes` (section.endnotes) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.endnotes.required` | failure | `endnotes` (section.endnotes) holds `endnote-list`. | Book Production Schema vocabulary (structure.required) |
| `vocab.endnotes.heading` | failure | `endnotes` (section.endnotes) opens with its heading, one of `endnotes-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
