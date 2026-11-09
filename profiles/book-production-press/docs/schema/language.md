<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# language

A run in another language than its surroundings that carries no character style; a styled run states its language on its own element. From a manuscript, a run's proofing language is kept only where it differs from the document's language.

| | |
|---|---|
| Selector | `span.lang` |
| Kind | character |
| `lang` | a value of the `language` set |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.language.attribute.lang` | failure | `language` (span.lang) carries lang with a value of the set `language`. | BCP 47; WCAG 2.2 3.1.2; EPUB 3.3 Content Documents §2.4.3 |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
span = element span { span.attrs, attribute class { bps.class.span }?, span.content }
```
