<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# chapter-references-entry

One work in a chapter's references.

| | |
|---|---|
| Selector | `section.chapter section.chapter-references p.entry` |
| Kind | paragraph |
| Within | [`chapter-references`](chapter-references.md) |
| `epub:type` | `biblioentry` |
| Word and InDesign style | `Chapter References Entry` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.chapter-references-entry.attribute.epub-type` | failure | `chapter-references-entry` (section.chapter section.chapter-references p.entry) carries epub:type `biblioentry`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
