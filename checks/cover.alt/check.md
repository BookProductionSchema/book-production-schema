# cover.alt

The cover's text alternative names the book.

## What is examined

The `alt` of the cover image's `img`, against `dc:title` and each `dc:creator`, compared without regard to case.

## Parameters

| Parameter | Default in the base | Meaning |
|---|---|---|
| `names` | `[title, creators]` | what the text alternative must name |

## The finding

One finding at the `img` when its `alt` is empty, or does not contain what `names` requires.

## Citation

WCAG 2.2 SC 1.1.1 (non-text content); DAISY Knowledge Base, html/images (cover images).

## Severity

`warning`, weight 2: a cover described as "cover" tells a blind reader nothing.

## Repair

Give the cover image an `alt` that names the book: its title, and what the profile's `names` asks for (the author, most often), in the reader's words, not a file name. "Cover of *A Small Book of Bridges* by Ada Example" is enough; describe the artwork only where it carries meaning the title does not.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the cover's `img` has `alt=""`.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
