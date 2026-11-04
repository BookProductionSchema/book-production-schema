<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# chapter-references

A chapter's references.

| | |
|---|---|
| Element and class | `section.chapter-references` |
| Kind | section |
| `epub:type` | `bibliography` |
| `role` | `doc-bibliography` |
| Word and InDesign style | `Chapter References Title` (opens the section; its heading is `.title`) |
| Section code | `<chapter-references>` |
| Outline level in a manuscript | 2 |

## Structure

- sits directly inside [`chapter`](chapter.md)
- carries `aria-label` or `aria-labelledby`

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.chapter-references.meaning` | failure | `chapter-references` (section.chapter-references) carries epub:type `bibliography` and role `doc-bibliography`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |
| `vocab.chapter-references.parents` | failure | `chapter-references` (section.chapter-references) sits directly inside `chapter`. | Book Production Schema base profile (structure) |
| `vocab.chapter-references.labelled` | failure | `chapter-references` (section.chapter-references) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |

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
