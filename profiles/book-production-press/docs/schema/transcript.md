<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# transcript

The transcript of an audio or video item, immediately after it, which names it with aria-details; its summary says what it transcribes.

| | |
|---|---|
| Selector | `details.transcript` |
| Kind | object |
| Code | `<transcript>` |
| In a manuscript | the code `<transcript>` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `av.transcript.pairing` | failure | A transcript immediately follows the audio or video that names it with aria-details, and has a summary. | WCAG 2.2 SC 1.2.1, SC 1.2.3 (media alternative); WAI-ARIA 1.2 aria-details |

## CSS

```css
details.transcript {
  margin: 0 0 1.35em 0;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
details = element details { details.attrs, attribute class { bps.class.details }?, details.content }
```
