<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# term

The defining instance of a term, linked to its glossary entry where the glossary has one.

| | |
|---|---|
| Selector | `dfn` |
| Kind | character |
| Word and InDesign style | `Term` |

## CSS

```css
dfn {
  font-style: italic;
}
```

## Content model

From `profiles/book-production-press/grammar/house.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
bps.house.inline =
  element code { attr.common, attribute class { bps.class.code }?, text }
  | element dfn { attr.common, inline* }
```
