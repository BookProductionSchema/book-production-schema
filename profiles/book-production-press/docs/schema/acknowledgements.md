<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# acknowledgements

The acknowledgements.

| | |
|---|---|
| Element and class | `section.acknowledgements` |
| Kind | section |
| `epub:type` | `acknowledgments` |
| `role` | `doc-acknowledgments` |
| Word and InDesign style | `Acknowledgements Title` (opens the section; its heading is `.title`) |
| Section code | `<acknowledgements>` |
| Outline level in a manuscript | 1 |

## Structure

- carries `aria-label` or `aria-labelledby`

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.acknowledgements.meaning` | failure | `acknowledgements` (section.acknowledgements) carries epub:type `acknowledgments` and role `doc-acknowledgments`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |
| `vocab.acknowledgements.labelled` | failure | `acknowledgements` (section.acknowledgements) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |

## CSS

```css
.title {
  font-family: "Source Sans 3", "Helvetica Neue", Arial, sans-serif;
  font-weight: bold;
  font-size: 1.44em;
  line-height: 1.2;
  text-align: left;
  text-indent: 0;
  margin: 1.5em 0 0.5em 0;
  page-break-after: avoid;
  break-after: avoid;
  -webkit-hyphens: manual;
  hyphens: manual;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
