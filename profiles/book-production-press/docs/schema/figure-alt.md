<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# figure-alt

The alternative text, as typed in the manuscript; the converter moves it to the image's alt.

| | |
|---|---|
| Selector | `figure.figure p.alt` |
| Kind | paragraph |
| Within | [`figure`](figure.md) |
| Word and InDesign style | `Figure Alt` |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
