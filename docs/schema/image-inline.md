<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# image-inline

An image in the line of text.

| | |
|---|---|
| Selector | `img.image-inline` |
| Kind | object |
| InDesign object style | `Image Inline` |
| Code | `<image-inline>` |
| In a manuscript | the code `<image-inline>` |

## CSS

```css
img.image-inline {
  vertical-align: baseline;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
img = element img { img.attrs, attribute class { bps.class.img }?, img.content }
```
