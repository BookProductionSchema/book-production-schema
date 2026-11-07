<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# specimen

A vocabulary entry shown in use, in the reference part; it holds whatever flow the entry it shows may sit in.

| | |
|---|---|
| Selector | `aside.specimen` |
| Kind | section |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Specimen`: the first part of the style names of everything within it |
| Code | `<specimen>` |
| In a manuscript | `Specimen Title`, or the code `<specimen>` |

## Structure

- may open with a heading, one of [`specimen-title`](specimen-title.md)
- within it: [`specimen-title`](specimen-title.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.specimen.labelled` | failure | `specimen` (aside.specimen) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.specimen.heading` | failure | `specimen` (aside.specimen) opens with its heading, one of `specimen-title`, when it has one. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings |

## CSS

```css
aside.specimen {
  margin: 1.35em 0;
  padding: 0.5em 0;
  border-top: 0.2em double currentColor;
  border-bottom: 0.2em double currentColor;
  max-width: 33em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
aside =
  element aside { aside.attrs, attribute class { bps.class.aside }?, aside.content }
```
