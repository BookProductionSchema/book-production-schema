<!-- Generated from bps-base 0.3.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# list-legal-number

A hand-set legal number, emitted by a renderer for a target without CSS counters. Generated, never typed.

| | |
|---|---|
| Element and class | `span.list-legal-number` |
| Kind | character |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
span = element span { span.attrs, attribute class { bps.class.span }?, span.content }
```
