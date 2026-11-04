<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# list-alpha-lower-sub-sub

A lower-alpha list nested twice.

| | |
|---|---|
| Element and class | `ol.list-alpha-lower-sub-sub` |
| Kind | list |
| Word and InDesign style | `List Alpha Lower Sub Sub` |

## CSS

```css
ol.list-alpha-lower,
ol.list-alpha-lower-sub,
ol.list-alpha-lower-sub-sub {
  list-style-type: lower-alpha;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
ol = element ol { ol.attrs, attribute class { bps.class.ol }?, ol.content }
```
