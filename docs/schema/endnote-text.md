<!-- Generated from bps-base 0.3.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# endnote-text

The text of an endnote.

| | |
|---|---|
| Element and class | `p.text` |
| Kind | paragraph |
| Word and InDesign style | `Endnote Text` |
| Feature | inside `.endnote` |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
