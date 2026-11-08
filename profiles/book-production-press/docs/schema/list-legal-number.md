<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# list-legal-number

A hand-set legal number, emitted by a renderer for a target without CSS counters. Generated, never typed.

| | |
|---|---|
| Selector | `span.list-legal-number` |
| Kind | character |

## CSS

```css
ol.list-legal span.list-legal-number {
  display: none;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
span = element span { span.attrs, attribute class { bps.class.span }?, span.content }
```
