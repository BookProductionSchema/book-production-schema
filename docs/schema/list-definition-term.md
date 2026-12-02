<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# list-definition-term

A term in a definition list.

| | |
|---|---|
| Selector | `dt.term` |
| Kind | paragraph |
| Word and InDesign style | `List Term` |

## CSS

```css
section.glossary > dl > dt.term {
  font-weight: bold;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
dt = element dt { attr.common, attr.semantic, attribute class { bps.class.dt }?, inline* }
```
