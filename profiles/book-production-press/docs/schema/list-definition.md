<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# list-definition

A stacked term list.

| | |
|---|---|
| Element and class | `dl.list-definition` |
| Kind | list |
| Word and InDesign style | `List Definition` |

## CSS

```css
dl.list-definition,
dl.list-term {
  margin: 0.7em 0;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
dl = element dl { dl.attrs, attribute class { bps.class.dl }?, dl.content }
```
