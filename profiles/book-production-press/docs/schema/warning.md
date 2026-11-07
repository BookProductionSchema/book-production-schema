<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# warning

A warning.

| | |
|---|---|
| Selector | `aside.warning` |
| Kind | section |
| `epub:type` | `warning` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Warning`: the first part of the style names of everything within it |
| Code | `<warning>` |
| In a manuscript | `Warning Title`, or the code `<warning>` |

## Structure

- may open with a heading, one of [`warning-title`](warning-title.md)
- within it: [`warning-title`](warning-title.md) or [`warning-text`](warning-text.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.warning.attribute.epub-type` | failure | `warning` (aside.warning) carries epub:type `warning`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.warning.labelled` | failure | `warning` (aside.warning) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.warning.heading` | failure | `warning` (aside.warning) opens with its heading, one of `warning-title`, when it has one. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings |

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
