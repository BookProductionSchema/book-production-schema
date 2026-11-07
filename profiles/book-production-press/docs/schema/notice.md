<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# notice

The publisher's notice, within the copyright page.

| | |
|---|---|
| Selector | `section.copyright section.notice` |
| Kind | section |
| Within | [`copyright`](copyright.md) |
| `epub:type` | `notice` |
| `role` | `doc-notice` |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Code | `<notice>` |
| In a manuscript | the code `<notice>`, or a break |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.notice.attribute.epub-type` | failure | `notice` (section.copyright section.notice) carries epub:type `notice`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |
| `vocab.notice.attribute.role` | failure | `notice` (section.copyright section.notice) carries role `doc-notice`. | WAI-ARIA 1.2; DPUB-ARIA 1.1 §4 |
| `vocab.notice.labelled` | failure | `notice` (section.copyright section.notice) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.notice.heading` | failure | `notice` (section.copyright section.notice) has no heading. | Book Production Schema vocabulary (structure.heading) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
