<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# block-equation

A display equation: a MathML math element, display block.

| | |
|---|---|
| Element and class | `p.block-equation` |
| Kind | paragraph |
| Word and InDesign style | `Block Equation` |

## CSS

```css
p.block-equation {
  text-align: center;
  margin: 1.35em 0;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
