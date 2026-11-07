<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# right-to-left

A right-to-left run, followed by a left-to-right mark where needed.

| | |
|---|---|
| Selector | `span.rtl` |
| Kind | character |
| `dir` | `rtl` |
| Word and InDesign style | `RTL` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.right-to-left.attribute.dir` | failure | `right-to-left` (span.rtl) carries dir `rtl`. | Book Production Schema vocabulary (attributes) |
| `struct.dir` | warning | A right-to-left run carries dir="rtl". | WCAG 2.2 1.3.2; DAISY Knowledge Base html/dir |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
span = element span { span.attrs, attribute class { bps.class.span }?, span.content }
```
