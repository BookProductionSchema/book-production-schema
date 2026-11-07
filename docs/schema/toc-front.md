<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# toc-front

A front-matter item in the contents.

| | |
|---|---|
| Selector | `nav.toc li.front` |
| Kind | paragraph |
| Within | [`toc`](toc.md) |
| Word and InDesign style | `TOC Front` |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
li = element li { attr.common, attr.semantic, attribute class { bps.class.li }?, li.content }
```
