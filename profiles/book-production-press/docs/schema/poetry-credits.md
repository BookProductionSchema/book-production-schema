<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# poetry-credits

The source of a poem.

| | |
|---|---|
| Element and class | `p.poetry-credits` |
| Kind | paragraph |
| `epub:type` | `credits` |
| `role` | `doc-credits` |
| Word and InDesign style | `Poetry Credits` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.poetry-credits.meaning` | failure | `poetry-credits` (p.poetry-credits) carries epub:type `credits` and role `doc-credits`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |

## CSS

```css
p.poetry-credits {
  font-size: 0.833em;
  text-align: right;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
