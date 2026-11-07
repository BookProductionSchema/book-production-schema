<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# long-description-text

A paragraph of a long description.

| | |
|---|---|
| Selector | `details p.text` |
| Kind | paragraph |
| Within | [`long-description`](long-description.md) |
| Word and InDesign style | `Long Description Text` |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
