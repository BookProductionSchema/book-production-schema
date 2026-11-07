<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# notice-box

An advisory notice set apart from the text. Its role is note: ARIA in HTML allows no doc-notice on an aside.

| | |
|---|---|
| Selector | `aside.notice` |
| Kind | section |
| `epub:type` | `notice` |
| `role` | `note` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Notice`: the first part of the style names of everything within it |
| Code | `<notice-box>` |
| In a manuscript | `Notice Title`, or the code `<notice-box>` |

## Structure

- may open with a heading, one of [`notice-box-title`](notice-box-title.md)
- within it: [`notice-box-title`](notice-box-title.md) or [`notice-text`](notice-text.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.notice-box.attribute.epub-type` | failure | `notice-box` (aside.notice) carries epub:type `notice`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.notice-box.attribute.role` | failure | `notice-box` (aside.notice) carries role `note`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.notice-box.labelled` | failure | `notice-box` (aside.notice) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.notice-box.heading` | failure | `notice-box` (aside.notice) opens with its heading, one of `notice-box-title`, when it has one. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings |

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
