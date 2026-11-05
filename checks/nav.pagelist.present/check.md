# nav.pagelist.present

Where the content documents mark print page breaks, the navigation document has a page list, and the page list names every one.

## What is examined

Every content document in the spine, for elements whose `epub:type` contains the token `pagebreak` or whose `role` contains `doc-pagebreak`; and the navigation document, for a `nav` whose `epub:type` contains `page-list`.

## Parameters

None.

## The finding

When at least one page break exists in the content documents:

1. No `page-list` nav exists: one finding at the navigation document.
2. A `page-list` nav exists and a page break is not the target of one of its links (by file and fragment): one finding per page break that is missed, at that page break's document and line.
3. A `page-list` link names something other than a page break: one finding per such link, at the link (the list holds every page break and nothing else).

When no page break exists, there is no finding, whatever the navigation document has. Tokens are matched whole.

## Citation

EPUB Accessibility 1.1 §3.4.1 (page navigation) and §3.4.1.3.2 (page list); EPUB 3.3 §7.4.3 (the `page-list` nav element); DAISY Knowledge Base, navigation/pagelist.

## Severity

`failure`, weight 2: a reader who cites a page, in a class or a court, cannot reach it.

## Repair

Add a `nav` with `epub:type="page-list"` that links every page break in the content by its file and id, and nothing else. When the content has no page breaks, there is nothing to add.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the page list loses its last entry, so a page break is not named (condition 2).
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
