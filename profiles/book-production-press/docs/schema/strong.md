<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# strong

Strong (bold).

| | |
|---|---|
| Element and class | `b` |
| Kind | character |
| Word and InDesign style | `Strong` |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
inline.element =
  span
  | a
  | element i { attr.common, attribute class { bps.class.i }?, inline* }
  | element b { attr.common, attribute class { bps.class.b }?, inline* }
```
