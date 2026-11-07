<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# learning-outcomes

The outcomes a chapter assesses.

| | |
|---|---|
| Selector | `aside.learning-outcomes` |
| Kind | section |
| `epub:type` | `learning-outcomes` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Learning Outcomes`: the first part of the style names of everything within it |
| Code | `<learning-outcomes>` |
| In a manuscript | `Learning Outcomes Title`, or the code `<learning-outcomes>` |

## Structure

- may open with a heading, one of [`learning-outcomes-title`](learning-outcomes-title.md)
- within it: [`learning-outcomes-title`](learning-outcomes-title.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.learning-outcomes.attribute.epub-type` | failure | `learning-outcomes` (aside.learning-outcomes) carries epub:type `learning-outcomes`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.learning-outcomes.labelled` | failure | `learning-outcomes` (aside.learning-outcomes) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.learning-outcomes.heading` | failure | `learning-outcomes` (aside.learning-outcomes) opens with its heading, one of `learning-outcomes-title`, when it has one. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings |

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
