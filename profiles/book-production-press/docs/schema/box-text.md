<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# box-text

A paragraph in a box.

| | |
|---|---|
| Selector | `aside.box p.text` |
| Kind | paragraph |
| Within | [`box`](box.md) |
| Word and InDesign style | `Box Text` |

## CSS

```css
aside.box > p.text,
aside.tip > p.text,
aside.notice > p.text,
aside.warning > p.text,
aside.learning-objectives > p.text,
aside.learning-outcomes > p.text,
aside.practice > p.text,
aside.case-study > p.text {
  text-indent: 1.5em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
