# css.identity

The house stylesheet is the house's, unedited.

## What is examined

Each stylesheet a spine document links whose file name is that of the profile's `stylesheets.house`: its bytes, line endings normalised to LF, hashed with SHA-256, against the profile's `sha256`.

## Parameters

None.

## The finding

One finding at the stylesheet when its hash differs and its version comment is the profile's, naming both hashes. When the audit has the house stylesheet's text (a profile bundle carries it, `docs/profile-format.md` §5), the excerpt is the line diff of the submitted stylesheet against it, and the message gives the number of lines that differ; otherwise the excerpt is the stylesheet as submitted. A version comment that disagrees is `css.version-comment`'s, which owns that edit. A profile that states no hash (in development) is not checked.

## Citation

The profile's `stylesheets.house` (the house stylesheet's identity).

## Severity

`failure`, weight 2: the house stylesheet is the house's typography; an edited one is a different book.

## Repair

Replace the stylesheet with the house's own file, unedited, as the profile names it. Put a title's own rules in a separate per-title stylesheet (`css.per-title`) instead of editing the house's.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the house stylesheet gains a comment after its last rule.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
