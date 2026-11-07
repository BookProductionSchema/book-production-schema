<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# table-text

A paragraph in a data cell.

| | |
|---|---|
| Selector | `figure.table p.text` |
| Kind | paragraph |
| Within | [`table-figure`](table-figure.md) |
| Word and InDesign style | `Table Text` |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
