<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# footnote-text

A paragraph of footnote text.

| | |
|---|---|
| Selector | `aside.footnote p.text` |
| Kind | paragraph |
| Within | [`footnote`](footnote.md) |
| Word and InDesign style | `Footnote Text` |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
