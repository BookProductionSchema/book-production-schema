<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# appendix-number

The number line of an appendix.

| | |
|---|---|
| Selector | `section.appendix p.number` |
| Kind | paragraph |
| Within | [`appendix`](appendix.md) |
| Word and InDesign style | `Appendix Number` |

## CSS

```css
section.chapter > p.number,
section.chapter > header > p.number,
section.appendix > p.number,
section.appendix > header > p.number {
  font-family: "Source Sans 3", "Helvetica Neue", Arial, sans-serif;
  margin-top: 2em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
