<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# number

The label and ordinal together, inside a title.

| | |
|---|---|
| Selector | `span.number` |
| Kind | character |

## Structure

- contains [`ordinal`](ordinal.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.number.required` | failure | `number` (span.number) holds `ordinal`. | Book Production Schema vocabulary (structure.required) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
span = element span { span.attrs, attribute class { bps.class.span }?, span.content }
```
