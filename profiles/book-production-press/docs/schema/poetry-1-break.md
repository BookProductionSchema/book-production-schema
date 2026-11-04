<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# poetry-1-break

The first line of a stanza.

| | |
|---|---|
| Element and class | `p.poetry-1-break` |
| Kind | paragraph |
| Word and InDesign style | `Poetry 1 Break` |

## CSS

```css
p.poetry-1,
p.poetry-1-break {
  margin-left: 2em;
  text-indent: -1em;
}

p.poetry-1-break,
p.poetry-2-break {
  margin-top: 0.7em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
