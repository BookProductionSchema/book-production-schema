<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# code-inline

Code in the running text: a value, an expression, a command.

| | |
|---|---|
| Selector | `code` |
| Kind | character |
| Word and InDesign style | `Code` |

## CSS

```css
code {
  font-family: "Source Code Pro", Menlo, Consolas, "DejaVu Sans Mono", monospace;
  font-size: 0.9em;
  -webkit-hyphens: none;
  hyphens: none;
}
```

## Content model

From `profiles/book-production-press/grammar/house.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
bps.house.inline =
  element code { attr.common, attribute class { bps.class.code }?, text }
```
