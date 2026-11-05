# nav.toc.hidden

The contents is not hidden.

## What is examined

The `toc` nav's `hidden` attribute.

## Parameters

None.

## The finding

One finding at the `toc` nav when it carries `hidden`.

## Citation

EPUB 3.3 §7.4.2 (the toc nav); DAISY Knowledge Base, navigation/toc.

## Severity

`failure`, weight 1: some reading systems show the navigation document itself, and a hidden contents is then no contents.

## Repair

Remove `hidden` from the `toc` nav. If it is not to be shown in the reading order, leave the navigation document out of the spine, not the contents out of sight.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the `toc` nav carries `hidden="hidden"`.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
