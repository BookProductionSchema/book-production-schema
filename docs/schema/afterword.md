<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# afterword

An afterword.

| | |
|---|---|
| Selector | `section.afterword` |
| Kind | section |
| `epub:type` | `afterword` |
| `role` | `doc-afterword` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Afterword`: the first part of the style names of everything within it |
| Code | `<afterword>` |
| In a manuscript | `Afterword Title`, or the code `<afterword>` |

## Structure

- opens with a heading, one of [`afterword-title`](afterword-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`afterword-title`](afterword-title.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.afterword.attribute.epub-type` | failure | `afterword` (section.afterword) carries epub:type `afterword`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.afterword.attribute.role` | failure | `afterword` (section.afterword) carries role `doc-afterword`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.afterword.labelled` | failure | `afterword` (section.afterword) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.afterword.heading` | failure | `afterword` (section.afterword) opens with its heading, one of `afterword-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
