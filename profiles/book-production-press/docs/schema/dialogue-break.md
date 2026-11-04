<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# dialogue-break

A speech after a break.

| | |
|---|---|
| Element and class | `p.dialogue-break` |
| Kind | paragraph |
| Word and InDesign style | `Dialogue Break` |

## CSS

```css
p.dialogue-break {
  margin-top: 0.7em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
