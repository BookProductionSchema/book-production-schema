<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# pagebreak

The print page marker, empty, labelled with the bare folio. Produced by the return path, never typed.

| | |
|---|---|
| Selector | `span.pagebreak` |
| Kind | character |
| `epub:type` | `pagebreak` |
| `role` | `doc-pagebreak` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Severity | warning |

## Structure

- stands at the beginning of the page it names, numbered as the page that is starting: before the first of that page's content, and before a heading where the page begins with one, as the first thing in the heading's section, never inside the heading (DAISY Knowledge Base, navigation/pagebreaks)
- admitted in every section, wherever a page begins in it, whatever the section's own list of what it holds

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.pagebreak.attribute.epub-type` | warning | `pagebreak` (span.pagebreak) carries epub:type `pagebreak`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.pagebreak.attribute.role` | warning | `pagebreak` (span.pagebreak) carries role `doc-pagebreak`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.pagebreak.labelled` | warning | `pagebreak` (span.pagebreak) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
span = element span { span.attrs, attribute class { bps.class.span }?, span.content }
```
