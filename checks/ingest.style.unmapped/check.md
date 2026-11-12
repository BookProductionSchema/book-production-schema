# ingest.style.unmapped

Every style of the manuscript is one the profile names.

## What is examined

The style of every paragraph and every styled run, resolved through the profile's `word` names.

## Parameters

None.

## The finding

One finding for each style the profile does not name, with the style's name and how many paragraphs or runs carry it, at the first. The text is carried in the nearest general entry, so nothing is lost. A finding names a style, a field or a construct, and never the manuscript's text.

## Citation

Book Production Schema, `docs/conversion-spec.md` (the manuscript's conventions and what a converter reports); `docs/editorial-guide.md`.

## Severity

`failure`: the vocabulary is closed, and a paragraph in no entry of it has no meaning the package can state.

## Repair

Apply the template's style that says what the paragraph is. A style that is the house's own belongs in the house's profile first.

## Fixtures

Generated from the base specimen's manuscript, never edited by hand; the next release regenerates them.

- `failing/manuscript.docx`: the base specimen's manuscript, in which one paragraph is in the style `NoSuchStyle`, which the profile does not name.
- The passing fixture is the base specimen's manuscript itself, `exemplar/base/manuscript/`, which raises no finding above a notice and none of this rule that the failing one adds.
