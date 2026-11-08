<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# further-reading-title

The heading that opens further reading.

| | |
|---|---|
| Selector | `section.chapter section.further-reading h*.title` |
| Kind | heading |
| Within | [`further-reading`](further-reading.md) |
| Word and InDesign style | `Further Reading Title` |
| Outline level | 3 |

## Structure

- opens [`further-reading`](further-reading.md)

## CSS

```css
.title {
  font-family: "Source Sans 3", "Helvetica Neue", Arial, sans-serif;
  font-weight: bold;
  font-size: 1.44em;
  line-height: 1.2;
  text-align: left;
  text-indent: 0;
  margin: 1.5em 0 0.5em 0;
  page-break-after: avoid;
  break-after: avoid;
  -webkit-hyphens: manual;
  hyphens: manual;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
heading =
  element h1 { heading.content }
  | element h2 { heading.content }
  | element h3 { heading.content }
  | element h4 { heading.content }
  | element h5 { heading.content }
  | element h6 { heading.content }
# A heading whose number is shown by a number line beside it keeps the number for a reader in
# a hidden span, and names that span and its title proper (Benetech GCA Technical Bulletin 018).
```
