<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# dialogue-speech-2

An indented speech.

| | |
|---|---|
| Selector | `div.dialogue p.speech-2` |
| Kind | paragraph |
| Within | [`dialogue`](dialogue.md) |
| Word and InDesign style | `Dialogue Speech 2` |

## CSS

```css
div.dialogue > p.speech-2 {
  margin-left: 4em;
  text-indent: -2em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
