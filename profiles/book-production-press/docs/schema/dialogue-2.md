<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# dialogue-2

An indented speech.

| | |
|---|---|
| Element and class | `p.dialogue-2` |
| Kind | paragraph |
| Word and InDesign style | `Dialogue 2` |

## CSS

```css
p.dialogue-2 {
  margin-left: 4em;
  text-indent: -2em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
