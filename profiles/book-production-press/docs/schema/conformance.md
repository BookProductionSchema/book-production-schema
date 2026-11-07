<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# conformance

What conformance to the standard requires, as numbered statements, each a unit of the house's reference scheme.

| | |
|---|---|
| Selector | `aside.conformance` |
| Kind | section |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Conformance`: the first part of the style names of everything within it |
| Code | `<conformance>` |
| In a manuscript | `Conformance Title`, or the code `<conformance>` |

## Structure

- may open with a heading, one of [`conformance-title`](conformance-title.md)
- within it: [`conformance-title`](conformance-title.md) or [`conformance-text`](conformance-text.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.conformance.labelled` | failure | `conformance` (aside.conformance) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.conformance.heading` | failure | `conformance` (aside.conformance) opens with its heading, one of `conformance-title`, when it has one. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings |

## CSS

```css
aside.conformance {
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
