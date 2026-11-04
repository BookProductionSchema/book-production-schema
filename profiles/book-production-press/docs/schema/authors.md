<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# authors

One author line of a section or the title page.

| | |
|---|---|
| Element and class | `p.authors` |
| Kind | paragraph |
| `epub:type` | `contributors` |
| Word and InDesign style | `Authors` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.authors.meaning` | failure | `authors` (p.authors) carries epub:type `contributors`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |

## CSS

```css
p.authors {
  font-family: "Source Sans 3", "Helvetica Neue", Arial, sans-serif;
  margin: 0 0 1.35em 0;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
