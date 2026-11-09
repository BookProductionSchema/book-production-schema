<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# dedication-text

A paragraph of dedication text.

| | |
|---|---|
| Selector | `section.dedication p.text` |
| Kind | paragraph |
| Within | [`dedication`](dedication.md) |
| Word and InDesign style | `Dedication Text` |

## CSS

```css
section.dedication > p.text,
section.epigraph-page > p.text {
  font-style: italic;
  text-align: center;
  margin: 3em 1.5em 0 1.5em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
