<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# text

An indented body paragraph.

| | |
|---|---|
| Selector | `p.text` |
| Kind | paragraph |
| Word and InDesign style | `Text` |

## CSS

```css
p.text {
  text-indent: 1.5em;
}

blockquote > p.text {
  text-indent: 0;
}

blockquote > p.text + p.text {
  text-indent: 1.5em;
}

section.copyright > p.text,
section.copyright > p.head,
section.copyright > section > p {
  text-indent: 0;
  margin-bottom: 0.5em;
}

aside.box > p.text {
  text-indent: 1.5em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
