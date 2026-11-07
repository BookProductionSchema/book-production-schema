<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# part-number

The number line of a part opener.

| | |
|---|---|
| Selector | `section.part p.number` |
| Kind | paragraph |
| Within | [`part`](part.md) |
| Word and InDesign style | `Part Number` |

## CSS

```css
section.part > p.number,
section.part > header > p.number {
  font-family: "Source Sans 3", "Helvetica Neue", Arial, sans-serif;
  text-align: center;
  margin-top: 3em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
