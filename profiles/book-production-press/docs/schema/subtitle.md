<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# subtitle

A section subtitle, inside the section's header.

| | |
|---|---|
| Selector | `p.subtitle` |
| Kind | paragraph |
| `epub:type` | `subtitle` |
| `role` | `doc-subtitle` |
| Word and InDesign style | `Subtitle` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.subtitle.attribute.epub-type` | failure | `subtitle` (p.subtitle) carries epub:type `subtitle`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.subtitle.attribute.role` | failure | `subtitle` (p.subtitle) carries role `doc-subtitle`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |

## CSS

```css
p.subtitle {
  font-family: "Source Sans 3", "Helvetica Neue", Arial, sans-serif;
  font-size: 1.2em;
  margin: 0 0 1.35em 0;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
