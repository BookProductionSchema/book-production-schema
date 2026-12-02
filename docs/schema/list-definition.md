<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# list-definition

A definition list: terms, each followed by its definition.

| | |
|---|---|
| Selector | `dl.list-definition` |
| Kind | list |

## CSS

```css
dl.list-definition {
  margin: 0.7em 0;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
dl = element dl { dl.attrs, attribute class { bps.class.dl }?, dl.content }
```
