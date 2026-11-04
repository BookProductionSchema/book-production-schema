<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# listing

A numbered, captioned code listing: one code listing and its caption, listed with the figures.

| | |
|---|---|
| Element and class | `figure.listing` |
| Kind | object |
| Word and InDesign style | `Listing Caption` (the caption, `p.caption`) |

## Structure

- a member of the generated list: illustrations

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.listing.list-membership` | failure | `listing` (figure.listing) carries an id, for the list of illustrations to point at. | EPUB 3 Structural Semantics Vocabulary loi, lot; DAISY Knowledge Base navigation/toc |
| `bpp.listing.structure` | failure | A listing holds one code listing and a caption, and no image. | Book Production Press style guide (README.md, Code); HTML figure element |

## CSS

```css
figure.listing {
  margin: 1.35em 0;
  page-break-inside: avoid;
  break-inside: avoid;
}

figure.listing > figcaption > p.caption {
  font-family: "Source Sans 3", "Helvetica Neue", Arial, sans-serif;
  font-size: 0.833em;
  line-height: 1.3;
  text-indent: 0;
  margin: 0.5em 0 0 0;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
figure =
  element figure { figure.attrs, attribute class { bps.class.figure }?, figure.content }
```
