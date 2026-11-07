<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# learning-objectives

What a reader will be able to do after the chapter.

| | |
|---|---|
| Selector | `aside.learning-objectives` |
| Kind | section |
| `epub:type` | `learning-objectives` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Learning Objectives`: the first part of the style names of everything within it |
| Code | `<learning-objectives>` |
| In a manuscript | `Learning Objectives Title`, or the code `<learning-objectives>` |

## Structure

- may open with a heading, one of [`learning-objectives-title`](learning-objectives-title.md)
- within it: [`learning-objectives-title`](learning-objectives-title.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.learning-objectives.attribute.epub-type` | failure | `learning-objectives` (aside.learning-objectives) carries epub:type `learning-objectives`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.learning-objectives.labelled` | failure | `learning-objectives` (aside.learning-objectives) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.learning-objectives.heading` | failure | `learning-objectives` (aside.learning-objectives) opens with its heading, one of `learning-objectives-title`, when it has one. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings |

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
