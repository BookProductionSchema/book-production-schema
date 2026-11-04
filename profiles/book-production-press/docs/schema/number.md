<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# number

The label and ordinal together, inside a title.

| | |
|---|---|
| Element and class | `span.number` |
| Kind | character |

## Structure

- contains [`ordinal`](ordinal.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.number.required-children` | failure | `number` (span.number) contains `ordinal`. | Book Production Schema base profile (structure) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
span = element span { span.attrs, attribute class { bps.class.span }?, span.content }
```
