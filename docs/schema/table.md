<!-- Generated from bps-base 0.4.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# table

A data table, in its wrapper; thead and tbody as row groups; header cells scoped.

| | |
|---|---|
| Element and class | `table` |
| Kind | table |
| `role` | `table` |
| Word and InDesign style | `Table` |

## Structure

- sits directly inside [`table-wrapper`](table-wrapper.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.table.meaning` | failure | `table` (table) carries role `table`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |
| `vocab.table.parents` | failure | `table` (table) sits directly inside `table-wrapper`. | Book Production Schema base profile (structure) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
table = element table { table.attrs, attribute class { bps.class.table }?, table.content }
```
