# nav.toc.targets

Every navigation link goes somewhere, and a contents link goes to a section.

## What is examined

Every link of every nav of the navigation document.

## Parameters

None.

## The finding

One finding at each link whose file the container does not hold, or whose fragment its document does not have; and at each contents link whose target is not a `section`, `nav`, `aside` or `body` (a heading, most often).

## Citation

EPUB 3.3 §7.3 (the navigation document's content model); DAISY Knowledge Base, navigation/toc.

## Severity

`failure`, weight 2: a broken link strands the reader.

## Repair

Point each navigation link at a file the container holds and an id its document has; point each contents link at the section (or `nav`, `aside`, `body`) itself, not at its heading.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the contents' last link names a fragment its document does not have.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
