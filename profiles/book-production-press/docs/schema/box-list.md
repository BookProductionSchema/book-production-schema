<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# box-list

A bulleted list in a box.

| | |
|---|---|
| Selector | `aside.box ul.list` |
| Kind | list |
| Within | [`box`](box.md) |
| Word and InDesign style | `Box List` (the list style; its levels' paragraph styles are below) |

## Levels

| Level | Numbering | Number text | Word style | InDesign style |
|---|---|---|---|---|
| 1 | none | `•` | `Box List 1` | `Box List 1` |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
ul = element ul { ul.attrs, attribute class { bps.class.ul }?, ul.content }
```
