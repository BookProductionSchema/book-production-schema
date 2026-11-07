<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# equation

An equation in MathML, display block or inline, with alttext; the source of every rendering.

| | |
|---|---|
| Selector | `math:math` |
| Kind | object |
| Code | `<equation>` |
| In a manuscript | the code `<equation>` |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
m.math = element math:math { m.attributes, m.content* }
```
