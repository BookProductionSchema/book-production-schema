# nav.toc.complete

The contents reaches every spine document.

## What is examined

The `toc` nav's links against each spine document's first `section`, `nav` or `aside` with an id among its `body`'s children.

## Parameters

None.

## The finding

One finding at that first section of each spine document the contents does not link by its file and that fragment (or by the file alone, when the document has no such section). No contents is `nav.toc.present`'s.

## Citation

EPUB Accessibility 1.1 §2.4 (WCAG 2.2 SC 2.4.5, multiple ways); DAISY Knowledge Base, navigation/toc.

## Severity

`failure`, weight 2: a document the contents does not reach can only be read by paging to it.

## Repair

Add a contents link to each spine document the contents misses, to its first section by its file and id (or to the file when it has none).

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the contents loses its link to the last spine document.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
