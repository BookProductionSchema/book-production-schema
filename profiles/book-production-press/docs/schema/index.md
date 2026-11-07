<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# index

The index.

| | |
|---|---|
| Selector | `section.index` |
| Kind | section |
| `epub:type` | `index` |
| `role` | `doc-index` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Index`: the first part of the style names of everything within it |
| Code | `<index>` |
| In a manuscript | `Index Title`, or the code `<index>` |

## Structure

- opens with a heading, one of [`index-title`](index-title.md)
- holds only [`index-group`](index-group.md) or [`index-list`](index-list.md) or [`pagebreak`](pagebreak.md) (its own content model in the grammar)
- within it: [`index-title`](index-title.md) or [`index-group`](index-group.md) or [`index-letter`](index-letter.md) or [`index-list`](index-list.md) or [`index-entry`](index-entry.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.index.attribute.epub-type` | failure | `index` (section.index) carries epub:type `index`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.index.attribute.role` | failure | `index` (section.index) carries role `doc-index`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.index.labelled` | failure | `index` (section.index) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.index.allowed` | failure | `index` (section.index) holds only `index-group` or `index-list` or `pagebreak`. | Book Production Schema vocabulary (structure.allowed) |
| `vocab.index.heading` | failure | `index` (section.index) opens with its heading, one of `index-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings |

## CSS

```css
section.index {
  font-size: 0.833em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
