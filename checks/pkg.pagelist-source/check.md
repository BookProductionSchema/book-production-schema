# pkg.pagelist-source

A page list exactly when the package says where its pages come from.

## What is examined

The navigation document's `page-list` nav against the package's declaration of its pagination source: a `dc:source` refined by `meta property="source-of"` with the value `pagination` (EPUB 3.3), or `a11y:pageBreakSource`.

## Parameters

None.

## The finding

One finding at the `metadata` element when there is a page list and no declared source, or a declared source and no page list.

## Citation

EPUB 3.3 §5.5.6 (source-of, pagination); EPUB Accessibility 1.1 §3.4.1 (page navigation); DAISY Knowledge Base, navigation/pagesrc.

## Severity

`failure`, weight 2: page numbers cited from print are useless without knowing which print.

## Repair

When the book has a page list, say where its pages come from (`dc:source` with a `source-of` refinement of `pagination`, naming the print edition); when it has none, remove the declared source.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the `dc:source` and the `source-of` refinement are removed; the page list stays.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
