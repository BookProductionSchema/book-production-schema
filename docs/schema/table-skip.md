<!-- Generated from bps-base 0.3.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# table-skip

The skip link before a table, to an id after it. Generated.

| | |
|---|---|
| Element and class | `p.table-skip` |
| Kind | paragraph |

## CSS

```css
p.table-skip {
  font-size: 0.833em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
