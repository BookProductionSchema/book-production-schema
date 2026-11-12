# ingest.word.ignored-part

What the converter does not read is said.

## What is examined

The parts of the document: headers, footers, note separators and the document's default formatting.

## Parameters

None.

## The finding

One finding for each kind of part that is present and not read, naming the part. A finding names a style, a field or a construct, and never the manuscript's text.

## Citation

Book Production Schema, `docs/conversion-spec.md` (the manuscript's conventions and what a converter reports); `docs/editorial-guide.md`.

## Severity

`notice`: running heads and separators are the typesetter's and the stylesheet's.

## Repair

None is needed. Text that belongs to the book must be in the body.

## Fixtures

Generated from the base specimen's manuscript, never edited by hand; the next release regenerates them.

- `failing/manuscript.docx`: the base specimen's manuscript, in which the document has a header part.
- The passing fixture is the base specimen's manuscript itself, `exemplar/base/manuscript/`, which raises no finding above a notice and none of this rule that the failing one adds.
