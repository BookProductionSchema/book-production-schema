<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# specification-excerpt

Words quoted from a public specification, with its address in cite and a closing source paragraph naming it.

| | |
|---|---|
| Selector | `blockquote.specification` |
| Kind | group |
| `cite` | present, any value |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Specification`: the first part of the style names of everything within it |
| Code | `<specification-excerpt>` |
| In a manuscript | the code `<specification-excerpt>`, or its members' styles (`Specification Text`) |

## Structure

- within it: [`specification-text`](specification-text.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.specification-excerpt.attribute.cite` | failure | `specification-excerpt` (blockquote.specification) carries cite. | Book Production Schema vocabulary (attributes) |
| `vocab.specification-excerpt.labelled` | failure | `specification-excerpt` (blockquote.specification) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `bpp.specification.cited` | failure | A specification excerpt ends with a source paragraph naming the specification, its version and its section. | Book Production Press style guide (README.md, Quotation) |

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
