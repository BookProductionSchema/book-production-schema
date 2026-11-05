# css.version-comment

The house stylesheet says it is the version the profile names.

## What is examined

The first-line comment of each linked house stylesheet (by file name), against the profile's `stylesheets.house.version`.

## Parameters

None.

## The finding

One finding at the stylesheet's first line when its version comment is not the profile's.

## Citation

The profile's `stylesheets.house` (version).

## Severity

`warning`, weight 1: a version mismatch is the commonest sign of a vendor's stale copy.

## Repair

Use the house stylesheet the profile names, whose first line is its version comment. Do not edit the comment to match: a stylesheet that says it is a version it is not is the defect.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the house stylesheet's version comment names version 0.0.0.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
