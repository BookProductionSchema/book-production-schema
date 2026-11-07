<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# media-track

A video's timed text track: WebVTT, kind captions, with srclang and label.

| | |
|---|---|
| Selector | `track` |
| Kind | object |
| Code | `<media-track>` |
| In a manuscript | the code `<media-track>` |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
track =
  element track {
    attr.common,
    attribute kind { "captions" | "subtitles" | "descriptions" | "chapters" },
    attribute src { xsd:anyURI },
    attribute srclang { xsd:language },
    attribute label { text },
    attribute default { "default" }?
  }
```
