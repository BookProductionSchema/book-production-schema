# cover.manifest

The publication declares one cover image.

## What is examined

The manifest items whose `properties` holds `cover-image`.

## Parameters

None.

## The finding

One finding at the `manifest` element when no item carries it; one at each further item that does; one at the item when it is not an image media type, or names a file the container does not hold.

## Citation

EPUB 3.3 Appendix D.6.1 (the cover-image property).

## Severity

`failure`, weight 3: every retailer and reading system finds the cover by it.

## Repair

Declare exactly one manifest item with `properties="cover-image"`, pointing at an image file that is in the container with an image media type. Remove the property from any other item.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the cover image's item no longer carries `cover-image`.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
