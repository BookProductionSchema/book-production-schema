<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# tip

A tip.

| | |
|---|---|
| Selector | `aside.tip` |
| Kind | section |
| `epub:type` | `tip` |
| `role` | `doc-tip` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Tip`: the first part of the style names of everything within it |
| Code | `<tip>` |
| In a manuscript | `Tip Title`, or the code `<tip>` |

## Structure

- may open with a heading, one of [`tip-title`](tip-title.md)
- within it: [`tip-title`](tip-title.md) or [`tip-text`](tip-text.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.tip.attribute.epub-type` | failure | `tip` (aside.tip) carries epub:type `tip`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.tip.attribute.role` | failure | `tip` (aside.tip) carries role `doc-tip`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.tip.labelled` | failure | `tip` (aside.tip) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.tip.heading` | failure | `tip` (aside.tip) opens with its heading, one of `tip-title`, when it has one. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings |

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
