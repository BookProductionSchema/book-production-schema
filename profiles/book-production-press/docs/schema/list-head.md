<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# list-head

The head of a list, in a paragraph of its own directly above the list.

| | |
|---|---|
| Selector | `p.list-head` |
| Kind | paragraph |
| Word and InDesign style | `List Head` |
| Outline level | 9 |

## CSS

```css
p.list-head {
  text-indent: 0;
  font-weight: bold;
  margin: 0.7em 0 0 0;
  page-break-after: avoid;
  break-after: avoid;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
