<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# image-left

An image floated left.

| | |
|---|---|
| Selector | `img.image-left` |
| Kind | object |
| `bps:placement` | `left` |
| Code | `<image-left>` |
| In a manuscript | the code `<image-left>` |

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
