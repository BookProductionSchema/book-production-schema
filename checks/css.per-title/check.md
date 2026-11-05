# css.per-title

A title's own stylesheet is reported.

## What is examined

Each linked stylesheet that is none of the profile's house, fonts or vendor sheets (by file name): its hash, and its selectors against the vocabulary's class lists.

## Parameters

None.

## The finding

One notice at each such stylesheet, naming its SHA-256 and how many of its selectors no vocabulary entry reaches. No permission is needed: the notice puts the title's sheet on the record.

## Citation

The profile's vocabulary (class lists).

## Severity

`notice`, weight 1: a title may need its own styles; the record says which.

## Repair

Nothing to repair: the notice records the title's own stylesheet. Keep it small; a selector no vocabulary entry reaches is usually a class the content should not have.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the first spine document links a stylesheet of its own.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
