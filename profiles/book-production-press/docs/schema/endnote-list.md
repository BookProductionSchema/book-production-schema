<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# endnote-list

The ordered list of endnotes.

| | |
|---|---|
| Selector | `section.endnotes ol.list` |
| Kind | list |
| Within | [`endnotes`](endnotes.md) |
| Word and InDesign style | `Endnotes List` (the list style; its levels' paragraph styles are below) |

## Levels

| Level | Numbering | Number text | Word style | InDesign style |
|---|---|---|---|---|
| 1 | decimal | `%1.` | `Endnotes Note 1` | `Endnotes Note 1` |

## CSS

```css
section.endnotes > ol.list,
section.chapter-endnotes > ol.list {
  margin: 0;
  padding: 0 0 0 1.5em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
ol = element ol { ol.attrs, attribute class { bps.class.ol }?, ol.content }
```
