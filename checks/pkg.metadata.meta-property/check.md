# pkg.metadata.meta-property

Every metadata property is from a known vocabulary.

## What is examined

The `property` attribute of every `meta` element.

## Parameters

None.

## The finding

One finding at each `meta` whose unprefixed property is not one EPUB 3.3 reserves (`alternate-script`, `authority`, `belongs-to-collection`, `collection-type`, `display-seq`, `file-as`, `group-position`, `identifier-type`, `meta-auth`, `role`, `source-of`, `term`, `title-type`), and at each whose prefix is neither reserved (`a11y`, `dcterms`, `marc`, `media`, `onix`, `rendition`, `schema`, `xsd`, `msv`, `prism`) nor declared in `package/@prefix`.

## Citation

EPUB 3.3 §5.5.1 (vocabulary association mechanisms); Appendix D.1 (reserved prefixes) and D.3 (meta properties vocabulary).

## Severity

`failure`, weight 2: an unknown property is an error to EPUB 3.3 and means nothing to a reading system.

## Repair

Use only properties EPUB 3.3 reserves, or prefixed properties whose prefix the package declares (`schema:`, `dcterms:`, `a11y:` are reserved already). Drop or prefix a made-up property.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the metadata gains `meta property="pagecount"`, an unprefixed property no vocabulary reserves.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
