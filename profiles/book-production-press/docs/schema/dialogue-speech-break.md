<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# dialogue-speech-break

A speech after a break.

| | |
|---|---|
| Selector | `div.dialogue p.speech-break` |
| Kind | paragraph |
| Within | [`dialogue`](dialogue.md) |
| Word and InDesign style | `Dialogue Speech Break` |

## CSS

```css
div.dialogue > p.speech-break {
  margin-top: 0.7em;
  margin-left: 2em;
  text-indent: -2em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
