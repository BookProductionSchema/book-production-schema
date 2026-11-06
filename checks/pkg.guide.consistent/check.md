# pkg.guide.consistent

A legacy guide or NCX agrees with the navigation document.

## What is examined

The package document's `guide` references and the NCX (a manifest item of `application/x-dtbncx+xml`), which an EPUB 3 publication may carry for older reading systems. A base EPUB has neither (a rendering for a target may add them), and the check is then silent.

## Parameters

None.

## The finding

- One finding at each `guide` `reference` whose file is not the file a landmark of the same kind names in the `landmarks` nav (`text` and `start` are `bodymatter`, `title-page` is `titlepage`; every other type is its own landmark), or for whose kind there is no landmark.
- One finding at each NCX `content` whose target (file and fragment) the `toc` nav does not name, and one at the NCX for each `toc` nav entry the NCX has no navigation point for.

## Citation

EPUB 3.3 §5.9.4 (the `guide` element) and §5.9.5 (NCX): legacy features a reading system may use in place of the navigation document, so they must not disagree with it.

## Severity

`notice`, weight 1: only older reading systems read the guide and the NCX.

## Repair

Regenerate the guide and the NCX from the navigation document, or remove them: an EPUB 3 publication does not need them.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: a `guide` whose `toc` reference names the last spine document, not the navigation document's contents.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
