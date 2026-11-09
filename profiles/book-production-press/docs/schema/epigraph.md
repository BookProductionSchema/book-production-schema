<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# epigraph

A chapter epigraph, under the chapter title; a quotation of one or more paragraphs and its source.

| | |
|---|---|
| Selector | `section.chapter blockquote.epigraph` |
| Kind | group |
| Within | [`chapter`](chapter.md) |
| `epub:type` | `epigraph` |
| `role` | `doc-epigraph` |
| Feature | `Epigraph`: the first part of the style names of everything within it |
| Code | `<epigraph>` |
| In a manuscript | the code `<epigraph>`, or its members' styles (`Epigraph Text`, `Epigraph Credits`) |

## Structure

- within it: [`epigraph-text`](epigraph-text.md) or [`epigraph-credits`](epigraph-credits.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.epigraph.attribute.epub-type` | failure | `epigraph` (section.chapter blockquote.epigraph) carries epub:type `epigraph`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.epigraph.attribute.role` | failure | `epigraph` (section.chapter blockquote.epigraph) carries role `doc-epigraph`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
blockquote =
  element blockquote { blockquote.attrs, attribute class { bps.class.blockquote }?, blockquote.content }
```
