# nav.backlinks

No navigation link is marked as a backlink.

## What is examined

The `role` of every link of the navigation document.

## Parameters

None.

## The finding

One finding at each link with `role="doc-backlink"`. A contents link to a heading is `nav.toc.targets`'s.

## Citation

DPUB-ARIA 1.1 (doc-backlink: from a note back to its reference, never navigation).

## Severity

`warning`, weight 1: assistive technology announces the wrong thing.

## Repair

Remove `role="doc-backlink"` from navigation links. A backlink is the link from a note back to its reference, and belongs in the note, not in the contents.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the contents' first link carries `role="doc-backlink"`.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
