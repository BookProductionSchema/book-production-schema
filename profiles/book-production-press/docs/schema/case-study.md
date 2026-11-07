<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# case-study

A case study (the Structural Semantics Vocabulary's term).

| | |
|---|---|
| Selector | `aside.case-study` |
| Kind | section |
| `epub:type` | `case-study` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Case Study`: the first part of the style names of everything within it |
| Code | `<case-study>` |
| In a manuscript | `Case Study Title`, or the code `<case-study>` |

## Structure

- may open with a heading, one of [`case-study-title`](case-study-title.md)
- within it: [`case-study-title`](case-study-title.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.case-study.attribute.epub-type` | failure | `case-study` (aside.case-study) carries epub:type `case-study`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.case-study.labelled` | failure | `case-study` (aside.case-study) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.case-study.heading` | failure | `case-study` (aside.case-study) opens with its heading, one of `case-study-title`, when it has one. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings |

## CSS

```css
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
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
aside =
  element aside { aside.attrs, attribute class { bps.class.aside }?, aside.content }
```
