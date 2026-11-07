<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# column

One column of a multi-column block.

| | |
|---|---|
| Selector | `div.columns div.column` |
| Kind | group |
| Within | [`columns`](columns.md) |
| Code | `<column>` |
| In a manuscript | the code `<column>` |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
division =
  element div { division.attrs, attribute class { bps.class.div }?, division.content }
```
