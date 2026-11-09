<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# dialogue-title

The title of a dialogue.

| | |
|---|---|
| Selector | `div.dialogue p.title` |
| Kind | paragraph |
| Within | [`dialogue`](dialogue.md) |
| Word and InDesign style | `Dialogue Title` |
| Outline level | 9 |

## CSS

```css
div.dialogue > p.title {
  font-weight: bold;
  margin-top: 1.4em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
