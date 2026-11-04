<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# learning-objectives

What a reader will be able to do after the chapter.

| | |
|---|---|
| Element and class | `aside.learning-objectives` |
| Kind | section |
| `epub:type` | `learning-objectives` |
| Word and InDesign style | `Learning Objectives Title` (opens the section; its heading is `.title`) |
| Section code | `<learning-objectives>` |
| Outline level in a manuscript | 1 |

## Structure

- carries `aria-label` or `aria-labelledby`

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.learning-objectives.meaning` | failure | `learning-objectives` (aside.learning-objectives) carries epub:type `learning-objectives`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |
| `vocab.learning-objectives.labelled` | failure | `learning-objectives` (aside.learning-objectives) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |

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

aside.box,
aside.tip,
aside.notice,
aside.warning,
aside.learning-objectives,
aside.learning-outcomes,
aside.practice,
aside.case-study {
  margin: 1.35em 0;
  padding: 0.5em 0;
  border-top: 1px solid currentColor;
  border-bottom: 1px solid currentColor;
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
aside =
  element aside { aside.attrs, attribute class { bps.class.aside }?, aside.content }
```
