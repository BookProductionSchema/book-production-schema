<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# columns

A multi-column block, such as addresses on a copyright page.

| | |
|---|---|
| Selector | `div.columns` |
| Kind | group |
| Feature | `Columns`: the first part of the style names of everything within it |
| Code | `<columns>` |
| In a manuscript | the code `<columns>` |

## Structure

- holds only [`column`](column.md) (its own content model in the grammar)
- within it: [`column`](column.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.columns.allowed` | failure | `columns` (div.columns) holds only `column`. | Book Production Schema vocabulary (structure.allowed) |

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
