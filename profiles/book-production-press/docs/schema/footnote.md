<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# footnote

A note placed at the foot of the page in print and at the end of the section in EPUB.

| | |
|---|---|
| Element and class | `aside.footnote` |
| Kind | section |
| `epub:type` | `footnote` |
| `role` | `doc-footnote` |
| Word and InDesign style | `Footnote Text` (opens the section; its heading is `.text`) |
| Section code | `<footnote>` |
| Outline level in a manuscript | 1 |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.footnote.meaning` | failure | `footnote` (aside.footnote) carries epub:type `footnote` and role `doc-footnote`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |
| `note.backlink` | failure | A note's first link is a backlink to its reference. | DPUB-ARIA 1.1 doc-backlink; DAISY Knowledge Base html/notes |

## CSS

```css
p.text {
  text-indent: 1.5em;
}

aside.footnote {
  font-size: 0.833em;
  line-height: 1.3;
  text-indent: 0;
  margin: 0.5em 0;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
aside =
  element aside { aside.attrs, attribute class { bps.class.aside }?, aside.content }
```
