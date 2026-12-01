<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# part-toc

A part's own contents list, inside its header.

| | |
|---|---|
| Selector | `section.part nav.part-toc` |
| Kind | section |
| Within | [`part`](part.md) |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Part TOC`: the first part of the style names of everything within it |
| Code | `<part-toc>` |
| In a manuscript | `Part TOC Title`, or the code `<part-toc>` |

## Structure

- may open with a heading, one of [`part-toc-title`](part-toc-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- holds only [`toc-list`](toc-list.md) (its own content model in the grammar), and a page marker ([`pagebreak`](pagebreak.md)) wherever a page begins in it
- within it: [`part-toc-title`](part-toc-title.md) or [`part-toc-list`](part-toc-list.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.part-toc.labelled` | failure | `part-toc` (section.part nav.part-toc) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.part-toc.allowed` | failure | `part-toc` (section.part nav.part-toc) holds only `toc-list`. | Book Production Schema vocabulary (structure.allowed); DAISY Knowledge Base navigation/pagebreaks (a page marker stands where its page begins, in any section) |
| `vocab.part-toc.heading` | failure | `part-toc` (section.part nav.part-toc) opens with its heading, one of `part-toc-title`, when it has one. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
nav =
  element nav { nav.attrs, attribute class { bps.class.nav }?, nav.content }
```
