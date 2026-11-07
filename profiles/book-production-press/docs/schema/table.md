<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# table

A data table, in its wrapper; thead and tbody as row groups; header cells scoped.

| | |
|---|---|
| Selector | `table` |
| Kind | table |
| `role` | `table` |
| Word and InDesign style | `Table` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.table.attribute.role` | failure | `table` (table) carries role `table`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `table.data-vs-layout` | failure | A table outside the profile's table figures has header cells, or is marked role presentation and has none. | WCAG 2.2 1.3.1; DAISY Knowledge Base html/tables |
| `table.rowgroups` | warning | A data table's header row is in thead, its data rows in tbody. | DAISY Knowledge Base html/tables; WAI-ARIA 1.2 rowgroup |
| `table.skip-link` | warning | A skip link with the profile's text comes just before a data table and targets the element just after it. | DAISY Knowledge Base html/tables (skip links); WCAG 2.2 2.4.1 (bypass blocks) |
| `table.summary` | warning | A complex table (a spanned cell, or more header rows than the profile allows) carries a caption, or its figure a long description. | DAISY Knowledge Base html/tables (summaries); WCAG 2.2 1.3.1 |

## CSS

```css
table {
  border-collapse: collapse;
  margin: 0;
  font-size: 0.833em;
  line-height: 1.3;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
table = element table { table.attrs, attribute class { bps.class.table }?, table.content }
```
