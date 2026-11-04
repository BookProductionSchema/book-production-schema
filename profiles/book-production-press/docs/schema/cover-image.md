<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# cover-image

The cover image, in a paragraph of the cover document.

| | |
|---|---|
| Element and class | `img.cover` |
| Kind | object |
| `epub:type` | `cover` |
| `role` | `doc-cover` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.cover-image.meaning` | failure | `cover-image` (img.cover) carries epub:type `cover` and role `doc-cover`. | EPUB 3 Structural Semantics Vocabulary 1.1; DPUB-ARIA 1.1 §4; EPUB 3.3 Content Documents §2.4 |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
img = element img { img.attrs, attribute class { bps.class.img }?, img.content }
```
