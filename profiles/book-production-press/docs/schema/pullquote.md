<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# pullquote

A pull quote, repeating text from the page.

| | |
|---|---|
| Selector | `aside.pullquote` |
| Kind | section |
| `epub:type` | `pullquote` |
| `role` | `doc-pullquote` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Pull Quote`: the first part of the style names of everything within it |
| Code | `<pullquote>` |
| In a manuscript | the code `<pullquote>`, or a break |

## Structure

- within it: [`pullquote-text`](pullquote-text.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.pullquote.attribute.epub-type` | failure | `pullquote` (aside.pullquote) carries epub:type `pullquote`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.pullquote.attribute.role` | failure | `pullquote` (aside.pullquote) carries role `doc-pullquote`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.pullquote.labelled` | failure | `pullquote` (aside.pullquote) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.pullquote.heading` | failure | `pullquote` (aside.pullquote) has no heading. | Book Production Schema vocabulary (structure.heading) |

## CSS

```css
aside.pullquote {
  font-size: 1.2em;
  font-style: italic;
  text-align: center;
  margin: 1.35em 1.5em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
aside =
  element aside { aside.attrs, attribute class { bps.class.aside }?, aside.content }
```
