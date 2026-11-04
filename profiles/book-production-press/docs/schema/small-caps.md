<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# small-caps

Small capitals.

| | |
|---|---|
| Element and class | `span.small-caps` |
| Kind | character |
| Word and InDesign style | `Small Caps` |

## CSS

```css
span.small-caps {
  font-variant: small-caps;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
span = element span { span.attrs, attribute class { bps.class.span }?, span.content }
```
