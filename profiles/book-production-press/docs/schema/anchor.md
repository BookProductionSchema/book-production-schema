<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# anchor

A link target that is a point and not an element, with the id a link names and no content: a Word bookmark, an InDesign hyperlink destination. With bps:unit it is a point in a reference scheme, and with a role of start or end the place a numbered unit that crosses structure starts or ends.

| | |
|---|---|
| Selector | `span.anchor` |
| Kind | character |
| `id` | present, any value |
| Severity | warning |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.anchor.attribute.id` | warning | `anchor` (span.anchor) carries id. | Book Production Schema vocabulary (attributes) |
| `link.anchor.empty` | warning | An anchor is a point, so it holds no content. | HTML (the id attribute, a fragment's target); Book Production Schema vocabulary §1 (lossless round trip: a bookmark and a hyperlink destination are points) |

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
span = element span { span.attrs, attribute class { bps.class.span }?, span.content }
```
