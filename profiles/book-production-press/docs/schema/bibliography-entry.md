<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# bibliography-entry

One work cited.

| | |
|---|---|
| Selector | `section.bibliography p.entry` |
| Kind | paragraph |
| Within | [`bibliography`](bibliography.md) |
| `epub:type` | `biblioentry` |
| Word and InDesign style | `Bibliography Entry` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.bibliography-entry.attribute.epub-type` | failure | `bibliography-entry` (section.bibliography p.entry) carries epub:type `biblioentry`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
