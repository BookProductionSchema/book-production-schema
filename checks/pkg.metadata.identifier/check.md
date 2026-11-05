# pkg.metadata.identifier

The package's unique identifier resolves, and an ISBN identifier says it is one.

## What is examined

`package/@unique-identifier` against the `id` of every `dc:identifier`; and every `dc:identifier` whose value is an ISBN in some form (ten or thirteen digits, hyphenated or not, or prefixed), which must be a `urn:isbn:` value or be refined by a `meta` with `property="identifier-type"`.

## Parameters

None.

## The finding

One finding at the `package` element when `unique-identifier` names no `dc:identifier`'s id; one at each ISBN identifier that is neither `urn:isbn:` nor refined. A missing `dc:identifier` is the metadata policy's (`pkg.metadata.required`).

## Citation

EPUB 3.3 §5.4 (the package element, unique-identifier); §5.5.3.1.1 (the dc:identifier element; identifier-type refinement).

## Severity

`failure`, weight 3: a reading system and every retailer key the publication by its unique identifier.

## Repair

Make the package's `unique-identifier` the id of a `dc:identifier`, and write an ISBN identifier as `urn:isbn:9780000000019` (or refine it with `identifier-type`).

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: `package/@unique-identifier` names an id no `dc:identifier` has.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
