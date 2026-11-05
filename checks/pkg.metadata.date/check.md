# pkg.metadata.date

The package states one publication date, in W3C-DTF.

## What is examined

The `dc:date` elements.

## Parameters

None.

## The finding

One finding at the `metadata` element when there is none; one at the first when it is not a W3C-DTF date (`YYYY`, `YYYY-MM`, `YYYY-MM-DD` or a date and time); one at each further `dc:date`.

## Citation

EPUB 3.3 §5.5.3.2 (the dc:date element: at most one, W3C-DTF).

## Severity

`warning`, weight 1: retailers read the date, but a publication without one is valid.

## Repair

State exactly one `dc:date`, the publication date, in W3C-DTF form: `2026`, `2026-11` or `2026-11-03`.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the metadata states `dc:date` twice.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
