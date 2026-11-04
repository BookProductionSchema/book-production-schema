<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# part-number

The number line of a part opener.

| | |
|---|---|
| Element and class | `p.number` |
| Kind | paragraph |
| Word and InDesign style | `Part Number` |
| Feature | inside `.part` |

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
