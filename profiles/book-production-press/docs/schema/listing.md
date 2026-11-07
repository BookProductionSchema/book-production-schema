<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# listing

A numbered, captioned code listing: one code listing and its caption, listed with the figures.

| | |
|---|---|
| Selector | `figure.listing` |
| Kind | object |
| Feature | `Listing`: the first part of the style names of everything within it |
| Code | `<listing>` |
| In a manuscript | the code `<listing>`, or its members' styles (`Listing Caption`) |

## Structure

- contains [`listing-caption`](listing-caption.md)
- listed in [`loi`](loi.md)
- within it: [`listing-caption`](listing-caption.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.listing.required` | failure | `listing` (figure.listing) holds `listing-caption`. | Book Production Schema vocabulary (structure.required) |
| `vocab.listing.nav` | failure | `listing` (figure.listing) carries an id, for the `loi` list to point at. | EPUB 3 Structural Semantics Vocabulary loi, lot; DAISY Knowledge Base navigation/toc |
| `bpp.listing.structure` | failure | A listing holds one code listing and a caption, and no image. | Book Production Press style guide (README.md, Code); HTML figure element |

## CSS

```css
figure.listing {
  margin: 1.35em 0;
  page-break-inside: avoid;
  break-inside: avoid;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
figure =
  element figure { figure.attrs, attribute class { bps.class.figure }?, figure.content }
```
