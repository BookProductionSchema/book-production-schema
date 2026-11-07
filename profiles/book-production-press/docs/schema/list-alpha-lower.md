<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# list-alpha-lower

A list lettered a, b, c.

| | |
|---|---|
| Selector | `ol.list-alpha-lower` |
| Kind | list |
| Word and InDesign style | `List Alpha Lower` (the list style; its levels' paragraph styles are below) |

## Levels

| Level | Numbering | Number text | Word style | InDesign style |
|---|---|---|---|---|
| 1 | lower-alpha | `%1.` | `List Alpha Lower 1` | `List Alpha Lower 1` |
| 2 | lower-roman | `%2.` | `List Alpha Lower 2` | `List Alpha Lower 2` |
| 3 | decimal | `%3.` | `List Alpha Lower 3` | `List Alpha Lower 3` |

## CSS

```css
ol.list-alpha-lower {
  list-style-type: lower-alpha;
}

ol.list-alpha-lower ol.list-alpha-lower {
  list-style-type: lower-roman;
}

ol.list-alpha-lower ol.list-alpha-lower ol.list-alpha-lower {
  list-style-type: decimal;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
ol = element ol { ol.attrs, attribute class { bps.class.ol }?, ol.content }
```
