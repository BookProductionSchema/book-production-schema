# nav.toc.hierarchy

The contents nests chapters under their parts.

## What is examined

The top-level sections of the spine's documents, in reading order, against the `toc` nav's nesting: a chapter that follows a part, with only chapters between, belongs to it, although the content sets the two side by side.

## Parameters

None.

## The finding

One finding at the contents link of each such chapter that is not nested under its part's link. Chapters or parts the contents does not link are `nav.toc.complete`'s.

## Citation

DAISY Knowledge Base, navigation/toc; EPUB 3.3 §7.3 (nested lists).

## Severity

`warning`, weight 1: a flat contents loses the book's shape but still reaches everything.

## Repair

Nest each chapter's contents link inside the list item of the part it belongs to (`li > a` for the part, then an `ol` of its chapters).

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the chapter's contents entry is moved out from under its part.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
