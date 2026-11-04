<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# column

One column of a multi-column block.

| | |
|---|---|
| Element and class | `div.column` |
| Kind | section |
| Word and InDesign style | `Column` (opens the section; its heading is `.column`) |
| Section code | `<column>` |
| Outline level in a manuscript | 2 |

## Structure

- sits directly inside [`columns`](columns.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.column.parents` | failure | `column` (div.column) sits directly inside `columns`. | Book Production Schema base profile (structure) |

## CSS

```css
div.column {
  margin-bottom: 0.7em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
division =
  element div { division.attrs, attribute class { bps.class.div }?, division.content }
```
