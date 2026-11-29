<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# data-cell

A data cell.

| | |
|---|---|
| Selector | `td` |
| Kind | cell |
| InDesign cell style | `Data Cell` |

## CSS

```css
th,
td {
  border-top: 1px solid currentColor;
  border-bottom: 1px solid currentColor;
  padding: 0.3em 0.5em;
  text-align: left;
  vertical-align: top;
}
```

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
