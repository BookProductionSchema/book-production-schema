<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# further-reading

Further reading for a chapter.

| | |
|---|---|
| Selector | `section.chapter section.further-reading` |
| Kind | section |
| Within | [`chapter`](chapter.md) |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Further Reading`: the first part of the style names of everything within it |
| Code | `<further-reading>` |
| In a manuscript | `Further Reading Title`, or the code `<further-reading>` |

## Structure

- opens with a heading, one of [`further-reading-title`](further-reading-title.md)
- within it: [`further-reading-title`](further-reading-title.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.further-reading.labelled` | failure | `further-reading` (section.chapter section.further-reading) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.further-reading.heading` | failure | `further-reading` (section.chapter section.further-reading) opens with its heading, one of `further-reading-title`. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
