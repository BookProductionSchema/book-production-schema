<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# right-to-left

A right-to-left run that carries no character style, followed by a left-to-right mark where needed; a styled run states its direction on its own element.

| | |
|---|---|
| Selector | `span.rtl` |
| Kind | character |
| `dir` | `rtl` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.right-to-left.attribute.dir` | failure | `right-to-left` (span.rtl) carries dir `rtl`. | Book Production Schema vocabulary (attributes) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
span = element span { span.attrs, attribute class { bps.class.span }?, span.content }
```
