<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# poetry-line-1

A line of verse.

| | |
|---|---|
| Selector | `div.poetry p.line-1` |
| Kind | paragraph |
| Within | [`poetry`](poetry.md) |
| Word and InDesign style | `Poetry Line 1` |

## CSS

```css
div.poetry > p.line-1,
div.poetry > p.line-1-break {
  margin-left: 2em;
  text-indent: -1em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
