<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# toc-level-2

A second-level contents item.

| | |
|---|---|
| Element and class | `li.level-2` |
| Kind | paragraph |
| Word and InDesign style | `TOC Level 2` |
| Feature | inside `.toc` |

## CSS

```css
nav.toc li.level-2,
nav.loi li.level-2,
nav.lot li.level-2 {
  margin-left: 1.5em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
li = element li { attr.common, attr.semantic, attribute class { bps.class.li }?, li.content }
```
