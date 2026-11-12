# ingest.word.field-unsupported

Every field is one the converter carries.

## What is examined

Every field's instruction. Carried: `XE`, `TOC`, `INDEX`, `REF`, `PAGEREF`, `NOTEREF` and `HYPERLINK` as what they mean, and `SEQ`, `STYLEREF`, `DATE`, `TIME` and `DOCPROPERTY` as the text Word last showed.

## Parameters

None.

## The finding

One finding for each other kind of field, with the field's name and how many, at the first. The result Word last computed is kept as text. A finding names a style, a field or a construct, and never the manuscript's text.

## Citation

Book Production Schema, `docs/conversion-spec.md` (the manuscript's conventions and what a converter reports); `docs/editorial-guide.md`.

## Severity

`warning`: the text shown may be stale, and what the field did is not in the package.

## Repair

Replace the field with the text it should show, or with the construct the editorial guide gives for it.

## Fixtures

Generated from the base specimen's manuscript, never edited by hand; the next release regenerates them.

- `failing/manuscript.docx`: the base specimen's manuscript, in which a paragraph holds an `INCLUDETEXT` field.
- The passing fixture is the base specimen's manuscript itself, `exemplar/base/manuscript/`, which raises no finding above a notice and none of this rule that the failing one adds.
