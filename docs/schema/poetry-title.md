<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# poetry-title

The title of a poem.

| | |
|---|---|
| Selector | `div.poetry p.title` |
| Kind | paragraph |
| Within | [`poetry`](poetry.md) |
| Word and InDesign style | `Poetry Title` |
| Outline level | 9 |

## CSS

```css
div.poetry > p.title {
  font-weight: bold;
  margin-top: 1.4em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
