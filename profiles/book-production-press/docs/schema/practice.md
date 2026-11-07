<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# practice

A practice exercise.

| | |
|---|---|
| Selector | `aside.practice` |
| Kind | section |
| `epub:type` | `practice` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Practice`: the first part of the style names of everything within it |
| Code | `<practice>` |
| In a manuscript | `Practice Title`, or the code `<practice>` |

## Structure

- may open with a heading, one of [`practice-title`](practice-title.md)
- within it: [`practice-title`](practice-title.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.practice.attribute.epub-type` | failure | `practice` (aside.practice) carries epub:type `practice`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.practice.labelled` | failure | `practice` (aside.practice) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.practice.heading` | failure | `practice` (aside.practice) opens with its heading, one of `practice-title`, when it has one. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings |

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
