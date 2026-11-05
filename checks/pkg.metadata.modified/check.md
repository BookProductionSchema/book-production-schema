# pkg.metadata.modified

The package states one last-modified date, and it is a real one.

## What is examined

The `meta` elements with `property="dcterms:modified"` and no `refines`.

## Parameters

None.

## The finding

One finding at the second such element when there is more than one; one when the first does not name a real date and time (month 1 to 12, a day the month has, hours below 24) in the form CCYY-MM-DDThh:mm:ssZ. Its absence and its form are the metadata policy's rule `modified`; this check owns what a pattern cannot state.

## Citation

EPUB 3.3 §5.5.5 (last modified date).

## Severity

`failure`, weight 2: the date distinguishes one release from the next.

## Repair

State exactly one `meta property="dcterms:modified"`, a real date and time in UTC in the form `2026-11-03T14:05:00Z`, updated whenever the package changes.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: `dcterms:modified` is `2026-13-45T25:00:00Z`, which has the form and names no date.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
