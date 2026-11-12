# ingest.word.legacy-picture

Every picture is one the converter can carry.

## What is examined

Every picture: whether it is a drawing (carried) or a VML or legacy picture.

## Parameters

None.

## The finding

One finding for each legacy picture, at its paragraph. It is not converted. A finding names a style, a field or a construct, and never the manuscript's text.

## Citation

Book Production Schema, `docs/conversion-spec.md` (the manuscript's conventions and what a converter reports); `docs/editorial-guide.md`.

## Severity

`warning`: a picture of the manuscript is missing from the package.

## Repair

Insert the picture again from its file, so Word stores it as a drawing.

## Fixtures

Generated from the base specimen's manuscript, never edited by hand; the next release regenerates them.

- `failing/manuscript.docx`: the base specimen's manuscript, in which a paragraph holds a VML picture.
- The passing fixture is the base specimen's manuscript itself, `exemplar/base/manuscript/`, which raises no finding above a notice and none of this rule that the failing one adds.
