<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# list

An unordered list with no marker.

| | |
|---|---|
| Selector | `ul.list` |
| Kind | list |
| Word and InDesign style | `List` (the list style; its levels' paragraph styles are below) |

## Levels

| Level | Numbering | Number text | Word style | InDesign style |
|---|---|---|---|---|
| 1 | none | `•` | `List 1` | `List 1` |
| 2 | none | `–` | `List 2` | `List 2` |
| 3 | none | `▪` | `List 3` | `List 3` |

## CSS

```css
ol.list-unnumbered,
ul.list {
  list-style-type: none;
}

section.index ul.list {
  list-style-type: none;
  margin: 0;
  padding: 0;
}

section.index li.entry > ul.list {
  margin-left: 0;
  text-indent: 0;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
ul = element ul { ul.attrs, attribute class { bps.class.ul }?, ul.content }
```
