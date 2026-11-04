<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# chapter

A chapter; a numbered chapter's title carries the number group.

| | |
|---|---|
| Element and class | `section.chapter` |
| Kind | section |
| `epub:type` | `chapter` |
| `role` | `doc-chapter` |
| Word and InDesign style | `Chapter Title` (opens the section; its heading is `.title`) |
| Section code | `<chapter>` |
| Outline level in a manuscript | 1 |
| Severity | failure |

## Structure

- its heading is an `h1`
- carries `aria-label` or `aria-labelledby`

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.chapter.meaning` | failure | `chapter` (section.chapter) carries epub:type `chapter` and role `doc-chapter`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |
| `vocab.chapter.heading-level` | failure | `chapter` (section.chapter) has an h1 heading. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings |
| `vocab.chapter.labelled` | failure | `chapter` (section.chapter) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |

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

section.chapter > h1.title,
section.chapter > header > h1.title,
section.appendix > h1.title,
section.appendix > header > h1.title {
  font-family: "Source Sans 3", "Helvetica Neue", Arial, sans-serif;
  font-weight: bold;
  font-size: 1.728em;
  line-height: 1.2;
  text-align: left;
  text-indent: 0;
  margin: 1.5em 0 0.5em 0;
  page-break-after: avoid;
  break-after: avoid;
  -webkit-hyphens: manual;
  hyphens: manual;
  margin-top: 2em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
