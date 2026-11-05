# pkg.metadata.language

The package states its language well.

## What is examined

`package/@xml:lang` and every `dc:language`.

## Parameters

| Parameter | Default in the base | Meaning |
|---|---|---|
| `allowed` | none (any well-formed tag) | the language tags a house accepts |

## The finding

One finding at the `package` element when it carries no `xml:lang` or one that is not a well-formed BCP 47 tag; one at each `dc:language` that is not well formed, or not in `allowed` when the profile lists it. A missing `dc:language` is the metadata policy's.

## Citation

EPUB 3.3 §5.4 (xml:lang on the package element), §5.5.3.1.3 (the dc:language element); BCP 47.

## Severity

`failure`, weight 2: reading systems choose voices, hyphenation and fonts by it.

## Repair

Give the `package` element an `xml:lang`, and every `dc:language` a well-formed BCP 47 tag (`en`, `en-GB`, `fr-CA`), one of those the profile allows when it lists them.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the `package` element carries no `xml:lang`.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
