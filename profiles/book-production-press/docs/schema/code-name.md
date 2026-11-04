<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# code-name

The name of an element, attribute, class, field, check or style, in the running text.

| | |
|---|---|
| Element and class | `code.code-name` |
| Kind | character |
| Word and InDesign style | `Code Name` |

## CSS

```css
code.code-name {
  font-style: normal;
}
```

## Content model

From `profiles/book-production-press/grammar/house.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
bps.house.inline =
  element code { attr.common, attribute class { bps.class.code }?, text }
```
