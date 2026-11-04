<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# epigraph-credits

The source of an epigraph.

| | |
|---|---|
| Element and class | `p.credits` |
| Kind | paragraph |
| `epub:type` | `credits` |
| `role` | `doc-credits` |
| Word and InDesign style | `Epigraph Credits` |
| Feature | inside `.epigraph` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.epigraph-credits.meaning` | failure | `epigraph-credits` (p.credits) carries epub:type `credits` and role `doc-credits`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |

## CSS

```css
section.epigraph > p.credits,
section.endorsements > p.credits {
  text-align: right;
  margin-bottom: 1.35em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
