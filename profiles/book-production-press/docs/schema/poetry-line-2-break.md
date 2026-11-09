<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# poetry-line-2-break

The first indented line of a stanza.

| | |
|---|---|
| Selector | `div.poetry p.line-2-break` |
| Kind | paragraph |
| Within | [`poetry`](poetry.md) |
| Word and InDesign style | `Poetry Line 2 Break` |

## CSS

```css
div.poetry > p.line-2,
div.poetry > p.line-2-break {
  margin-left: 3em;
  text-indent: -1em;
}

div.poetry > p.line-1-break,
div.poetry > p.line-2-break {
  margin-top: 0.7em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
