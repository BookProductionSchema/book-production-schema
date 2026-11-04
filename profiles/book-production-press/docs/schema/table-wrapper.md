<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# table-wrapper

The scrollable wrapper around a data table, focusable so it scrolls from the keyboard.

| | |
|---|---|
| Element and class | `div.table` |
| Kind | object |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `table.wrapper` | warning | The table wrapper is focusable (tabindex 0) and holds the table. | DAISY Knowledge Base html/tables; WCAG 2.2 2.1.1 |

## CSS

```css
div.table {
  overflow-x: auto;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
division =
  element div { division.attrs, attribute class { bps.class.div }?, division.content }
```
