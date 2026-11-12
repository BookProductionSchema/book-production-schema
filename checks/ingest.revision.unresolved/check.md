# ingest.revision.unresolved

Tracked changes and comments that remain are counted.

## What is examined

Every tracked insertion, deletion, move and formatting change, and every comment.

## Parameters

None.

## The finding

One finding with the counts. Nothing is refused: the changes and the comments are carried into the package with who made them and when, and applied when an EPUB is built: the changes accepted, the comments left out. A finding names a style, a field or a construct, and never the manuscript's text.

## Citation

Book Production Schema, `docs/conversion-spec.md` (the manuscript's conventions and what a converter reports); `docs/editorial-guide.md`.

## Severity

`notice`: a manuscript in review has them by design.

## Repair

Accept or reject the changes and resolve the comments before the round that is meant to be final.

## Fixtures

Generated from the base specimen's manuscript, never edited by hand; the next release regenerates them.

- `failing/manuscript.docx`: the base specimen's manuscript, in which a paragraph holds a tracked insertion.
- The passing fixture is the base specimen's manuscript itself, `exemplar/base/manuscript/`, which raises no finding above a notice and none of this rule that the failing one adds.
