<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# footnote

A note placed at the foot of the page in print and at the end of the section in EPUB.

| | |
|---|---|
| Selector | `aside.footnote` |
| Kind | section |
| `epub:type` | `footnote` |
| `role` | `doc-footnote` |
| Feature | `Footnote`: the first part of the style names of everything within it |
| Code | `<footnote>` |
| In a manuscript | the code `<footnote>`, or a break |

## Structure

- within it: [`footnote-text`](footnote-text.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.footnote.attribute.epub-type` | failure | `footnote` (aside.footnote) carries epub:type `footnote`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.footnote.attribute.role` | failure | `footnote` (aside.footnote) carries role `doc-footnote`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.footnote.heading` | failure | `footnote` (aside.footnote) has no heading. | Book Production Schema vocabulary (structure.heading) |
| `note.backlink` | failure | A note's first link is a backlink to its reference. | DPUB-ARIA 1.1 doc-backlink; DAISY Knowledge Base html/notes |

## CSS

```css
aside.footnote {
  font-size: 0.833em;
  line-height: 1.3;
  text-indent: 0;
  margin: 0.5em 0;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
aside =
  element aside { aside.attrs, attribute class { bps.class.aside }?, aside.content }
```
