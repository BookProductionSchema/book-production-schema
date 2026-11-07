<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# specification-text

A paragraph of a specification excerpt.

| | |
|---|---|
| Selector | `blockquote.specification p.text` |
| Kind | paragraph |
| Within | [`specification-excerpt`](specification-excerpt.md) |
| Word and InDesign style | `Specification Text` |

## CSS

```css
blockquote.specification > p.text {
  text-indent: 0;
}

blockquote.specification > p.text + p.text {
  text-indent: 1.5em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
