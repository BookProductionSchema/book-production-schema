<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# video-figure

A video with its caption, listed in the list of video; the video's transcript follows it inside the figure.

| | |
|---|---|
| Selector | `figure.video` |
| Kind | object |
| Feature | `Video`: the first part of the style names of everything within it |
| Code | `<video-figure>` |
| In a manuscript | the code `<video-figure>`, or its members' styles (`Video Caption`) |

## Structure

- contains [`video-caption`](video-caption.md)
- listed in [`lov`](lov.md)
- within it: [`video-caption`](video-caption.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.video-figure.required` | failure | `video-figure` (figure.video) holds `video-caption`. | Book Production Schema vocabulary (structure.required) |
| `vocab.video-figure.nav` | failure | `video-figure` (figure.video) carries an id, for the `lov` list to point at. | EPUB 3 Structural Semantics Vocabulary loi, lot; DAISY Knowledge Base navigation/toc |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
figure =
  element figure { figure.attrs, attribute class { bps.class.figure }?, figure.content }
```
