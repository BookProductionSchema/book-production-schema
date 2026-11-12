# ingest.format.direct

Formatting is by style, not by hand.

## What is examined

The direct formatting of every run: what its own properties say beyond its styles.

## Parameters

None.

## The finding

One finding for each kind of direct formatting the house's policy does not carry (a colour, a size, a font), with the kind and how many runs, at the first. Italic, bold, superscript, subscript and small capitals applied by hand are carried as the profile's character entries and are not findings. A finding names a style, a field or a construct, and never the manuscript's text.

## Citation

Book Production Schema, `docs/conversion-spec.md` (the manuscript's conventions and what a converter reports); `docs/editorial-guide.md`.

## Severity

`warning`: the words are kept and the formatting is not, which is rarely what was meant.

## Repair

Remove the formatting, or apply the character style that says what it meant.

## Fixtures

Generated from the base specimen's manuscript, never edited by hand; the next release regenerates them.

- `failing/manuscript.docx`: the base specimen's manuscript, in which a run is set in red at twenty points by its own properties.
- The passing fixture is the base specimen's manuscript itself, `exemplar/base/manuscript/`, which raises no finding above a notice and none of this rule that the failing one adds.
