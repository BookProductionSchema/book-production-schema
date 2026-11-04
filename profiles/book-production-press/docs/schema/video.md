<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# video

A video with the reading system's controls, a poster and captions; its transcript follows it, named by aria-details, and the list of video links it.

| | |
|---|---|
| Element and class | `video` |
| Kind | object |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `av.video.captions` | failure | A video has controls and a captions track with its language and label, and its transcript follows it, named by aria-details. | WCAG 2.2 SC 1.2.2 (captions, prerecorded), SC 1.2.3 (audio description or media alternative) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
video =
  element video {
    media.attrs,
    attribute poster { xsd:anyURI }?,
    attribute width { xsd:positiveInteger }?,
    attribute height { xsd:positiveInteger }?,
    track+,
    p*
  }
```
