<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# endnote-list

The ordered list of endnotes.

| | |
|---|---|
| Element and class | `ol.list` |
| Kind | list |
| Word and InDesign style | `Endnotes List` |
| Feature | inside `.endnotes` |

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
