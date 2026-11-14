<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# audio-caption

The caption of a recording, with its label and number.

| | |
|---|---|
| Selector | `figure.audio figcaption.caption` |
| Kind | paragraph |
| Within | [`audio-figure`](audio-figure.md) |
| Word and InDesign style | `Audio Caption` |
| Outline level | 9 |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
figcaption =
  element figcaption {
    attr.common,
    attribute class { bps.class.figcaption }?,
    mixed { (inline.element | p)* }
  }
```
