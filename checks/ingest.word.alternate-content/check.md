# ingest.word.alternate-content

Text boxes, shapes and charts are said, never dropped in silence.

## What is examined

Every `mc:AlternateContent`: a text box, a shape, SmartArt, a chart.

## Parameters

None.

## The finding

One finding for each, at its paragraph. Its text is carried where a fallback holds any. A finding names a style, a field or a construct, and never the manuscript's text.

## Citation

Book Production Schema, `docs/conversion-spec.md` (the manuscript's conventions and what a converter reports); `docs/editorial-guide.md`.

## Severity

`warning`: what was drawn is not in the package.

## Repair

Set the content as text, a table or a figure with its image.

## Fixtures

Generated from the base specimen's manuscript, never edited by hand; the next release regenerates them.

- `failing/manuscript.docx`: the base specimen's manuscript, in which a paragraph holds a shape with a fallback.
- The passing fixture is the base specimen's manuscript itself, `exemplar/base/manuscript/`, which raises no finding above a notice and none of this rule that the failing one adds.
