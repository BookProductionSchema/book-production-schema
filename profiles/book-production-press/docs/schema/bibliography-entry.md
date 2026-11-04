<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# bibliography-entry

One work cited.

| | |
|---|---|
| Element and class | `p.entry` |
| Kind | paragraph |
| `epub:type` | `biblioentry` |
| Word and InDesign style | `Bibliography Entry` |
| Feature | inside `.bibliography` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.bibliography-entry.meaning` | failure | `bibliography-entry` (p.entry) carries epub:type `biblioentry`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
