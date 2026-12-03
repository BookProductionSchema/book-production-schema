<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# table-figure

A table with its caption.

| | |
|---|---|
| Selector | `figure.table` |
| Kind | object |
| Feature | `Table`: the first part of the style names of everything within it |
| Code | `<table-figure>` |
| In a manuscript | the code `<table-figure>`, or its members' styles (`Table Caption`, `Table Head`, `Table Text`, `Table Note`) |
| Severity | failure |

## Structure

- contains [`table-caption`](table-caption.md)
- within it: [`table-caption`](table-caption.md) or [`table-wrapper`](table-wrapper.md) or [`table-head`](table-head.md) or [`table-text`](table-text.md) or [`table-note`](table-note.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.table-figure.required` | failure | `table-figure` (figure.table) holds `table-caption`. | Book Production Schema vocabulary (structure.required) |
| `table.caption` | warning | A table figure's caption carries its label and its ordinal, each in its span, in its first paragraph. | EPUB Structural Semantics Vocabulary lot; DAISY Knowledge Base navigation/toc |

## CSS

```css
figure.figure,
figure.table {
  margin: 1.35em 0;
  page-break-inside: avoid;
  break-inside: avoid;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
figure =
  element figure { figure.attrs, attribute class { bps.class.figure }?, figure.content }
```
