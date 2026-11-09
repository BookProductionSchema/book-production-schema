<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# poetry-credits

The source of a poem.

| | |
|---|---|
| Selector | `div.poetry p.credits` |
| Kind | paragraph |
| Within | [`poetry`](poetry.md) |
| `epub:type` | `credits` |
| `role` | `doc-credits` |
| Word and InDesign style | `Poetry Credits` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.poetry-credits.attribute.epub-type` | failure | `poetry-credits` (div.poetry p.credits) carries epub:type `credits`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.poetry-credits.attribute.role` | failure | `poetry-credits` (div.poetry p.credits) carries role `doc-credits`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |

## CSS

```css
div.poetry > p.credits {
  font-size: 0.833em;
  text-align: right;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
