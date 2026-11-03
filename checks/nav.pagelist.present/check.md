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

When no page break exists, there is no finding, whatever the navigation document has. Tokens are matched whole.

## Citation

EPUB Accessibility 1.1 §3.4.1 (page navigation) and §3.4.1.3.2 (page list); EPUB 3.3 §7.4.3 (the `page-list` nav element); DAISY Knowledge Base, navigation/pagelist.

## Severity

`failure`, weight 2: a reader who cites a page, in a class or a court, cannot reach it.

## Fixtures

- `failing/`: the chapter has a page break (`page2`); the navigation document has a `toc` nav and no `page-list` nav (condition 1).
- `passing/`: the same chapter, and a `page-list` nav whose one link targets `chapter.xhtml#page2`.
