# ingest.word.ignored-property

Formatting properties the package has no place for are said.

## What is examined

Paragraph and object properties with no carrier in the package: tab stop definitions, a table's column widths, a floating picture's position.

## Parameters

None.

## The finding

One finding for each kind of property found, with how many, at the first. A finding names a style, a field or a construct, and never the manuscript's text.

## Citation

Book Production Schema, `docs/conversion-spec.md` (the manuscript's conventions and what a converter reports); `docs/editorial-guide.md`.

## Severity

`notice`: layout is the typesetter's; the content is carried.

## Repair

None is needed, unless the layout carried meaning: then say it with a style or a table.

## Fixtures

Generated from the base specimen's manuscript, never edited by hand; the next release regenerates them.

- `failing/manuscript.docx`: the base specimen's manuscript, in which a paragraph defines a tab stop.
- The passing fixture is the base specimen's manuscript itself, `exemplar/base/manuscript/`, which raises no finding above a notice and none of this rule that the failing one adds.
