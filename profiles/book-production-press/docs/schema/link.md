<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# link

A link; internal links are fragment-only within a file and resolve. No class: a link's look is its context's.

| | |
|---|---|
| Element and class | `a` |
| Kind | character |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
a =
  element a {
    attr.common,
    attr.semantic,
    attribute class { bps.class.a }?,
    attribute href { xsd:anyURI }?,
    inline*
  }
```
