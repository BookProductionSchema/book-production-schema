<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# dialogue

A dialogue, a paragraph to the speech.

| | |
|---|---|
| Selector | `div.dialogue` |
| Kind | group |
| Feature | `Dialogue`: the first part of the style names of everything within it |
| Code | `<dialogue>` |
| In a manuscript | the code `<dialogue>`, or its members' styles (`Dialogue Title`, `Dialogue Speech 1`, `Dialogue Speech 2`, `Dialogue Speech Break`) |

## Structure

- within it: [`dialogue-title`](dialogue-title.md) or [`dialogue-speech-1`](dialogue-speech-1.md) or [`dialogue-speech-2`](dialogue-speech-2.md) or [`dialogue-speech-break`](dialogue-speech-break.md)

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
division =
  element div { division.attrs, attribute class { bps.class.div }?, division.content }
```
