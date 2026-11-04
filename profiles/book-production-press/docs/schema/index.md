<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# index

The index.

| | |
|---|---|
| Element and class | `section.index` |
| Kind | section |
| `epub:type` | `index` |
| `role` | `doc-index` |
| Word and InDesign style | `Index Title` (opens the section; its heading is `.title`) |
| Section code | `<index>` |
| Outline level in a manuscript | 1 |

## Structure

- holds only [`index-group`](index-group.md) or [`index-list`](index-list.md) or [`pagebreak`](pagebreak.md) (its own content model in the grammar)
- carries `aria-label` or `aria-labelledby`

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.index.meaning` | failure | `index` (section.index) carries epub:type `index` and role `doc-index`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |
| `vocab.index.allowed-children` | failure | `index` (section.index) holds only `index-group` or `index-list` or `pagebreak`. | Book Production Schema base profile (structure) |
| `vocab.index.labelled` | failure | `index` (section.index) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |

## CSS

```css
.title {
  font-family: "Source Sans 3", "Helvetica Neue", Arial, sans-serif;
  font-weight: bold;
  font-size: 1.44em;
  line-height: 1.2;
  text-align: left;
  text-indent: 0;
  margin: 1.5em 0 0.5em 0;
  page-break-after: avoid;
  break-after: avoid;
  -webkit-hyphens: manual;
  hyphens: manual;
}

section.index {
  font-size: 0.833em;
}

section.index-group > h1.title,
section.index-group > h2.title,
section.index-group > h3.title {
  font-family: "Source Sans 3", "Helvetica Neue", Arial, sans-serif;
  font-weight: bold;
  font-size: 1em;
  line-height: 1.2;
  text-align: left;
  text-indent: 0;
  margin: 1.5em 0 0.5em 0;
  page-break-after: avoid;
  break-after: avoid;
  -webkit-hyphens: manual;
  hyphens: manual;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
