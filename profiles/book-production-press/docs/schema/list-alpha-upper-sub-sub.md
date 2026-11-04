<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# list-alpha-upper-sub-sub

An upper-alpha list nested twice.

| | |
|---|---|
| Element and class | `ol.list-alpha-upper-sub-sub` |
| Kind | list |
| Word and InDesign style | `List Alpha Upper Sub Sub` |

## CSS

```css
ol.list-alpha-upper,
ol.list-alpha-upper-sub,
ol.list-alpha-upper-sub-sub {
  list-style-type: upper-alpha;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
ol = element ol { ol.attrs, attribute class { bps.class.ol }?, ol.content }
```
