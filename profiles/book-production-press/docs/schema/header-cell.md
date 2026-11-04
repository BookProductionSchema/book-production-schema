<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# header-cell

A header cell, scoped by the algorithm: colgroup, rowgroup, row or col.

| | |
|---|---|
| Element and class | `th` |
| Kind | cell |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `table.th.scope` | failure | Every header cell is scoped. | WCAG 2.2 1.3.1 (H63); DAISY Knowledge Base html/tables |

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
