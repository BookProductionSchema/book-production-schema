<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# image-right

An image floated right.

| | |
|---|---|
| Selector | `img.image-right` |
| Kind | object |
| `bps:placement` | `right` |
| Code | `<image-right>` |
| In a manuscript | the code `<image-right>` |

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
