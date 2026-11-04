<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# quote

A block quotation of one or more paragraphs, opened and closed in the manuscript.

| | |
|---|---|
| Element and class | `blockquote` |
| Kind | section |
| Word and InDesign style | `Quote` (opens the section; its heading is `.quote`) |
| Section code | `<quote>` |
| Outline level in a manuscript | 1 |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
blockquote =
  element blockquote { blockquote.attrs, attribute class { bps.class.blockquote }?, blockquote.content }
```
