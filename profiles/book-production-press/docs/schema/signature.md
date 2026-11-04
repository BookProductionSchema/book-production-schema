<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# signature

A signature at the end of a section, lines by br.

| | |
|---|---|
| Element and class | `p.signature` |
| Kind | paragraph |
| Word and InDesign style | `Signature` |

## CSS

```css
p.signature {
  text-align: right;
  margin-top: 1.35em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
