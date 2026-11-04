<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# copyright-text

A paragraph of the copyright page.

| | |
|---|---|
| Element and class | `p.text` |
| Kind | paragraph |
| Word and InDesign style | `Copyright Text` |
| Feature | inside `.copyright` |

## CSS

```css
section.copyright > p.text,
section.copyright > p.head,
section.copyright > section > p {
  text-indent: 0;
  margin-bottom: 0.5em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
