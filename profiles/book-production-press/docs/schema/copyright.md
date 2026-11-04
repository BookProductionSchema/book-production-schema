<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# copyright

The copyright page; front or back by the house's choice.

| | |
|---|---|
| Element and class | `section.copyright` |
| Kind | section |
| `epub:type` | `copyright-page` |
| Word and InDesign style | `Copyright Title` (opens the section; its heading is `.title`) |
| Section code | `<copyright>` |
| Outline level in a manuscript | 1 |

## Structure

- holds only [`copyright-text`](copyright-text.md) or [`copyright-head`](copyright-head.md) or [`copyright-break`](copyright-break.md) or [`notice`](notice.md) or [`cip`](cip.md) or [`colophon`](colophon.md) or [`columns`](columns.md) or [`pagebreak`](pagebreak.md) (its own content model in the grammar)
- carries `aria-label` or `aria-labelledby`

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.copyright.meaning` | failure | `copyright` (section.copyright) carries epub:type `copyright-page`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |
| `vocab.copyright.allowed-children` | failure | `copyright` (section.copyright) holds only `copyright-text` or `copyright-head` or `copyright-break` or `notice` or `cip` or `colophon` or `columns` or `pagebreak`. | Book Production Schema base profile (structure) |
| `vocab.copyright.labelled` | failure | `copyright` (section.copyright) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |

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

section.copyright {
  font-size: 0.833em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
