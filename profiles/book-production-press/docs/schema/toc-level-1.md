<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# toc-level-1

A first-level contents item.

| | |
|---|---|
| Element and class | `li.level-1` |
| Kind | paragraph |
| Word and InDesign style | `TOC Level 1` |
| Feature | inside `.toc` |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
li = element li { attr.common, attr.semantic, attribute class { bps.class.li }?, li.content }
```
