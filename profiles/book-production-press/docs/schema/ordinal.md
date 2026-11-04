<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# ordinal

The generated number of a title or caption. Generated, never typed.

| | |
|---|---|
| Element and class | `span.ordinal` |
| Kind | character |
| `epub:type` | `ordinal` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.ordinal.meaning` | failure | `ordinal` (span.ordinal) carries epub:type `ordinal`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
span = element span { span.attrs, attribute class { bps.class.span }?, span.content }
```
