# css.vendor-extra

A document links at most one stylesheet besides the house's.

## What is examined

The `link rel="stylesheet"` elements of each spine document, the house and fonts stylesheets (by file name) set aside.

## Parameters

None.

## The finding

One finding at the second extra `link` of each document that links more than one stylesheet besides the house and fonts sheets.

## Citation

The profile's `stylesheets.vendor` (one additional stylesheet).

## Severity

`failure`, weight 1: a second extra sheet overrides the house's without the house knowing.

## Repair

Link the house stylesheet, its fonts stylesheet, and at most one other; merge any further stylesheets into that one.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the first spine document links two extra stylesheets.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
