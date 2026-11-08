<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# specimen-title

The heading that opens a specimen.

| | |
|---|---|
| Selector | `aside.specimen h*.title` |
| Kind | heading |
| Within | [`specimen`](specimen.md) |
| Word and InDesign style | `Specimen Title` |
| Outline level | 3 |

## Structure

- opens [`specimen`](specimen.md)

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

aside.specimen > h1.title,
aside.specimen > h2.title,
aside.specimen > h3.title,
aside.specimen > h4.title,
aside.specimen > h5.title,
aside.specimen > h6.title {
  font-family: "Source Sans 3", "Helvetica Neue", Arial, sans-serif;
  font-weight: bold;
  font-size: 1.2em;
  line-height: 1.2;
  text-align: left;
  text-indent: 0;
  margin: 1.5em 0 0.5em 0;
  page-break-after: avoid;
  break-after: avoid;
  -webkit-hyphens: manual;
  hyphens: manual;
  margin-top: 0;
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
