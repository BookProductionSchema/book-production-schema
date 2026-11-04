<!-- Generated from bps-base 0.4.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# anchor

A link target with no content: a Word bookmark, an InDesign hyperlink destination.

| | |
|---|---|
| Element and class | `span.anchor` |
| Kind | character |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
span = element span { span.attrs, attribute class { bps.class.span }?, span.content }
```
