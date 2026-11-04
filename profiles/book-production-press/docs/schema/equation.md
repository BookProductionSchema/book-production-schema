<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# equation

An equation in MathML, display block or inline, with alttext; the source of every rendering (D32).

| | |
|---|---|
| Element and class | `m:math` |
| Kind | object |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
m.math = element m:math { m.attributes, m.content* }
```
