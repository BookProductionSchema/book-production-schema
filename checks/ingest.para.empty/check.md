# ingest.para.empty

No paragraph is empty.

## What is examined

Every paragraph of the body: whether it holds any text, image, equation or field.

## Parameters

None.

## The finding

One finding with how many empty paragraphs there are, at the first. They are left out of the package. A finding names a style, a field or a construct, and never the manuscript's text.

## Citation

Book Production Schema, `docs/conversion-spec.md` (the manuscript's conventions and what a converter reports); `docs/editorial-guide.md`.

## Severity

`notice`: space is the stylesheet's to give, and the paragraphs are dropped without loss.

## Repair

Delete the empty paragraphs; where space was meant, use the style that gives it (`Text Break`).

## Fixtures

Generated from the base specimen's manuscript, never edited by hand; the next release regenerates them.

- `failing/manuscript.docx`: the base specimen's manuscript, in which an empty paragraph stands between two paragraphs of text.
- The passing fixture is the base specimen's manuscript itself, `exemplar/base/manuscript/`, which raises no finding above a notice and none of this rule that the failing one adds.
