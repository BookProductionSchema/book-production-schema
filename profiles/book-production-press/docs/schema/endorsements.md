<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# endorsements

The praise page.

| | |
|---|---|
| Element and class | `section.endorsements` |
| Kind | section |
| `epub:type` | `frontmatter` |
| Word and InDesign style | `Endorsements Title` (opens the section; its heading is `.title`) |
| Section code | `<endorsements>` |
| Outline level in a manuscript | 1 |

## Structure

- carries `aria-label` or `aria-labelledby`

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.endorsements.meaning` | failure | `endorsements` (section.endorsements) carries epub:type `frontmatter`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |
| `vocab.endorsements.labelled` | failure | `endorsements` (section.endorsements) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |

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
