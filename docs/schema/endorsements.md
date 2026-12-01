<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# endorsements

The praise page.

| | |
|---|---|
| Selector | `section.endorsements` |
| Kind | section |
| `epub:type` | `frontmatter` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Endorsements`: the first part of the style names of everything within it |
| Code | `<endorsements>` |
| In a manuscript | `Endorsements Title`, or the code `<endorsements>` |

## Structure

- opens with a heading, one of [`endorsements-title`](endorsements-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`endorsements-title`](endorsements-title.md) or [`endorsement-text`](endorsement-text.md) or [`endorsement-credits`](endorsement-credits.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.endorsements.attribute.epub-type` | failure | `endorsements` (section.endorsements) carries epub:type `frontmatter`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.endorsements.labelled` | failure | `endorsements` (section.endorsements) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.endorsements.heading` | failure | `endorsements` (section.endorsements) opens with its heading, one of `endorsements-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
