<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# notice

The publisher's notice, within the copyright page.

| | |
|---|---|
| Element and class | `section.notice` |
| Kind | section |
| `epub:type` | `notice` |
| `role` | `doc-notice` |
| Word and InDesign style | `Copyright Notice` (opens the section; its heading is `.notice`) |
| Section code | `<notice>` |
| Outline level in a manuscript | 2 |

## Structure

- sits directly inside [`copyright`](copyright.md)
- carries `aria-label` or `aria-labelledby`

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.notice.meaning` | failure | `notice` (section.notice) carries epub:type `notice` and role `doc-notice`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |
| `vocab.notice.parents` | failure | `notice` (section.notice) sits directly inside `copyright`. | Book Production Schema base profile (structure) |
| `vocab.notice.labelled` | failure | `notice` (section.notice) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |

## CSS

```css
aside.box,
aside.tip,
aside.notice,
aside.warning,
aside.learning-objectives,
aside.learning-outcomes,
aside.practice,
aside.case-study {
  margin: 1.35em 0;
  padding: 0.5em 0;
  border-top: 1px solid currentColor;
  border-bottom: 1px solid currentColor;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
section =
  element section { section.attrs, attribute class { bps.class.section }?, section.content }
```
