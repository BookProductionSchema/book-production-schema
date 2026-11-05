# nav.toc.present

A nav document with a table of contents exists and is declared as the navigation document.

## What is examined

The package document and the navigation document of an EPUB publication: the manifest item whose `properties` contains the token `nav`, and in that item's content document the `nav` elements.

## Parameters

None.

## The finding

One finding, at the package document, when any of these holds:

1. No manifest item has `nav` among its `properties`.
2. More than one manifest item has `nav` among its `properties`.
3. The item named by `nav` does not exist in the container, or is not an XHTML content document.
4. The navigation document has no `nav` element whose `epub:type` contains the token `toc`.

Tokens are matched whole: `epub:type="toc-brief"` is not `toc`. The finding names which condition held. When none holds, there is no finding.

## Citation

EPUB 3.3 §5.6.2.1 (resource properties) and §D.6.3 (the `nav` property: exactly one item); EPUB 3.3 §7.2 (navigation document requirements) and §7.4.2 (the `toc` nav element, required).

## Severity

`failure`, weight 3: without a table of contents a reading system cannot offer navigation, and a retailer's ingestion refuses the file.

## Repair

Declare exactly one manifest item with `properties="nav"`, an XHTML document in the container, and give that document a `nav` with `epub:type="toc"` holding the contents as an `ol` of links.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the navigation document loses its `toc` nav; it keeps its landmarks and page list (condition 4).
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
