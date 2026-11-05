# nav.pagelist.labels

Each page-list entry is its page's bare number.

## What is examined

Each `page-list` link whose target is a page break, against that page break's `aria-label` (else `title`, else text).

## Parameters

None.

## The finding

One finding at each link whose text differs from its page break's label, begins with "Page", or ends with a full stop. Entries that name no page break are `nav.pagelist.present`'s.

## Citation

DAISY Knowledge Base, navigation/pagebreaks; EPUB Structural Semantics Vocabulary (pagebreak).

## Severity

`failure`, weight 1: "go to page 12" must find the entry labelled 12.

## Repair

Make each page-list link's text the page's bare number, exactly as its page break's label: `iv`, `27`. Not "Page 27", and no full stop.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the first page-list entry reads "Page 2".
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
