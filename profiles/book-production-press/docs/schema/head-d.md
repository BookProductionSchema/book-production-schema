<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# head-d

An interior head of rank D; which rank a section takes is the editor's choice, and its depth is its nesting.

| | |
|---|---|
| Selector | `h*.head-d` |
| Kind | heading |
| Word and InDesign style | `Head D` |
| Outline level | 7 |

## Structure

- opens [`section`](section.md)

## CSS

```css
.head-d {
  font-family: "Source Sans 3", "Helvetica Neue", Arial, sans-serif;
  font-weight: bold;
  font-size: 1em;
  line-height: 1.2;
  text-align: left;
  text-indent: 0;
  margin: 1.5em 0 0.5em 0;
  page-break-after: avoid;
  break-after: avoid;
  -webkit-hyphens: manual;
  hyphens: manual;
  font-weight: normal;
  font-style: italic;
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
