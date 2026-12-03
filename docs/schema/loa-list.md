<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# loa-list

The list's items, one to each recording: its label, its number and its caption's title, as words. An item has no marker of its own.

| | |
|---|---|
| Selector | `nav.loa ol.list` |
| Kind | list |
| Within | [`loa`](loa.md) |
| Word and InDesign style | `LOA List` (the list style; its levels' paragraph styles are below) |

## Levels

| Level | Numbering | Number text | Word style | InDesign style |
|---|---|---|---|---|
| 1 | none | `` | `Table of Figures` | `Table of Figures` |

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

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
ol = element ol { ol.attrs, attribute class { bps.class.ol }?, ol.content }
```
