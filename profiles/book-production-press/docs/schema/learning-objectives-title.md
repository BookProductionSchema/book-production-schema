<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# learning-objectives-title

The heading that opens learning objectives.

| | |
|---|---|
| Selector | `aside.learning-objectives h*.title` |
| Kind | heading |
| Within | [`learning-objectives`](learning-objectives.md) |
| Word and InDesign style | `Learning Objectives Title` |
| Outline level | 3 |

## Structure

- opens [`learning-objectives`](learning-objectives.md)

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

aside.box > h1.title,
aside.box > h2.title,
aside.box > h3.title,
aside.box > h4.title,
aside.box > h5.title,
aside.box > h6.title,
aside.tip > h1.title,
aside.tip > h2.title,
aside.tip > h3.title,
aside.tip > h4.title,
aside.tip > h5.title,
aside.tip > h6.title,
aside.notice > h1.title,
aside.notice > h2.title,
aside.notice > h3.title,
aside.notice > h4.title,
aside.notice > h5.title,
aside.notice > h6.title,
aside.warning > h1.title,
aside.warning > h2.title,
aside.warning > h3.title,
aside.warning > h4.title,
aside.warning > h5.title,
aside.warning > h6.title,
aside.learning-objectives > h1.title,
aside.learning-objectives > h2.title,
aside.learning-objectives > h3.title,
aside.learning-objectives > h4.title,
aside.learning-objectives > h5.title,
aside.learning-objectives > h6.title,
aside.learning-outcomes > h1.title,
aside.learning-outcomes > h2.title,
aside.learning-outcomes > h3.title,
aside.learning-outcomes > h4.title,
aside.learning-outcomes > h5.title,
aside.learning-outcomes > h6.title,
aside.practice > h1.title,
aside.practice > h2.title,
aside.practice > h3.title,
aside.practice > h4.title,
aside.practice > h5.title,
aside.practice > h6.title,
aside.case-study > h1.title,
aside.case-study > h2.title,
aside.case-study > h3.title,
aside.case-study > h4.title,
aside.case-study > h5.title,
aside.case-study > h6.title {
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
