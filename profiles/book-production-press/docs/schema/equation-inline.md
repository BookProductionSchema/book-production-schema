<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# equation-inline

An inline equation: a MathML math element, display inline.

| | |
|---|---|
| Element and class | `span.equation-inline` |
| Kind | character |
| Word and InDesign style | `Equation Inline` |

## CSS

```css
span.equation-inline {
  white-space: nowrap;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
span = element span { span.attrs, attribute class { bps.class.span }?, span.content }
```
