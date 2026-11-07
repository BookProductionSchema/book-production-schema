<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# figure-credits

The credit line of a figure.

| | |
|---|---|
| Selector | `figure.figure p.credits` |
| Kind | paragraph |
| Within | [`figure`](figure.md) |
| `epub:type` | `credits` |
| `role` | `doc-credits` |
| Word and InDesign style | `Figure Credits` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.figure-credits.attribute.epub-type` | failure | `figure-credits` (figure.figure p.credits) carries epub:type `credits`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.figure-credits.attribute.role` | failure | `figure-credits` (figure.figure p.credits) carries role `doc-credits`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |

## CSS

```css
figure.figure > p.credits,
figure.figure > p.note,
figure.table > p.credits,
figure.table > p.note {
  font-family: "Source Sans 3", "Helvetica Neue", Arial, sans-serif;
  font-size: 0.833em;
  line-height: 1.3;
  text-indent: 0;
  margin: 0.5em 0 0 0;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
