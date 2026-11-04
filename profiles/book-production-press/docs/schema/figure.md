<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# figure

A figure: one image and its caption; never a table.

| | |
|---|---|
| Element and class | `figure.figure` |
| Kind | object |
| Word and InDesign style | `Figure Caption` (the caption, `p.caption`) |
| Severity | failure |

## Structure

- a member of the generated list: illustrations

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.figure.list-membership` | failure | `figure` (figure.figure) carries an id, for the list of illustrations to point at. | EPUB 3 Structural Semantics Vocabulary loi, lot; DAISY Knowledge Base navigation/toc |
| `fig.figure.structure` | failure | A figure holds one image and a caption, and never a table. | DAISY Knowledge Base html/figures; HTML figure element |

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
