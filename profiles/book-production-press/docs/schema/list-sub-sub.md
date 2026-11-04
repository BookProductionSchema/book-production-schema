<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# list-sub-sub

An unmarked list nested twice.

| | |
|---|---|
| Element and class | `ul.list-sub-sub` |
| Kind | list |
| Word and InDesign style | `List Sub Sub` |

## CSS

```css
ol.list-unnumbered,
ol.list-unnumbered-sub,
ol.list-unnumbered-sub-sub,
ul.list,
ul.list-sub,
ul.list-sub-sub {
  list-style-type: none;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
ul = element ul { ul.attrs, attribute class { bps.class.ul }?, ul.content }
```
