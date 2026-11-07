<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# source

A source line.

| | |
|---|---|
| Selector | `p.source` |
| Kind | paragraph |
| `epub:type` | `credits` |
| `role` | `doc-credits` |
| Word and InDesign style | `Source` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.source.attribute.epub-type` | failure | `source` (p.source) carries epub:type `credits`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.source.attribute.role` | failure | `source` (p.source) carries role `doc-credits`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |

## CSS

```css
p.source {
  font-size: 0.833em;
  text-align: right;
}

blockquote.specification > p.source {
  margin-top: 0.5em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
