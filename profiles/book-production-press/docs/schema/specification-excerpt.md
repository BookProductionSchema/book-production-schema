<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# specification-excerpt

Words quoted from a public specification, with its address in cite and a closing source paragraph naming it.

| | |
|---|---|
| Element and class | `blockquote.specification` |
| Kind | section |
| Word and InDesign style | `Specification Excerpt` (opens the section; its heading is `.excerpt`) |
| Section code | `<specification-excerpt>` |
| Outline level in a manuscript | 1 |

## Structure

- carries `aria-label` or `aria-labelledby`

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.specification-excerpt.labelled` | failure | `specification-excerpt` (blockquote.specification) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `bpp.specification.cited` | failure | A specification excerpt gives its address in cite and ends with a source paragraph naming it. | Book Production Press style guide (README.md, Quotation) |

## CSS

```css
blockquote.specification {
  font-family: "Source Sans 3", "Helvetica Neue", Arial, sans-serif;
  margin: 1.35em 1.5em;
  max-width: 33em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
blockquote =
  element blockquote { blockquote.attrs, attribute class { bps.class.blockquote }?, blockquote.content }
```
