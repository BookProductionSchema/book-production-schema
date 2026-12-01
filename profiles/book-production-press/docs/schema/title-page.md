<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# title-page

The title page: title, subtitle, edition, authors, publisher.

| | |
|---|---|
| Selector | `section.title-page` |
| Kind | section |
| `epub:type` | `titlepage` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Title Page`: the first part of the style names of everything within it |
| Code | `<title-page>` |
| In a manuscript | `Title Page Title`, or the code `<title-page>` |

## Structure

- opens with a heading, one of [`title-page-title`](title-page-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`title-page-title`](title-page-title.md) or [`title-page-edition`](title-page-edition.md) or [`title-page-publisher`](title-page-publisher.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.title-page.attribute.epub-type` | failure | `title-page` (section.title-page) carries epub:type `titlepage`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.title-page.labelled` | failure | `title-page` (section.title-page) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.title-page.heading` | failure | `title-page` (section.title-page) opens with its heading, one of `title-page-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## CSS

```css
section.title-page {
  text-align: center;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
