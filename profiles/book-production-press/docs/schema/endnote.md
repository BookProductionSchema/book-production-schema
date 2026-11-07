<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# endnote

One endnote, generated from a Word endnote; its first link is a backlink. No role: DPUB-ARIA 1.1 deprecates doc-endnote, and the list's section carries doc-endnotes.

| | |
|---|---|
| Selector | `section.endnotes li.endnote` |
| Kind | group |
| Within | [`endnotes`](endnotes.md) |
| `epub:type` | `endnote` |
| Feature | `Endnote`: the first part of the style names of everything within it |
| Code | `<endnote>` |
| In a manuscript | the code `<endnote>`, or its members' styles (`Endnote Text`) |

## Structure

- within it: [`endnote-text`](endnote-text.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.endnote.attribute.epub-type` | failure | `endnote` (section.endnotes li.endnote) carries epub:type `endnote`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |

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
