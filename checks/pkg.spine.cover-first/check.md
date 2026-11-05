# pkg.spine.cover-first

The cover comes first, and leaves the reading order when it stands alone.

## What is examined

The spine entry of the document that shows the cover image (the `img` whose `src` resolves to the `cover-image` item).

## Parameters

None.

## The finding

One finding at that `itemref` when it is not the first of the spine; or, when the document holds the cover and nothing else, when it is in the linear reading order. A document that holds the cover and reading content too stays linear: non-linear content must be auxiliary.

## Citation

EPUB 3.3 §5.6.2 (the itemref element, linear); DAISY Knowledge Base, html/cover.

## Severity

`warning`, weight 1: a cover out of place is a poor first page, not an inaccessible one.

## Repair

Make the cover's document the first `itemref` of the spine, and mark it `linear="no"` when it holds the cover and nothing else.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the cover's spine entry moves to the end of the spine.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
