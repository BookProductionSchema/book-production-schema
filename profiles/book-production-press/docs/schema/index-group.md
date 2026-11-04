<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# index-group

One letter of the index, labelled.

| | |
|---|---|
| Element and class | `section.index-group` |
| Kind | section |
| `epub:type` | `index-group` |
| Word and InDesign style | `Index Letter` (opens the section; its heading is `.letter`) |
| Section code | `<index-group>` |
| Outline level in a manuscript | 2 |

## Structure

- sits directly inside [`index`](index.md)
- carries `aria-label` or `aria-labelledby`

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.index-group.meaning` | failure | `index-group` (section.index-group) carries epub:type `index-group`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |
| `vocab.index-group.parents` | failure | `index-group` (section.index-group) sits directly inside `index`. | Book Production Schema base profile (structure) |
| `vocab.index-group.labelled` | failure | `index-group` (section.index-group) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |

## CSS

```css
section.index-group {
  margin-top: 1.35em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
