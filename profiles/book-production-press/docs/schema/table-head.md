<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# table-head

A paragraph in a header cell.

| | |
|---|---|
| Element and class | `p.head` |
| Kind | paragraph |
| Word and InDesign style | `Table Head` |
| Feature | inside `.table` |

## CSS

```css
figure.table p.head {
  font-family: "Source Sans 3", "Helvetica Neue", Arial, sans-serif;
  font-weight: bold;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
