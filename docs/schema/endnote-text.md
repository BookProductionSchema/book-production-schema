<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# endnote-text

The text of an endnote.

| | |
|---|---|
| Selector | `section.endnotes li.endnote p.text` |
| Kind | paragraph |
| Within | [`endnote`](endnote.md) |
| Word and InDesign style | `Endnote Text` |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
