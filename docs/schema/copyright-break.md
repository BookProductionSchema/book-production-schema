<!-- Generated from bps-base 0.4.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# copyright-break

A copyright paragraph after a space break, full out.

| | |
|---|---|
| Element and class | `p.break` |
| Kind | paragraph |
| Word and InDesign style | `Copyright Break` |
| Feature | inside `.copyright` |

## CSS

```css
section.copyright > p.break {
  margin-top: 1.4em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
