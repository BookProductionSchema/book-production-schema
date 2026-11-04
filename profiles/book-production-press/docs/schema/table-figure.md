<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# table-figure

A table with its caption.

| | |
|---|---|
| Element and class | `figure.table` |
| Kind | object |
| Word and InDesign style | `Table Caption` (the caption, `p.caption`) |
| Severity | failure |

## Structure

- a member of the generated list: tables
- table kind: Data

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.table-figure.list-membership` | failure | `table-figure` (figure.table) carries an id, for the list of tables to point at. | EPUB 3 Structural Semantics Vocabulary loi, lot; DAISY Knowledge Base navigation/toc |
| `vocab.table-figure.table-kind` | failure | `table-figure` (figure.table) is a data table, with header cells. | WCAG 2.2 1.3.1; DAISY Knowledge Base html/tables |
| `table.caption` | warning | A table figure carries a caption. | EPUB Structural Semantics Vocabulary lot; DAISY Knowledge Base navigation/toc |

## CSS

```css
figure.figure,
figure.table {
  margin: 1.35em 0;
  page-break-inside: avoid;
  break-inside: avoid;
}

figure.figure > figcaption > p.caption,
figure.table > figcaption > p.caption {
  font-family: "Source Sans 3", "Helvetica Neue", Arial, sans-serif;
  font-size: 0.833em;
  line-height: 1.3;
  text-indent: 0;
  margin: 0.5em 0 0 0;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
figure =
  element figure { figure.attrs, attribute class { bps.class.figure }?, figure.content }
```
