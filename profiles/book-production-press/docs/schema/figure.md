<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# figure

A figure: one image and its caption; never a table.

| | |
|---|---|
| Selector | `figure.figure` |
| Kind | object |
| Feature | `Figure`: the first part of the style names of everything within it |
| Code | `<figure>` |
| In a manuscript | the code `<figure>`, or its members' styles (`Figure Caption`, `Figure Media`, `Figure Credits`, `Figure Note`, `Figure Alt`) |
| Severity | failure |

## Structure

- contains [`figure-caption`](figure-caption.md)
- listed in [`loi`](loi.md)
- within it: [`figure-caption`](figure-caption.md) or [`figure-media`](figure-media.md) or [`figure-credits`](figure-credits.md) or [`figure-note`](figure-note.md) or [`figure-alt`](figure-alt.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.figure.required` | failure | `figure` (figure.figure) holds `figure-caption`. | Book Production Schema vocabulary (structure.required) |
| `vocab.figure.nav` | failure | `figure` (figure.figure) carries an id, for the `loi` list to point at. | EPUB 3 Structural Semantics Vocabulary loi, lot; DAISY Knowledge Base navigation/toc |
| `fig.figure.structure` | failure | A figure holds one image and a caption, and never a table. | DAISY Knowledge Base html/figures; HTML figure element |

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
