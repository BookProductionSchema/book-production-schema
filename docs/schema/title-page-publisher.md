<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# title-page-publisher

The publisher line of the title page.

| | |
|---|---|
| Selector | `section.title-page p.publisher` |
| Kind | paragraph |
| Within | [`title-page`](title-page.md) |
| Word and InDesign style | `Title Page Publisher` |

## CSS

```css
section.title-page > p.edition,
section.title-page > p.publisher {
  font-family: "Source Sans 3", "Helvetica Neue", Arial, sans-serif;
  margin-top: 1.4em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
