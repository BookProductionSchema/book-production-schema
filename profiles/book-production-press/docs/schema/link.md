<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# link

A link; internal links are fragment-only within a file and resolve. No class: a link's look is its context's. A cross-reference is a link that states, in bps:format, how its text is filled from its target: its title, its number or its page.

| | |
|---|---|
| Selector | `a` |
| Kind | character |

## CSS

```css
a {
  color: inherit;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
a =
  element a {
    attr.common,
    attr.semantic,
    attribute class { bps.class.a }?,
    (attribute href { xsd:anyURI }, bps.format?)?,
    attribute aria-label { text }?,
    inline*
  }
```
