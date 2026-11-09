<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# epigraph-text

A paragraph of a chapter epigraph.

| | |
|---|---|
| Selector | `section.chapter blockquote.epigraph p.text` |
| Kind | paragraph |
| Within | [`epigraph`](epigraph.md) |
| Word and InDesign style | `Epigraph Text` |

## CSS

```css
blockquote.epigraph > p.text,
blockquote.epigraph > p.text + p.text {
  font-style: italic;
  text-indent: 0;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
