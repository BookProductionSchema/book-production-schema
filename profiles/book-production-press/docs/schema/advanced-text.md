<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# advanced-text

A paragraph of a passage a first reading may skip.

| | |
|---|---|
| Selector | `aside.advanced p.text` |
| Kind | paragraph |
| Within | [`advanced`](advanced.md) |
| Word and InDesign style | `Advanced Text` |

## CSS

```css
aside.advanced > p.text {
  text-indent: 0;
}

aside.advanced > p.text + p.text {
  text-indent: 1.5em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
