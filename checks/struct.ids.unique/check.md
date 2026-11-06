# struct.ids.unique

Every id is used once across the publication, and every ARIA reference names an id of its own document.

## What is examined

The documents of the reading order: the spine, without the navigation document, which the packer writes and whose links are the `nav.*` checks'. Every `id` attribute, within its document and against the ids of the documents before it; and every `aria-describedby` and `aria-details`, and every `aria-labelledby` of an element other than a `section`, `nav` or `aside`, each id of which must be in the same document. A sectioning element's `aria-labelledby` is its entry's `vocab.<entry>.labelled` rule's, in the profile's Schematron, so one missing label is one finding.

## Parameters

None.

## The finding

One finding at each element whose id its document has already used, one at each element whose id an earlier document of the reading order uses (naming that document), and one at each element whose ARIA reference names an id its document lacks, with the number of ids missing.

## Citation

XML 1.0 §3.3.1 (validity constraint: ID): an id names one element. WAI-ARIA 1.2: `aria-describedby`, `aria-details` and `aria-labelledby` are ID reference lists, resolved within the document. Unique ids across the publication keep every fragment link unambiguous when documents are joined, as a print rendering or a single-file conversion joins them.

## Severity

`failure`, weight 2: a link or a description that names the wrong element, or none, misleads a reader or gives them nothing.

## Repair

Give each element its own id; where two documents share one, rename the later and every link to it. Point each ARIA reference at an id of the same document, or remove it.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the first paragraph without an id in the second document of the reading order takes the first id of the first document.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
