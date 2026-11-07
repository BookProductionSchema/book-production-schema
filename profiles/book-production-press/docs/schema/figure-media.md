<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# figure-media

The paragraph that holds the figure's image.

| | |
|---|---|
| Selector | `figure.figure p.media` |
| Kind | paragraph |
| Within | [`figure`](figure.md) |
| Word and InDesign style | `Figure Media` |

## CSS

```css
figure.figure > p.media {
  text-align: center;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
