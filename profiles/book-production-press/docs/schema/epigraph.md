<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# epigraph

A book epigraph.

| | |
|---|---|
| Element and class | `section.epigraph` |
| Kind | section |
| `epub:type` | `epigraph` |
| `role` | `doc-epigraph` |
| Word and InDesign style | `Epigraph Text` (opens the section; its heading is `.text`) |
| Section code | `<epigraph>` |
| Outline level in a manuscript | 1 |

## Structure

- carries `aria-label` or `aria-labelledby`

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.epigraph.meaning` | failure | `epigraph` (section.epigraph) carries epub:type `epigraph` and role `doc-epigraph`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |
| `vocab.epigraph.labelled` | failure | `epigraph` (section.epigraph) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |

## CSS

```css
p.text {
  text-indent: 1.5em;
}

section.dedication > p.text,
section.epigraph > p.text {
  font-style: italic;
  text-align: center;
  margin: 3em 1.5em 0 1.5em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
