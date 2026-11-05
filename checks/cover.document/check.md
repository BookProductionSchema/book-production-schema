# cover.document

A spine document shows the cover image, marked as the cover, alone in its section.

## What is examined

The `img` elements of the spine's documents whose `src` resolves to the `cover-image` item.

## Parameters

None.

## The finding

One finding at the `cover-image` item when no document shows it; one at the `img` when it lacks `epub:type="cover"` or `role="doc-cover"`; one at its section when that section holds another image. No cover image is `cover.manifest`'s.

## Citation

EPUB Structural Semantics Vocabulary (cover); DPUB-ARIA 1.1 (doc-cover); DAISY Knowledge Base, html/cover.

## Severity

`failure`, weight 2: assistive technology announces the cover by its role.

## Repair

Put the cover image in its own spine document (or its own first section), in `section.cover > p.cover-image > img`, and give the `img` both `epub:type="cover"` and `role="doc-cover"`. Move any other image out of that section.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the cover's `img` loses its `epub:type` and its `role`.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
