<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# glossary-definition

A glossary term's definition.

| | |
|---|---|
| Selector | `section.glossary dd.definition` |
| Kind | paragraph |
| Within | [`glossary`](glossary.md) |
| `role` | `definition` |
| Word and InDesign style | `Glossary Definition` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.glossary-definition.attribute.role` | failure | `glossary-definition` (section.glossary dd.definition) carries role `definition`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |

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
