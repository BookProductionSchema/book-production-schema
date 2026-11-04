<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# toc-list

The ordered list of contents items.

| | |
|---|---|
| Element and class | `ol.list` |
| Kind | list |
| Word and InDesign style | `TOC List` |
| Feature | inside `.toc` |

## Structure

- sits directly inside [`toc`](toc.md) or [`part-toc`](part-toc.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.toc-list.parents` | failure | `toc-list` (ol.list) sits directly inside `toc` or `part-toc`. | Book Production Schema base profile (structure) |

## CSS

```css
nav.toc > ol.list,
nav.loi > ol.list,
nav.lot > ol.list {
  list-style-type: none;
  padding: 0;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
ol = element ol { ol.attrs, attribute class { bps.class.ol }?, ol.content }
```
