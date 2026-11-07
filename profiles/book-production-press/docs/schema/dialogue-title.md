<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# dialogue-title

The title of a dialogue.

| | |
|---|---|
| Selector | `p.dialogue-title` |
| Kind | paragraph |
| Word and InDesign style | `Dialogue Title` |
| Outline level | 8 |

## CSS

```css
p.dialogue-title {
  font-weight: bold;
  margin-top: 1.35em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
