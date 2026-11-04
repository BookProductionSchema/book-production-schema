<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# title-page-publisher

The publisher line of the title page.

| | |
|---|---|
| Element and class | `p.publisher` |
| Kind | paragraph |
| Word and InDesign style | `Title Page Publisher` |
| Feature | inside `.title-page` |

## CSS

```css
section.title-page > p.edition,
section.title-page > p.publisher {
  font-family: "Source Sans 3", "Helvetica Neue", Arial, sans-serif;
  margin-top: 1.35em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
