<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# audio-figure

A sound recording with its caption, listed in the list of audio; the recording's transcript follows it inside the figure.

| | |
|---|---|
| Selector | `figure.audio` |
| Kind | object |
| Feature | `Audio`: the first part of the style names of everything within it |
| Code | `<audio-figure>` |
| In a manuscript | the code `<audio-figure>`, or its members' styles (`Audio Caption`) |

## Structure

- contains [`audio-caption`](audio-caption.md)
- listed in [`loa`](loa.md)
- within it: [`audio-caption`](audio-caption.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.audio-figure.required` | failure | `audio-figure` (figure.audio) holds `audio-caption`. | Book Production Schema vocabulary (structure.required) |
| `vocab.audio-figure.nav` | failure | `audio-figure` (figure.audio) carries an id, for the `loa` list to point at. | EPUB 3 Structural Semantics Vocabulary loi, lot; DAISY Knowledge Base navigation/toc |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
figure =
  element figure { figure.attrs, attribute class { bps.class.figure }?, figure.content }
```
