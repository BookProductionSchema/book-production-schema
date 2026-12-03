<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# index-group

One letter of the index, labelled.

| | |
|---|---|
| Selector | `section.index section.index-group` |
| Kind | section |
| Within | [`index`](index.md) |
| `epub:type` | `index-group` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Code | `<index-group>` |
| In a manuscript | `Index Heading`, or the code `<index-group>` |

## Structure

- opens with a heading, one of [`index-letter`](index-letter.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.index-group.attribute.epub-type` | failure | `index-group` (section.index section.index-group) carries epub:type `index-group`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.index-group.labelled` | failure | `index-group` (section.index section.index-group) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.index-group.heading` | failure | `index-group` (section.index section.index-group) opens with its heading, one of `index-letter`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## CSS

```css
section.index-group {
  margin-top: 1.4em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
