<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# pullquote

A pull quote, repeating text from the page.

| | |
|---|---|
| Element and class | `aside.pullquote` |
| Kind | section |
| `epub:type` | `pullquote` |
| `role` | `doc-pullquote` |
| Word and InDesign style | `Pull Quote` (opens the section; its heading is `.pull-quote`) |
| Section code | `<pullquote>` |
| Outline level in a manuscript | 1 |

## Structure

- carries `aria-label` or `aria-labelledby`

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.pullquote.meaning` | failure | `pullquote` (aside.pullquote) carries epub:type `pullquote` and role `doc-pullquote`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |
| `vocab.pullquote.labelled` | failure | `pullquote` (aside.pullquote) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |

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
