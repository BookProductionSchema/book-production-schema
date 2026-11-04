<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# text-break

A full-out paragraph after a space break.

| | |
|---|---|
| Element and class | `p.text-break` |
| Kind | paragraph |
| Word and InDesign style | `Text Break` |

## CSS

```css
p.text-break {
  text-indent: 0;
  margin-top: 1.35em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
