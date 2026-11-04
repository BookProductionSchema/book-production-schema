<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# glossary-definition

A glossary term's definition.

| | |
|---|---|
| Element and class | `dd.definition` |
| Kind | paragraph |
| `role` | `definition` |
| Word and InDesign style | `Glossary Definition` |
| Feature | inside `.glossary` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.glossary-definition.meaning` | failure | `glossary-definition` (dd.definition) carries role `definition`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |

## CSS

```css
section.glossary > dl > dd.definition {
  margin: 0 0 0.5em 1.5em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
dd = element dd { attr.common, attr.semantic, attribute class { bps.class.dd }?, li.content }
```
