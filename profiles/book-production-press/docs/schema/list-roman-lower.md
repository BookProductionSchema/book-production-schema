<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# list-roman-lower

A list numbered i, ii, iii.

| | |
|---|---|
| Selector | `ol.list-roman-lower` |
| Kind | list |
| Word and InDesign style | `List Roman Lower` (the list style; its levels' paragraph styles are below) |

## Levels

| Level | Numbering | Number text | Word style | InDesign style |
|---|---|---|---|---|
| 1 | lower-roman | `%1.` | `List Roman Lower 1` | `List Roman Lower 1` |
| 2 | lower-alpha | `%2.` | `List Roman Lower 2` | `List Roman Lower 2` |
| 3 | decimal | `%3.` | `List Roman Lower 3` | `List Roman Lower 3` |

## CSS

```css
ol.list-roman-lower {
  list-style-type: lower-roman;
}

ol.list-roman-lower ol.list-roman-lower {
  list-style-type: lower-alpha;
}

ol.list-roman-lower ol.list-roman-lower ol.list-roman-lower {
  list-style-type: decimal;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
ol = element ol { ol.attrs, attribute class { bps.class.ol }?, ol.content }
```
