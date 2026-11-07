<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# audio

A sound recording with the reading system's controls; its transcript follows it, named by aria-details, and the list of audio links it.

| | |
|---|---|
| Selector | `audio` |
| Kind | object |
| Code | `<audio>` |
| In a manuscript | the code `<audio>` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `av.audio.transcript` | failure | An audio element has controls, and its transcript follows it, named by aria-details. | WCAG 2.2 SC 1.2.1 (audio-only, prerecorded); EPUB 3.3 §3.2 (core media types) |

## CSS

```css
audio,
video {
  display: block;
  width: 100%;
  max-width: 100%;
  margin: 1.35em 0;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
audio = element audio { media.attrs, p* }
```
