<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# index-list

A list of index entries at one level.

| | |
|---|---|
| Element and class | `ul.list` |
| Kind | list |
| Word and InDesign style | `Index List` |
| Feature | inside `.index` |

## CSS

```css
section.index ul.list {
  list-style-type: none;
  margin: 0;
  padding: 0;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
ul = element ul { ul.attrs, attribute class { bps.class.ul }?, ul.content }
```
