<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# preface

A preface.

| | |
|---|---|
| Selector | `section.preface` |
| Kind | section |
| `epub:type` | `preface` |
| `role` | `doc-preface` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Preface`: the first part of the style names of everything within it |
| Code | `<preface>` |
| In a manuscript | `Preface Title`, or the code `<preface>` |

## Structure

- opens with a heading, one of [`preface-title`](preface-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`preface-title`](preface-title.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.preface.attribute.epub-type` | failure | `preface` (section.preface) carries epub:type `preface`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.preface.attribute.role` | failure | `preface` (section.preface) carries role `doc-preface`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.preface.labelled` | failure | `preface` (section.preface) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.preface.heading` | failure | `preface` (section.preface) opens with its heading, one of `preface-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
