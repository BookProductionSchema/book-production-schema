<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# about-the-author

About the author.

| | |
|---|---|
| Selector | `section.about-the-author` |
| Kind | section |
| `epub:type` | `contributors` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `About the Author`: the first part of the style names of everything within it |
| Code | `<about-the-author>` |
| In a manuscript | `About the Author Title`, or the code `<about-the-author>` |

## Structure

- opens with a heading, one of [`about-the-author-title`](about-the-author-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`about-the-author-title`](about-the-author-title.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.about-the-author.attribute.epub-type` | failure | `about-the-author` (section.about-the-author) carries epub:type `contributors`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.about-the-author.labelled` | failure | `about-the-author` (section.about-the-author) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.about-the-author.heading` | failure | `about-the-author` (section.about-the-author) opens with its heading, one of `about-the-author-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
