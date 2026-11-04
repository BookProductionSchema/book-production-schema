<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# block

An indented block.

| | |
|---|---|
| Element and class | `p.block` |
| Kind | paragraph |
| Word and InDesign style | `Block` |

## CSS

```css
p.block {
  margin: 0 1.5em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
