<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# list-roman-upper-sub-sub

An upper-roman list nested twice.

| | |
|---|---|
| Element and class | `ol.list-roman-upper-sub-sub` |
| Kind | list |
| Word and InDesign style | `List Roman Upper Sub Sub` |

## CSS

```css
ol.list-roman-upper,
ol.list-roman-upper-sub,
ol.list-roman-upper-sub-sub {
  list-style-type: upper-roman;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
ol = element ol { ol.attrs, attribute class { bps.class.ol }?, ol.content }
```
