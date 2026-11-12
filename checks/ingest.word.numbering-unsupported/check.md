# ingest.word.numbering-unsupported

Every numbered paragraph is an item of a list the profile has.

## What is examined

Every paragraph with numbering: its style against the profile's list entries, and its level's format and text against that entry's.

## Parameters

None.

## The finding

One finding for each numbering the list model cannot express (a paragraph numbered directly in a style that is no list's level, a level whose format or text is not the profile's), with the definition quoted. A finding names a style, a field or a construct, and never the manuscript's text.

## Citation

Book Production Schema, `docs/conversion-spec.md` (the manuscript's conventions and what a converter reports); `docs/editorial-guide.md`.

## Severity

`warning`: the paragraph is carried and its number is not.

## Repair

Use the list styles of the template, which number themselves.

## Fixtures

Generated from the base specimen's manuscript, never edited by hand; the next release regenerates them.

- `failing/manuscript.docx`: the base specimen's manuscript, in which a paragraph of text is numbered directly.
- The passing fixture is the base specimen's manuscript itself, `exemplar/base/manuscript/`, which raises no finding above a notice and none of this rule that the failing one adds.
