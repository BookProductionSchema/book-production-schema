<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# list-bullet-sub-sub

A bulleted list nested twice.

| | |
|---|---|
| Element and class | `ul.list-bullet-sub-sub` |
| Kind | list |
| Word and InDesign style | `List Bullet Sub Sub` |

## CSS

```css
ul.list-bullet,
ul.list-bullet-sub,
ul.list-bullet-sub-sub {
  list-style-type: disc;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
ul = element ul { ul.attrs, attribute class { bps.class.ul }?, ul.content }
```
