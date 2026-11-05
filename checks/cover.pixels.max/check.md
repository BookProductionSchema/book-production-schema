# cover.pixels.max

No side of the cover image is longer than retailers accept.

## What is examined

The cover image's width and height in pixels, read from its bytes.

## Parameters

| Parameter | Default in the base | Meaning |
|---|---|---|
| `max_side` | 10000 | the longest side accepted, in pixels |

## The finding

One finding at the image when its longer side exceeds `max_side`, naming both sides. An image too small is `cover.pixels.min`'s.

## Citation

Kindle Direct Publishing help, cover image guidelines: no side over 10,000 pixels (read 3 November 2026; the 2019 practice's 4,000,000-pixel ceiling is gone from the current text).

## Severity

`warning`, weight 1: Kindle refuses the file; other retailers scale it.

## Repair

Scale the cover down so its longer side is at most `max_side` pixels, keeping its proportions; re-export from the source artwork rather than recompressing a compressed file.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the cover image is 10,001 by 700 pixels.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
