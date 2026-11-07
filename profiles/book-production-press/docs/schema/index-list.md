<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# index-list

A list of index entries at one level.

| | |
|---|---|
| Selector | `section.index ul.list` |
| Kind | list |
| Within | [`index`](index.md) |
| Word and InDesign style | `Index List` (the list style; its levels' paragraph styles are below) |

## Levels

| Level | Numbering | Number text | Word style | InDesign style |
|---|---|---|---|---|
| 1 | none | `` | `Index Entry 1` | `Index Entry 1` |
| 2 | none | `` | `Index Entry 2` | `Index Entry 2` |
| 3 | none | `` | `Index Entry 3` | `Index Entry 3` |
| 4 | none | `` | `Index Entry 4` | `Index Entry 4` |

## CSS

```css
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
