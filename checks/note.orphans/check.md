# note.orphans

Every note is referenced from the text, and every note reference reaches a note.

## What is examined

The documents of the reading order (the spine without the navigation document). A note is an element with `epub:type` `footnote` or `endnote`, or `role` `doc-footnote` or `doc-endnote`. A note reference is an `a` with `epub:type` `noteref` or `role` `doc-noteref`; its `href` is resolved against its document to a file and a fragment. A reference whose target does not exist is `link.internal.resolve`'s, and is not examined here. Whether notes are numbered in order, and where numbering restarts, is not examined.

## Parameters

None.

## The finding

One finding at each note that no note reference targets (a note with no id cannot be targeted), and one at each note reference whose target exists but is not a note.

## Citation

DPUB-ARIA 1.1 (`doc-noteref`, `doc-footnote`) and the EPUB 3 Structural Semantics Vocabulary 1.1 (`noteref`, `footnote`, `endnote`); DAISY Knowledge Base, html/notes: a reading system shows a note when its reference is followed, so a note with no reference is unreachable from the text, and a reference to something else pops up the wrong content.

## Severity

`warning`, weight 1: the text reads, but a note is lost or misplaced.

## Repair

Link each note from its place in the text with a note reference (`<a epub:type="noteref" role="doc-noteref" href="#note-id">`), or remove a note the text no longer refers to; point each note reference at the note itself, not at a paragraph inside it or near it.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the last section of the last document of the reading order gains a footnote that nothing refers to.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
