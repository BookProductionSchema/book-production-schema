<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# title-proper

A caption's title, marked in the caption after its label and its number, which are generated; a caption need have none. The same element is the title proper beside a numbered title's number, where it is generated and never typed.

| | |
|---|---|
| Selector | `span.title` |
| Kind | character |
| `epub:type` | `title` |
| Word and InDesign style | `Caption Title` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.title-proper.attribute.epub-type` | failure | `title-proper` (span.title) carries epub:type `title`. | EPUB 3 Structural Semantics Vocabulary 1.1; EPUB 3.3 Content Documents §2.4 |

## CSS

```css
figcaption.caption span.title {
  font-family: inherit;
  font-size: inherit;
  line-height: inherit;
  font-weight: bold;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
span = element span { span.attrs, attribute class { bps.class.span }?, span.content }
```
