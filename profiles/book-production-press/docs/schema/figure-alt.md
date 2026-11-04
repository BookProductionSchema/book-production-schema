<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# figure-alt

The alternative text, as typed in the manuscript; the converter moves it to the image's alt.

| | |
|---|---|
| Element and class | `p.alt` |
| Kind | paragraph |
| Word and InDesign style | `Figure Alt` |
| Feature | inside `.figure` |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
