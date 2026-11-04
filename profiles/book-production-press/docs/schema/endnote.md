<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# endnote

One endnote, generated from a Word endnote; its first link is a backlink. No role: DPUB-ARIA 1.1 deprecates doc-endnote, and the list's section carries doc-endnotes.

| | |
|---|---|
| Element and class | `li.endnote` |
| Kind | section |
| `epub:type` | `endnote` |
| Section code | `<endnote>` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.endnote.meaning` | failure | `endnote` (li.endnote) carries epub:type `endnote`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |

## CSS

```css
section.endnotes li.endnote,
section.chapter-endnotes li.endnote {
  font-size: 0.833em;
  line-height: 1.3;
  text-indent: 0;
  margin-bottom: 0.5em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
li = element li { attr.common, attr.semantic, attribute class { bps.class.li }?, li.content }
```
