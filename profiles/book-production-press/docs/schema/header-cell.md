<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# header-cell

A header cell, scoped by the algorithm: colgroup, rowgroup, row or col.

| | |
|---|---|
| Selector | `th` |
| Kind | cell |
| `scope` | one of `col`, `row`, `colgroup`, `rowgroup` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.header-cell.attribute.scope` | failure | `header-cell` (th) carries scope with one of col, row, colgroup, rowgroup. | WCAG 2.2 1.3.1; DAISY Knowledge Base html/tables |
| `table.th.scope` | failure | Every header cell is scoped. | WCAG 2.2 1.3.1 (H63); DAISY Knowledge Base html/tables |

## CSS

```css
th,
td {
  border-top: 1px solid currentColor;
  border-bottom: 1px solid currentColor;
  padding: 0.3em 0.5em;
  text-align: left;
  vertical-align: top;
}

th {
  font-family: "Source Sans 3", "Helvetica Neue", Arial, sans-serif;
  font-weight: bold;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
th =
  element th {
    attr.common,
    attribute class { bps.class.th }?,
    attribute scope { "col" | "row" | "colgroup" | "rowgroup" }?,
    cell.attributes,
    li.content
  }
```
