<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# toc

The contents.

| | |
|---|---|
| Element and class | `nav.toc` |
| Kind | section |
| `epub:type` | `toc` |
| `role` | `doc-toc` |
| Word and InDesign style | `TOC Title` (opens the section; its heading is `.title`) |
| Section code | `<toc>` |
| Outline level in a manuscript | 1 |

## Structure

- contains [`toc-list`](toc-list.md)
- holds only [`toc-list`](toc-list.md) (its own content model in the grammar)
- carries `aria-label` or `aria-labelledby`

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.toc.meaning` | failure | `toc` (nav.toc) carries epub:type `toc` and role `doc-toc`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |
| `vocab.toc.required-children` | failure | `toc` (nav.toc) contains `toc-list`. | Book Production Schema base profile (structure) |
| `vocab.toc.allowed-children` | failure | `toc` (nav.toc) holds only `toc-list`. | Book Production Schema base profile (structure) |
| `vocab.toc.labelled` | failure | `toc` (nav.toc) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |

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
nav =
  element nav { nav.attrs, attribute class { bps.class.nav }?, nav.content }
```
