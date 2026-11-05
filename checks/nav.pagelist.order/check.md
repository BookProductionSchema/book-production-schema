# nav.pagelist.order

The page list runs in reading order.

## What is examined

The `page-list` links that resolve to page breaks: their targets' position in the spine and the document, and their labels when numeric.

## Parameters

None.

## The finding

One finding at each link whose target comes before the previous link's, or whose numeric label is lower than the previous numeric label.

## Citation

DAISY Knowledge Base, navigation/pagelist.

## Severity

`warning`, weight 1: an out-of-order list still reaches every page.

## Repair

Reorder the page list so its links follow the reading order, and fix any label out of sequence; an entry out of order usually means a page break in the wrong place in the content.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the page list's entries are reversed.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
