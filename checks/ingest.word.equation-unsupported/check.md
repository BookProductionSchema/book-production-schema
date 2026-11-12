# ingest.word.equation-unsupported

Every equation is carried whole.

## What is examined

Every construct of every equation, against the subset converted to MathML: identifiers, numbers and operators, superscripts and subscripts, fractions, roots and fences.

## Parameters

None.

## The finding

One finding for each construct outside the subset, naming the construct. Its text is kept in the equation as text. A finding names a style, a field or a construct, and never the manuscript's text.

## Citation

Book Production Schema, `docs/conversion-spec.md` (the manuscript's conventions and what a converter reports); `docs/editorial-guide.md`.

## Severity

`warning`: the equation in the package is not the one in the manuscript.

## Repair

Rewrite the equation within the subset, or supply its MathML in production.

## Fixtures

Generated from the base specimen's manuscript, never edited by hand; the next release regenerates them.

- `failing/manuscript.docx`: the base specimen's manuscript, in which an equation holds a lower limit.
- The passing fixture is the base specimen's manuscript itself, `exemplar/base/manuscript/`, which raises no finding above a notice and none of this rule that the failing one adds.
