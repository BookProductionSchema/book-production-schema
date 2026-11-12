# ingest.code.malformed

Every code is one the profile knows, well formed and closed.

## What is examined

Every paragraph in the `Section` style and every inline code: its form, the entry it names, and that what it opens is closed.

## Parameters

None.

## The finding

One finding at each code that names no section, group or object of the profile, is not of the form `<name>` or `</name>`, states an attribute its entry does not ask for, or closes nothing; and one for each code left open. A finding names a style, a field or a construct, and never the manuscript's text.

## Citation

Book Production Schema, `docs/conversion-spec.md` (the manuscript's conventions and what a converter reports); `docs/editorial-guide.md`.

## Severity

`failure`: the structure a code was meant to state is not in the package.

## Repair

Correct the code to the entry's name as the editorial guide gives it, and close what it opens.

## Fixtures

Generated from the base specimen's manuscript, never edited by hand; the next release regenerates them.

- `failing/manuscript.docx`: the base specimen's manuscript, in which a paragraph in the `Section` style holds `<no-such-entry>`.
- The passing fixture is the base specimen's manuscript itself, `exemplar/base/manuscript/`, which raises no finding above a notice and none of this rule that the failing one adds.
