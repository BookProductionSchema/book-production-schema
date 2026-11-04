<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# columns

A multi-column block, such as addresses on a copyright page.

| | |
|---|---|
| Element and class | `div.columns` |
| Kind | section |
| Word and InDesign style | `Columns` (opens the section; its heading is `.columns`) |
| Section code | `<columns>` |
| Outline level in a manuscript | 1 |

## Structure

- holds only [`column`](column.md) (its own content model in the grammar)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.columns.allowed-children` | failure | `columns` (div.columns) holds only `column`. | Book Production Schema base profile (structure) |

## CSS

```css
div.columns {
  margin: 1.35em 0;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
division =
  element div { division.attrs, attribute class { bps.class.div }?, division.content }
```
