<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# list-definition-definition

The definition of a term in a definition list.

| | |
|---|---|
| Selector | `dd.definition` |
| Kind | paragraph |
| Word and InDesign style | `List Definition` |

## CSS

```css
section.glossary > dl > dd.definition {
  margin: 0 0 0.5em 1.5em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
dd = element dd { attr.common, attr.semantic, attribute class { bps.class.dd }?, li.content }
```
