<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# list-legal

A list numbered 1, 1.1, 1.1.1.

| | |
|---|---|
| Selector | `ol.list-legal` |
| Kind | list |
| Word and InDesign style | `List Legal` (the list style; its levels' paragraph styles are below) |

## Levels

| Level | Numbering | Number text | Word style | InDesign style |
|---|---|---|---|---|
| 1 | decimal | `%1.` | `List Legal 1` | `List Legal 1` |
| 2 | decimal | `%1.%2.` | `List Legal 2` | `List Legal 2` |
| 3 | decimal | `%1.%2.%3.` | `List Legal 3` | `List Legal 3` |

## CSS

```css
ol.list-legal {
  list-style-type: none;
  padding-left: 0;
  counter-reset: legal;
}

ol.list-legal ol.list-legal {
  padding-left: 1.5em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
ol = element ol { ol.attrs, attribute class { bps.class.ol }?, ol.content }
```
