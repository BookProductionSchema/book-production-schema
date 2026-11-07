<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# box-text-first

The first paragraph in a box, or after a heading in one.

| | |
|---|---|
| Selector | `aside.box p.text-first` |
| Kind | paragraph |
| Within | [`box`](box.md) |
| Word and InDesign style | `Box Text First` |

## CSS

```css
aside.box > p.text-first,
aside.tip > p.text-first,
aside.notice > p.text-first,
aside.warning > p.text-first,
aside.learning-objectives > p.text-first,
aside.learning-outcomes > p.text-first,
aside.practice > p.text-first,
aside.case-study > p.text-first {
  text-indent: 0;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
