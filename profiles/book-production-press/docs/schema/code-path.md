<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# code-path

A file or directory path, in the running text.

| | |
|---|---|
| Element and class | `code.code-path` |
| Kind | character |
| Word and InDesign style | `Code Path` |

## CSS

```css
code.code-path {
  word-break: break-all;
}
```

## Content model

From `profiles/book-production-press/grammar/house.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
bps.house.inline =
  element code { attr.common, attribute class { bps.class.code }?, text }
```
