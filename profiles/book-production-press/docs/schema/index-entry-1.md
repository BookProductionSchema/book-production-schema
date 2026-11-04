<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# index-entry-1

A main index entry.

| | |
|---|---|
| Element and class | `li.entry-1` |
| Kind | paragraph |
| `epub:type` | `index-entry` |
| Word and InDesign style | `Index Entry 1` |
| Feature | inside `.index` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.index-entry-1.meaning` | failure | `index-entry-1` (li.entry-1) carries epub:type `index-entry`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |

## CSS

```css
section.index li.entry-1 {
  margin-left: 1em;
  text-indent: -1em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
li = element li { attr.common, attr.semantic, attribute class { bps.class.li }?, li.content }
```
