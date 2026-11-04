<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# part

A part. In the base, parts and chapters stand side by side at the top level and the nav nests chapters under parts (flat hierarchy).

| | |
|---|---|
| Element and class | `section.part` |
| Kind | section |
| `epub:type` | `part` |
| `role` | `doc-part` |
| Word and InDesign style | `Part Title` (opens the section; its heading is `.title`) |
| Section code | `<part>` |
| Outline level in a manuscript | 1 |
| Severity | failure |

## Structure

- its heading is an `h1`
- carries `aria-label` or `aria-labelledby`

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.part.meaning` | failure | `part` (section.part) carries epub:type `part` and role `doc-part`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |
| `vocab.part.heading-level` | failure | `part` (section.part) has an h1 heading. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings |
| `vocab.part.labelled` | failure | `part` (section.part) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |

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

section.part {
  text-align: center;
}

section.part > h1.title,
section.part > header > h1.title {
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
  text-align: center;
  margin-top: 3em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
