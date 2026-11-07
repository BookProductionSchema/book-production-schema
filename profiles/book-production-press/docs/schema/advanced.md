<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# advanced

A passage a first reading may skip, marked in the margin in print and by its label in the EPUB.

| | |
|---|---|
| Selector | `aside.advanced` |
| Kind | section |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Advanced`: the first part of the style names of everything within it |
| Code | `<advanced>` |
| In a manuscript | `Advanced Title`, or the code `<advanced>` |

## Structure

- may open with a heading, one of [`advanced-title`](advanced-title.md)
- within it: [`advanced-title`](advanced-title.md) or [`advanced-text`](advanced-text.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.advanced.labelled` | failure | `advanced` (aside.advanced) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.advanced.heading` | failure | `advanced` (aside.advanced) opens with its heading, one of `advanced-title`, when it has one. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings |

## CSS

```css
aside.advanced {
  margin: 1.35em 0;
  padding: 0 0 0 1em;
  border-left: 0.3em solid currentColor;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
aside =
  element aside { aside.attrs, attribute class { bps.class.aside }?, aside.content }
```
