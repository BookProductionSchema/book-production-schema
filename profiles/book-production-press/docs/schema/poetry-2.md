<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# poetry-2

An indented line of verse.

| | |
|---|---|
| Element and class | `p.poetry-2` |
| Kind | paragraph |
| Word and InDesign style | `Poetry 2` |

## CSS

```css
p.poetry-2,
p.poetry-2-break {
  margin-left: 3em;
  text-indent: -1em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
