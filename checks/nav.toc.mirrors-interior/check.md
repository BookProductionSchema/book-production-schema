# nav.toc.mirrors-interior

Where the book has its own contents page, the navigation document's contents holds every entry of it.

## What is examined

Every `nav` or `section` of a spine document other than the navigation document that carries `epub:type="toc"` or `role="doc-toc"` (the contents page of the book), and each of its links against the `toc` nav's links, compared by target: file and fragment, or the file alone for a link without a fragment. External links are not examined.

## Parameters

None.

## The finding

One finding at each link of the content's contents whose target the `toc` nav does not hold. Without a contents page in the content, the check is silent; without a `toc` nav, it is `nav.toc.present`'s.

## Citation

DAISY Knowledge Base, navigation/toc: the navigation document's contents is what a reading system presents, so it must be at least as complete as the printed contents the book also shows.

## Severity

`warning`, weight 2: a reader who uses the reading system's contents misses what the page offers.

## Repair

Add the missing entries to the navigation document's contents, or generate both from the same headings so they cannot drift.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the content's contents page (added to the last spine document when the minimal EPUB has none) gains an entry for a figure that the navigation document's contents does not hold.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
