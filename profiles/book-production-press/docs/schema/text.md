<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# text

An indented body paragraph.

| | |
|---|---|
| Element and class | `p.text` |
| Kind | paragraph |
| Word and InDesign style | `Text` |

## CSS

```css
p.text {
  text-indent: 1.5em;
}

section.copyright > p.text,
section.copyright > p.head,
section.copyright > section > p {
  text-indent: 0;
  margin-bottom: 0.5em;
}

section.dedication > p.text,
section.epigraph > p.text {
  font-style: italic;
  text-align: center;
  margin: 3em 1.5em 0 1.5em;
}

section.endorsements > p.text {
  margin-top: 1.35em;
}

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

blockquote.specification > p.text {
  text-indent: 0;
}

blockquote.specification > p.text + p.text {
  text-indent: 1.5em;
}

aside.conformance p.text {
  margin: 0 0 0.5em 2em;
  text-indent: -2em;
}

aside.advanced > p.text {
  text-indent: 0;
}

aside.advanced > p.text + p.text {
  text-indent: 1.5em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
