<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# toc-list

The ordered list of contents items.

| | |
|---|---|
| Selector | `nav.toc ol.list` |
| Kind | list |
| Within | [`toc`](toc.md) |
| Word and InDesign style | `TOC List` (the list style; its levels' paragraph styles are below) |

## Levels

| Level | Numbering | Number text | Word style | InDesign style |
|---|---|---|---|---|
| 1 | none | `` | `TOC Level 1` | `TOC Level 1` |
| 2 | none | `` | `TOC Level 2` | `TOC Level 2` |

## CSS

```css
nav.toc > ol.list,
nav.part-toc > ol.list,
nav.loi > ol.list,
nav.lot > ol.list,
nav.loa > ol.list,
nav.lov > ol.list {
  list-style-type: none;
  padding: 0;
}

nav.toc li > ol.list,
nav.part-toc li > ol.list,
nav.loi li > ol.list,
nav.lot li > ol.list,
nav.loa li > ol.list,
nav.lov li > ol.list {
  list-style-type: none;
  padding: 0 0 0 1.5em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
ol = element ol { ol.attrs, attribute class { bps.class.ol }?, ol.content }
```
