<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# index-entry

An index entry: its text, its locators, and the subentries nested in it as a list.

| | |
|---|---|
| Selector | `section.index li.entry` |
| Kind | group |
| Within | [`index`](index.md) |
| `epub:type` | `index-entry` |
| Code | `<index-entry>` |
| In a manuscript | the code `<index-entry>` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.index-entry.attribute.epub-type` | failure | `index-entry` (section.index li.entry) carries epub:type `index-entry`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |

## CSS

```css
section.index li.entry {
  margin-left: 1em;
  text-indent: -1em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
li = element li { attr.common, attr.semantic, attribute class { bps.class.li }?, li.content }
```
