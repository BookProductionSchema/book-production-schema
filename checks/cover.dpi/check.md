# cover.dpi

The cover image states a density of at least 300 pixels per inch.

## What is examined

The cover image's density, read from its bytes: a PNG's `pHYs` chunk (in pixels per metre), a JPEG's JFIF segment (per inch or per centimetre) or Exif `XResolution` and `ResolutionUnit`, the lesser of the two axes.

## Parameters

| Parameter | Default in the base | Meaning |
|---|---|---|
| `min_dpi` | 300 | the least density, in pixels per inch |

## The finding

One finding at the cover image when it states no density, and one when its density is less than `min_dpi`. A cover whose header cannot be read is `fig.image.dpi`'s; an SVG cover has no density and is not examined.

## Citation

Kindle Direct Publishing help, "What criteria does my eBook's cover image need to meet?" ("images should have a minimum resolution of 300 PPI"; the same page lists "72 dpi" under its DPI heading); Amazon Kindle Publishing Guidelines, version 2026.3, §4.1 (marketing cover image: "300 DPI/PPI resolution minimum"). Read 3 November 2026. The 2019 practice's 300 is the figure both current texts give.

## Severity

`notice`, weight 1: a screen shows pixels, not inches, so the stated density changes nothing a reader sees; a retailer's upload check may still warn on it.

## Repair

Re-export the cover from its source artwork at 300 pixels per inch or more. Changing the stated density alone, without the pixels, satisfies the check and nothing else: `cover.pixels.min` is the size that matters.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the cover image states 72 pixels per inch.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
