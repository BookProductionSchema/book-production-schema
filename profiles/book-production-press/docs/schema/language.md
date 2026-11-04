<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# language

A run in another language than its surroundings.

| | |
|---|---|
| Element and class | `span.lang` |
| Kind | character |
| Word and InDesign style | `Lang` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `struct.lang.spans` | warning | A language run carries lang and xml:lang, equal. | WCAG 2.2 3.1.2; DAISY Knowledge Base html/lang |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
span = element span { span.attrs, attribute class { bps.class.span }?, span.content }
```
