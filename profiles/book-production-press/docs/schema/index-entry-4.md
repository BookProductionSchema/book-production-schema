<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# index-entry-4

A fourth-level entry.

| | |
|---|---|
| Element and class | `li.entry-4` |
| Kind | paragraph |
| `epub:type` | `index-entry` |
| Word and InDesign style | `Index Entry 4` |
| Feature | inside `.index` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.index-entry-4.meaning` | failure | `index-entry-4` (li.entry-4) carries epub:type `index-entry`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |

## CSS

```css
section.index li.entry-4 {
  margin-left: 4em;
  text-indent: -1em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
li = element li { attr.common, attr.semantic, attribute class { bps.class.li }?, li.content }
```
