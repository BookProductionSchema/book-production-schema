<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# epigraph-credits

The source of a chapter epigraph.

| | |
|---|---|
| Selector | `section.chapter blockquote.epigraph p.credits` |
| Kind | paragraph |
| Within | [`epigraph`](epigraph.md) |
| `epub:type` | `credits` |
| `role` | `doc-credits` |
| Word and InDesign style | `Epigraph Credits` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.epigraph-credits.attribute.epub-type` | failure | `epigraph-credits` (section.chapter blockquote.epigraph p.credits) carries epub:type `credits`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.epigraph-credits.attribute.role` | failure | `epigraph-credits` (section.chapter blockquote.epigraph p.credits) carries role `doc-credits`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |

## CSS

```css
blockquote.epigraph > p.credits {
  text-align: right;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
