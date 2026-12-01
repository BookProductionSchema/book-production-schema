<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# part

A part. In the base, parts and chapters stand side by side at the top level and the nav nests chapters under parts (flat hierarchy).

| | |
|---|---|
| Selector | `section.part` |
| Kind | section |
| `epub:type` | `part` |
| `role` | `doc-part` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Part`: the first part of the style names of everything within it |
| Code | `<part>` |
| In a manuscript | `Part Title`, or the code `<part>` |
| Severity | failure |

## Structure

- opens with a heading, one of [`part-title`](part-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`part-title`](part-title.md) or [`part-number`](part-number.md) or [`part-toc`](part-toc.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.part.attribute.epub-type` | failure | `part` (section.part) carries epub:type `part`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.part.attribute.role` | failure | `part` (section.part) carries role `doc-part`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.part.labelled` | failure | `part` (section.part) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.part.heading` | failure | `part` (section.part) opens with its heading, one of `part-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## CSS

```css
section.part {
  text-align: center;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
