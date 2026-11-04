<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# image-right

An image floated right.

| | |
|---|---|
| Element and class | `img.image-right` |
| Kind | object |

## CSS

```css
img.image-right {
  float: right;
  margin: 0 0 0.5em 1em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
img = element img { img.attrs, attribute class { bps.class.img }?, img.content }
```
