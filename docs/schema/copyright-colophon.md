<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# copyright-colophon

A paragraph of the copyright page's colophon.

| | |
|---|---|
| Selector | `section.copyright p.colophon` |
| Kind | paragraph |
| Within | [`copyright`](copyright.md) |
| Word and InDesign style | `Copyright Colophon` |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
