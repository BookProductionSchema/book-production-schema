<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# audio-caption

The caption of a recording: its paragraphs, the first with the label, the number and, where one is marked, the title.

| | |
|---|---|
| Selector | `figure.audio figcaption.caption` |
| Kind | paragraph |
| Within | [`audio-figure`](audio-figure.md) |
| Word and InDesign style | `Audio Caption` |
| Outline level | 9 |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
figcaption =
  element figcaption {
    attr.common,
    attribute class { bps.class.figcaption }?,
    p+
  }
```
