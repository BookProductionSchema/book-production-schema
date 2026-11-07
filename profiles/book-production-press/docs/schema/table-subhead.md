<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# table-subhead

A subheading paragraph in a cell.

| | |
|---|---|
| Selector | `figure.table p.subhead` |
| Kind | paragraph |
| Within | [`table-figure`](table-figure.md) |
| Word and InDesign style | `Table Subhead` |

## CSS

```css
figure.table p.subhead {
  font-family: "Source Sans 3", "Helvetica Neue", Arial, sans-serif;
  font-style: italic;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
