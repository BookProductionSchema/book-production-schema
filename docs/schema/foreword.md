<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# foreword

A foreword.

| | |
|---|---|
| Selector | `section.foreword` |
| Kind | section |
| `epub:type` | `foreword` |
| `role` | `doc-foreword` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Foreword`: the first part of the style names of everything within it |
| Code | `<foreword>` |
| In a manuscript | `Foreword Title`, or the code `<foreword>` |

## Structure

- opens with a heading, one of [`foreword-title`](foreword-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`foreword-title`](foreword-title.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.foreword.attribute.epub-type` | failure | `foreword` (section.foreword) carries epub:type `foreword`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.foreword.attribute.role` | failure | `foreword` (section.foreword) carries role `doc-foreword`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.foreword.labelled` | failure | `foreword` (section.foreword) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.foreword.heading` | failure | `foreword` (section.foreword) opens with its heading, one of `foreword-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
