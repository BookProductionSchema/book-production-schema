<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# pagebreak

The print page marker, empty, labelled with the bare folio. Produced by the return path, never typed.

| | |
|---|---|
| Element and class | `span.pagebreak` |
| Kind | character |
| `epub:type` | `pagebreak` |
| `role` | `doc-pagebreak` |
| Severity | warning |

## Structure

- carries `aria-label` or `aria-labelledby`

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.pagebreak.meaning` | warning | `pagebreak` (span.pagebreak) carries epub:type `pagebreak` and role `doc-pagebreak`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |
| `vocab.pagebreak.labelled` | warning | `pagebreak` (span.pagebreak) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
span = element span { span.attrs, attribute class { bps.class.span }?, span.content }
```
