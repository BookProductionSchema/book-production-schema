<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# poetry-title

The title of a poem.

| | |
|---|---|
| Element and class | `p.poetry-title` |
| Kind | paragraph |
| Word and InDesign style | `Poetry Title` |

## CSS

```css
p.poetry-title {
  font-weight: bold;
  margin-top: 1.35em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
