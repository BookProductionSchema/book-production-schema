<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# pullquote-text

A paragraph of pullquote text.

| | |
|---|---|
| Selector | `aside.pullquote p.text` |
| Kind | paragraph |
| Within | [`pullquote`](pullquote.md) |
| Word and InDesign style | `Pull Quote Text` |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
