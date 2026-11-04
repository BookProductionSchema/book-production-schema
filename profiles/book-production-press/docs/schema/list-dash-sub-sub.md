<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# list-dash-sub-sub

A dashed list nested twice.

| | |
|---|---|
| Element and class | `ul.list-dash-sub-sub` |
| Kind | list |
| Word and InDesign style | `List Dash Sub Sub` |

## CSS

```css
ul.list-dash,
ul.list-dash-sub,
ul.list-dash-sub-sub,
ul.list-tick,
ul.list-tick-sub,
ul.list-tick-sub-sub {
  list-style-type: none;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
ul = element ul { ul.attrs, attribute class { bps.class.ul }?, ul.content }
```
