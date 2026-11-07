<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# toc-authors

A chapter's authors, inside a contents item.

| | |
|---|---|
| Selector | `nav.toc span.authors` |
| Kind | character |
| Within | [`toc`](toc.md) |
| Word and InDesign style | `TOC Authors` |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
span = element span { span.attrs, attribute class { bps.class.span }?, span.content }
```
