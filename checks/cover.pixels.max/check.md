# cover.pixels.max

No side of the cover image is longer, and it has no more pixels, than retailers accept.

## What is examined

The cover image's width and height in pixels, read from its bytes.

## Parameters

| Parameter | Default in the base | Meaning |
|---|---|---|
| `max_side` | 10000 | the longest side accepted, in pixels |
| `max_pixels` | 5600000 | the most pixels (width times height) accepted, when set |

## The finding

One finding at the image when its longer side exceeds `max_side`, naming both sides; else, when `max_pixels` is set, one when its width times height exceeds it. An image too small is `cover.pixels.min`'s. The cover's pixel count is this check's, not `fig.image.pixels`', so one defect of the cover is one finding.

## Citation

Kindle Direct Publishing help, cover image guidelines: no side over 10,000 pixels (read 3 November 2026; the 2019 practice's 4,000,000-pixel ceiling is gone from the current text). Apple Books Asset Guide, Interior Image Requirements: "Images within the EPUB cannot exceed 5.6 million pixels", a limit the guide applies to the interior cover as to every image (read 3 November 2026; base 0.4.0 adds `max_pixels`).

## Severity

`warning`, weight 1: Kindle refuses a cover with a side over its limit and Apple Books one with too many pixels; other retailers scale it.

## Repair

Scale the cover down so its longer side is at most `max_side` pixels and its width times height at most `max_pixels`, keeping its proportions; re-export from the source artwork rather than recompressing a compressed file.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the cover image is 700 pixels wide by 10,001 high.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
