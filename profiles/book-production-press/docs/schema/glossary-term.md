<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# glossary-term

A glossary term.

| | |
|---|---|
| Selector | `section.glossary dt.term` |
| Kind | paragraph |
| Within | [`glossary`](glossary.md) |
| `role` | `term` |
| Word and InDesign style | `Glossary Term` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.glossary-term.attribute.role` | failure | `glossary-term` (section.glossary dt.term) carries role `term`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |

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
