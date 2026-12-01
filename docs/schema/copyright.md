<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# copyright

The copyright page; front or back by the house's choice.

| | |
|---|---|
| Selector | `section.copyright` |
| Kind | section |
| `epub:type` | `copyright-page` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Copyright`: the first part of the style names of everything within it |
| Code | `<copyright>` |
| In a manuscript | `Copyright Title`, or the code `<copyright>` |

## Structure

- opens with a heading, one of [`copyright-title`](copyright-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- holds only [`copyright-text`](copyright-text.md) or [`copyright-head`](copyright-head.md) or [`copyright-break`](copyright-break.md) or [`notice`](notice.md) or [`cip`](cip.md) or [`colophon`](colophon.md) or [`columns`](columns.md) or [`pagebreak`](pagebreak.md) (its own content model in the grammar)
- within it: [`copyright-title`](copyright-title.md) or [`copyright-text`](copyright-text.md) or [`copyright-head`](copyright-head.md) or [`copyright-break`](copyright-break.md) or [`notice`](notice.md) or [`copyright-notice`](copyright-notice.md) or [`cip`](cip.md) or [`copyright-cip`](copyright-cip.md) or [`colophon`](colophon.md) or [`copyright-colophon`](copyright-colophon.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.copyright.attribute.epub-type` | failure | `copyright` (section.copyright) carries epub:type `copyright-page`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.copyright.labelled` | failure | `copyright` (section.copyright) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.copyright.allowed` | failure | `copyright` (section.copyright) holds only `copyright-text` or `copyright-head` or `copyright-break` or `notice` or `cip` or `colophon` or `columns` or `pagebreak`. | Book Production Schema vocabulary (structure.allowed); DAISY Knowledge Base navigation/pagebreaks (a page marker stands where its page begins, in any section) |
| `vocab.copyright.heading` | failure | `copyright` (section.copyright) opens with its heading, one of `copyright-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## CSS

```css
section.copyright {
  font-size: 0.833em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
