<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# title-proper

The title proper inside a numbered title, beside its number.

| | |
|---|---|
| Element and class | `span.title` |
| Kind | character |
| `epub:type` | `title` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.title-proper.meaning` | failure | `title-proper` (span.title) carries epub:type `title`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
span = element span { span.attrs, attribute class { bps.class.span }?, span.content }
```
