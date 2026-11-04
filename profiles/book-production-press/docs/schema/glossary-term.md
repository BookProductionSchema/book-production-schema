<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# glossary-term

A glossary term.

| | |
|---|---|
| Element and class | `dt.term` |
| Kind | paragraph |
| `role` | `term` |
| Word and InDesign style | `Glossary Term` |
| Feature | inside `.glossary` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.glossary-term.meaning` | failure | `glossary-term` (dt.term) carries role `term`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |

## CSS

```css
section.glossary > dl > dt.term {
  font-weight: bold;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
dt = element dt { attr.common, attr.semantic, attribute class { bps.class.dt }?, inline* }
```
