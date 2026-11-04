<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# toc-authors

A chapter's authors, inside a contents item.

| | |
|---|---|
| Element and class | `span.authors` |
| Kind | character |
| Word and InDesign style | `TOC Authors` |
| Feature | inside `.toc` |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
span = element span { span.attrs, attribute class { bps.class.span }?, span.content }
```
