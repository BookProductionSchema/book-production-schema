<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# url

An external URL's text, inside its link, so a long URL can break.

| | |
|---|---|
| Element and class | `span.url` |
| Kind | character |
| Word and InDesign style | `URL` |

## CSS

```css
span.url,
span.url-no-link {
  word-break: break-all;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
span = element span { span.attrs, attribute class { bps.class.span }?, span.content }
```
