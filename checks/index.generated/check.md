# index.generated

An index is generated from its entries and carries its generator's marker; one edited by hand afterwards no longer matches it.

## What is examined

Every element with `epub:type="index"` or `role="doc-index"` in the documents of the reading order, and the `meta` elements named `bps:index` in its document's head. The marker's `content` is the index's id, a space, and the index's digest: the SHA-256, in hexadecimal, of the index element's text with runs of whitespace collapsed to one space and the ends trimmed, followed by the `href` of each of its links in document order, each on a line of its own (a line feed before each). An index generator writes the marker when it writes the index, so that an index compiled from its entries can be told from one edited by hand after it: the digest of a compiled index matches a fresh compilation; a document with two indexes carries two markers.

```html
<meta name="bps:index" content="index 3f5c…"/>
```

## Parameters

None.

## The finding

One finding at each index with no marker naming its id, and one at each index whose digest is not its marker's, giving both digests. The finding names no text of the index.

## Citation

The Book Production Schema's indexing specification: an index is generated from entries carried in the source, and corrections are made to the entries, never to the compiled index, which is regenerated. DPUB-ARIA 1.1 (`doc-index`).

## Severity

`warning`, weight 1: a hand-made or hand-corrected index may read well, but its locators drift from the text at the next change, and the print and digital indexes no longer agree.

## Repair

Make the correction in the index entries of the source and generate the index again, which writes a new marker. An index made by hand, with no entries behind it, is converted to entries first.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the catalogue's minimal EPUB has no index, so the last document of the reading order gains one written by hand, with no marker. In the base exemplar's degraded twin, which has a generated index, the first entry of the index is edited instead.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
