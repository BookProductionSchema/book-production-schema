<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# toc-part

A part in the contents.

| | |
|---|---|
| Selector | `nav.toc li.part` |
| Kind | paragraph |
| Within | [`toc`](toc.md) |
| Word and InDesign style | `TOC Part` |

## CSS

```css
nav.toc li.part,
nav.part-toc li.part,
nav.loi li.part,
nav.lot li.part,
nav.loa li.part,
nav.lov li.part {
  font-weight: bold;
  margin-top: 0.7em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
li = element li { attr.common, attr.semantic, attribute class { bps.class.li }?, li.content }
```
