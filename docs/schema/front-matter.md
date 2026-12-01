<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# front-matter

Any other front matter.

| | |
|---|---|
| Selector | `section.front-matter` |
| Kind | section |
| `epub:type` | `frontmatter` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Front Matter`: the first part of the style names of everything within it |
| Code | `<front-matter>` |
| In a manuscript | `Front Matter Title`, or the code `<front-matter>` |

## Structure

- opens with a heading, one of [`front-matter-title`](front-matter-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`front-matter-title`](front-matter-title.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.front-matter.attribute.epub-type` | failure | `front-matter` (section.front-matter) carries epub:type `frontmatter`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.front-matter.labelled` | failure | `front-matter` (section.front-matter) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.front-matter.heading` | failure | `front-matter` (section.front-matter) opens with its heading, one of `front-matter-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
