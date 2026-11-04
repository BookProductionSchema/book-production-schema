<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# citation

The title of a cited work.

| | |
|---|---|
| Element and class | `cite` |
| Kind | character |
| Word and InDesign style | `Citation` |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
inline.element =
  span
  | a
  | element i { attr.common, attribute class { bps.class.i }?, inline* }
  | element b { attr.common, attribute class { bps.class.b }?, inline* }
  | element sup { attr.common, attribute class { bps.class.sup }?, inline* }
  | element sub { attr.common, attribute class { bps.class.sub }?, inline* }
  | element cite { attr.common, attribute class { bps.class.cite }?, inline* }
```
