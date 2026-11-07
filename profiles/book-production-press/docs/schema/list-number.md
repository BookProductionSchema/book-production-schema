<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# list-number

A numbered list.

| | |
|---|---|
| Selector | `ol.list-number` |
| Kind | list |
| Word and InDesign style | `List Number` (the list style; its levels' paragraph styles are below) |

## Levels

| Level | Numbering | Number text | Word style | InDesign style |
|---|---|---|---|---|
| 1 | decimal | `%1.` | `List Number 1` | `List Number 1` |
| 2 | lower-alpha | `%2.` | `List Number 2` | `List Number 2` |
| 3 | lower-roman | `%3.` | `List Number 3` | `List Number 3` |

## CSS

```css
ol.list-number {
  list-style-type: decimal;
}

ol.list-number ol.list-number {
  list-style-type: lower-alpha;
}

ol.list-number ol.list-number ol.list-number {
  list-style-type: lower-roman;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
ol = element ol { ol.attrs, attribute class { bps.class.ol }?, ol.content }
```
