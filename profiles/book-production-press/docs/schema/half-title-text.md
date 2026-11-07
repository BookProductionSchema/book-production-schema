<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# half-title-text

A paragraph of half title text.

| | |
|---|---|
| Selector | `section.half-title p.text` |
| Kind | paragraph |
| Within | [`half-title`](half-title.md) |
| Word and InDesign style | `Half Title Text` |

## CSS

```css
section.half-title > p.text,
section.title-page > h1.title {
  font-family: "Source Sans 3", "Helvetica Neue", Arial, sans-serif;
  font-weight: bold;
  font-size: 1.728em;
  line-height: 1.2;
  text-align: left;
  text-indent: 0;
  margin: 1.5em 0 0.5em 0;
  page-break-after: avoid;
  break-after: avoid;
  -webkit-hyphens: manual;
  hyphens: manual;
  text-align: center;
  margin-top: 3em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
