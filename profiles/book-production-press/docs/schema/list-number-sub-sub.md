<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# list-number-sub-sub

A numbered list nested twice.

| | |
|---|---|
| Element and class | `ol.list-number-sub-sub` |
| Kind | list |
| Word and InDesign style | `List Number Sub Sub` |

## CSS

```css
ol.list-number,
ol.list-number-sub,
ol.list-number-sub-sub,
ol.list-legal,
ol.list-legal-sub,
ol.list-legal-sub-sub {
  list-style-type: decimal;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
ol = element ol { ol.attrs, attribute class { bps.class.ol }?, ol.content }
```
