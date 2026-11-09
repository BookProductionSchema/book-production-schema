<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# endorsement-credits

Who gave an endorsement.

| | |
|---|---|
| Selector | `section.endorsements p.credits` |
| Kind | paragraph |
| Within | [`endorsements`](endorsements.md) |
| `epub:type` | `credits` |
| `role` | `doc-credits` |
| Word and InDesign style | `Endorsements Credits` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.endorsement-credits.attribute.epub-type` | failure | `endorsement-credits` (section.endorsements p.credits) carries epub:type `credits`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.endorsement-credits.attribute.role` | failure | `endorsement-credits` (section.endorsements p.credits) carries role `doc-credits`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |

## CSS

```css
section.epigraph-page > p.credits,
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
