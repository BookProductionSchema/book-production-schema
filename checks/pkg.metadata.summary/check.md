# pkg.metadata.summary

The accessibility summary is plain text, brief, and in the form the profile gives.

## What is examined

Every `schema:accessibilitySummary` of the package document that is not a refinement.

## Parameters

| Parameter | Default in the base | Meaning |
|---|---|---|
| `max_length` | 500 | the most characters a summary may have |
| `pattern` | the text of the metadata policy's `accessibility-summary` rule | a regular expression the whole summary must match |

A house that gives its own summary sentence states it once, as a metadata patch of the `accessibility-summary` rule's `text`; the check reads it from there. The `pattern` parameter overrides it when the check needs a different one.

## The finding

One finding at each summary that holds markup (an element tag, a named or numeric character reference); else one at each summary longer than `max_length` characters, naming its length; else one at each summary the pattern does not match. A missing summary is the metadata policy's `accessibility-summary` rule's (`pkg.metadata.required`).

## Citation

EPUB Accessibility 1.1 §2.2 (package metadata: the summary is a SHOULD); schema.org `accessibilitySummary` (a Text); DAISY Knowledge Base, metadata/schema.org/accessibilitySummary ("a brief, human-readable summary") and ONIX code list 196, code 00 ("the field is often limited to 500 characters"): an EPUB's summary goes into the ONIX record a retailer reads. Read 3 November 2026.

## Severity

`warning`, weight 1: a long or marked-up summary is cut off or shown with its tags in a retailer's listing.

## Repair

Write the summary as one or two plain sentences, under `max_length` characters, that say what the other accessibility metadata cannot: the features beyond the conformance claim and any known shortcoming. Do not repeat the conformance claim. Under a house that gives its summary sentence, use exactly that sentence.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the summary is one sentence repeated ten times, 639 characters.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
