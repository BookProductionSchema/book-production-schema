# pkg.metadata.claims-vs-findings

What the accessibility metadata claims, the content bears out.

## What is examined

The `schema:accessibilityFeature` values against the spine's documents and Ace's findings over the same EPUB.

## Parameters

None.

## The finding

One finding at the claim, when `pageBreakMarkers` is claimed and no document has a page break; `MathML` and no document has MathML; `index` and the publication has no index; `alternativeText` and an image has no `alt`, or Ace reports `image-alt` or `epub-cover-alt`.

## Citation

EPUB Accessibility 1.1 §2.2 (discovery metadata); DAISY Knowledge Base, metadata/schema.org/accessibilityFeature.

## Severity

`failure`, weight 2: a false claim misleads the reader who searches by it.

## Repair

Make the claim and the content agree: either fix the content (add the alternative text, the page breaks, the index the metadata promises) or remove the claim it does not bear out. Never keep a claim the book does not meet.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the metadata claims `MathML` and every MathML element is removed.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
