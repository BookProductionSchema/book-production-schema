<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# image-left

An image floated left.

| | |
|---|---|
| Element and class | `img.image-left` |
| Kind | object |

## CSS

```css
img.image-left {
  float: left;
  margin: 0 1em 0.5em 0;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
img = element img { img.attrs, attribute class { bps.class.img }?, img.content }
```
