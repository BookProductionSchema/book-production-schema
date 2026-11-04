<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# toc-front

A front-matter item in the contents.

| | |
|---|---|
| Element and class | `li.front` |
| Kind | paragraph |
| Word and InDesign style | `TOC Front` |
| Feature | inside `.toc` |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
li = element li { attr.common, attr.semantic, attribute class { bps.class.li }?, li.content }
```
