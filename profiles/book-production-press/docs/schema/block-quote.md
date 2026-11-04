<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# block-quote

A paragraph of a block quotation.

| | |
|---|---|
| Element and class | `p.block-quote` |
| Kind | paragraph |
| Word and InDesign style | `Block Quote` |

## CSS

```css
blockquote > p.block-quote {
  text-indent: 0;
}

blockquote > p.block-quote + p.block-quote {
  text-indent: 1.5em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
