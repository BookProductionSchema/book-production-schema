<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# table-caption

The caption of a table: its paragraphs, the first with the label, the number and, where one is marked, the title.

| | |
|---|---|
| Selector | `figure.table figcaption.caption` |
| Kind | paragraph |
| Within | [`table-figure`](table-figure.md) |
| Word and InDesign style | `Table Caption` |
| Outline level | 9 |

## CSS

```css
figure.figure > figcaption.caption,
figure.table > figcaption.caption {
  font-family: "Source Sans 3", "Helvetica Neue", Arial, sans-serif;
  font-size: 0.833em;
  line-height: 1.3;
  text-indent: 0;
  margin: 0.5em 0 0 0;
}

figure.figure > figcaption.caption:first-child,
figure.table > figcaption.caption:first-child {
  margin: 0 0 0.5em 0;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
figcaption =
  element figcaption {
    attr.common,
    attribute class { bps.class.figcaption }?,
    p+
  }
```
