<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# box-list

A bulleted list in a box.

| | |
|---|---|
| Element and class | `ul.list` |
| Kind | list |
| Word and InDesign style | `Box List` |
| Feature | inside `.box` |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
ul = element ul { ul.attrs, attribute class { bps.class.ul }?, ul.content }
```
