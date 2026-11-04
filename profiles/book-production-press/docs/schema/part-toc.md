<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# part-toc

A part's own contents list, inside its header.

| | |
|---|---|
| Element and class | `nav.part-toc` |
| Kind | section |
| Word and InDesign style | `Part TOC Title` (opens the section; its heading is `.title`) |
| Section code | `<part-toc>` |
| Outline level in a manuscript | 2 |

## Structure

- sits directly inside [`part`](part.md)
- holds only [`toc-list`](toc-list.md) (its own content model in the grammar)
- carries `aria-label` or `aria-labelledby`

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.part-toc.parents` | failure | `part-toc` (nav.part-toc) sits directly inside `part`. | Book Production Schema base profile (structure) |
| `vocab.part-toc.allowed-children` | failure | `part-toc` (nav.part-toc) holds only `toc-list`. | Book Production Schema base profile (structure) |
| `vocab.part-toc.labelled` | failure | `part-toc` (nav.part-toc) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |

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
