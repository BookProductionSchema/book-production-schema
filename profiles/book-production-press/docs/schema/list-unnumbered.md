<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# list-unnumbered

An ordered list whose numbers are not shown.

| | |
|---|---|
| Selector | `ol.list-unnumbered` |
| Kind | list |
| Word and InDesign style | `List Unnumbered` (the list style; its levels' paragraph styles are below) |

## Levels

| Level | Numbering | Number text | Word style | InDesign style |
|---|---|---|---|---|
| 1 | none | `` | `List Unnumbered 1` | `List Unnumbered 1` |
| 2 | none | `` | `List Unnumbered 2` | `List Unnumbered 2` |
| 3 | none | `` | `List Unnumbered 3` | `List Unnumbered 3` |

## CSS

```css
ol.list-unnumbered,
ul.list {
  list-style-type: none;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
ol = element ol { ol.attrs, attribute class { bps.class.ol }?, ol.content }
```
