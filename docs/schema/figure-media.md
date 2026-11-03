<!-- Generated from bps-base 0.3.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# figure-media

The paragraph that holds the figure's image.

| | |
|---|---|
| Element and class | `p.media` |
| Kind | paragraph |
| Word and InDesign style | `Figure Media` |
| Feature | inside `.figure` |

## CSS

```css
figure.figure > p.media {
  text-align: center;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
