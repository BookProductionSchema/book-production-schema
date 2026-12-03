<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# figure-note

A footnote of the figure's own, on something in the figure, set under it. It is no part of the caption and is not in the list of illustrations.

| | |
|---|---|
| Selector | `figure.figure p.note` |
| Kind | paragraph |
| Within | [`figure`](figure.md) |
| Word and InDesign style | `Figure Note` |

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

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
