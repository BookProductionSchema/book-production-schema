<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# copyright-break

A copyright paragraph after a space break, full out.

| | |
|---|---|
| Selector | `section.copyright p.break` |
| Kind | paragraph |
| Within | [`copyright`](copyright.md) |
| Word and InDesign style | `Copyright Break` |

## CSS

```css
section.copyright > p.break {
  margin-top: 1.35em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
