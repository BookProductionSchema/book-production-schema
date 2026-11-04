<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# audio

A sound recording with the reading system's controls; its transcript follows it, named by aria-details, and the list of audio links it.

| | |
|---|---|
| Element and class | `audio` |
| Kind | object |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `av.audio.transcript` | failure | An audio element has controls, and its transcript follows it, named by aria-details. | WCAG 2.2 SC 1.2.1 (audio-only, prerecorded); EPUB 3.3 §3.2 (core media types) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
audio = element audio { media.attrs, p* }
```
