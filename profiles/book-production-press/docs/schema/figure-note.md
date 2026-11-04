<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# figure-note

A note under a figure.

| | |
|---|---|
| Element and class | `p.note` |
| Kind | paragraph |
| Word and InDesign style | `Figure Note` |
| Feature | inside `.figure` |

## CSS

```css
figure.figure > p.credits,
figure.figure > p.note,
figure.table > p.credits,
figure.table > p.note {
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
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
