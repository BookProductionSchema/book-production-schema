<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# section-c

An interior section at the third level; its heading is not wholly italic.

| | |
|---|---|
| Element and class | `section.section` |
| Kind | section |
| Word and InDesign style | `Head C` (opens the section; its heading is `.head-c`) |
| Section code | `<section-c>` |
| Outline level in a manuscript | 4 |

## Structure

- carries `aria-label` or `aria-labelledby`

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.section-a.labelled` | failure | `section-a` (section.section) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |

## CSS

```css
.head-c {
  font-family: "Source Sans 3", "Helvetica Neue", Arial, sans-serif;
  font-weight: bold;
  font-size: 1em;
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
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
