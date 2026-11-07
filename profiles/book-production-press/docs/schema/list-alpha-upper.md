<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# list-alpha-upper

A list lettered A, B, C.

| | |
|---|---|
| Selector | `ol.list-alpha-upper` |
| Kind | list |
| Word and InDesign style | `List Alpha Upper` (the list style; its levels' paragraph styles are below) |

## Levels

| Level | Numbering | Number text | Word style | InDesign style |
|---|---|---|---|---|
| 1 | upper-alpha | `%1.` | `List Alpha Upper 1` | `List Alpha Upper 1` |
| 2 | decimal | `%2.` | `List Alpha Upper 2` | `List Alpha Upper 2` |
| 3 | lower-roman | `%3.` | `List Alpha Upper 3` | `List Alpha Upper 3` |

## CSS

```css
ol.list-alpha-upper {
  list-style-type: upper-alpha;
}

ol.list-alpha-upper ol.list-alpha-upper {
  list-style-type: decimal;
}

ol.list-alpha-upper ol.list-alpha-upper ol.list-alpha-upper {
  list-style-type: lower-roman;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
ol = element ol { ol.attrs, attribute class { bps.class.ol }?, ol.content }
```
