<!-- Generated from bps-base 0.4.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# data-cell

A data cell.

| | |
|---|---|
| Element and class | `td` |
| Kind | cell |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
td =
  element td {
    attr.common,
    attribute class { bps.class.td }?,
    cell.attributes,
    li.content
  }
```
