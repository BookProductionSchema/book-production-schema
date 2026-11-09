<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# quote-text

A paragraph of a block quotation.

| | |
|---|---|
| Selector | `blockquote p.text` |
| Kind | paragraph |
| Within | [`quote`](quote.md) |
| Word and InDesign style | `Quote Text` |

## CSS

```css
blockquote > p.text {
  text-indent: 0;
}

blockquote > p.text + p.text {
  text-indent: 1.5em;
}

blockquote.epigraph > p.text,
blockquote.epigraph > p.text + p.text {
  font-style: italic;
  text-indent: 0;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
