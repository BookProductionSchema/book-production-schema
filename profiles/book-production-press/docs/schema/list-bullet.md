<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# list-bullet

A bulleted list.

| | |
|---|---|
| Selector | `ul.list-bullet` |
| Kind | list |
| Word and InDesign style | `List Bullet` (the list style; its levels' paragraph styles are below) |

## Levels

| Level | Numbering | Number text | Word style | InDesign style |
|---|---|---|---|---|
| 1 | none | `•` | `List Bullet 1` | `List Bullet 1` |
| 2 | none | `•` | `List Bullet 2` | `List Bullet 2` |
| 3 | none | `•` | `List Bullet 3` | `List Bullet 3` |

## CSS

```css
ul.list-bullet {
  list-style-type: disc;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
ul = element ul { ul.attrs, attribute class { bps.class.ul }?, ul.content }
```
