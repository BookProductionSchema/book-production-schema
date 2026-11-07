<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# list-roman-upper

A list numbered I, II, III.

| | |
|---|---|
| Selector | `ol.list-roman-upper` |
| Kind | list |
| Word and InDesign style | `List Roman Upper` (the list style; its levels' paragraph styles are below) |

## Levels

| Level | Numbering | Number text | Word style | InDesign style |
|---|---|---|---|---|
| 1 | upper-roman | `%1.` | `List Roman Upper 1` | `List Roman Upper 1` |
| 2 | upper-alpha | `%2.` | `List Roman Upper 2` | `List Roman Upper 2` |
| 3 | decimal | `%3.` | `List Roman Upper 3` | `List Roman Upper 3` |

## CSS

```css
ol.list-roman-upper {
  list-style-type: upper-roman;
}

ol.list-roman-upper ol.list-roman-upper {
  list-style-type: upper-alpha;
}

ol.list-roman-upper ol.list-roman-upper ol.list-roman-upper {
  list-style-type: decimal;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
ol = element ol { ol.attrs, attribute class { bps.class.ol }?, ol.content }
```
