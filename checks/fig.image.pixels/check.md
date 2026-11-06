# fig.image.pixels

No image but the cover has more pixels than a retailer takes.

## What is examined

Every raster image of the manifest but the `cover-image` item (the cover's size is `cover.pixels.min` and `cover.pixels.max`'s): its width and height, read from its bytes. An SVG has no pixels and is not examined.

## Parameters

| Parameter | Default in the base | Meaning |
|---|---|---|
| `max_pixels` | 5600000 | the most pixels (width times height) |
| `max_side` | not set | the longest side, in pixels, when the profile sets one |

## The finding

One finding at each image whose width times height exceeds `max_pixels`, naming both sides and the count; else, when `max_side` is set, one at each image whose longer side exceeds it.

## Citation

Apple Books Asset Guide, Interior Image Requirements: "Images within the EPUB cannot exceed 5.6 million pixels" (read 3 November 2026; the 2019 practice's 4,000,000 was the guide's earlier limit, raised in Asset Guide 5.2.14). Kindle's current text sets no maximum for an interior image (Amazon Kindle Publishing Guidelines, version 2026.3, §11.4.2, minimums only), so the 2019 practice's 2,560 pixels per side has no current source and the base sets no `max_side`.

## Severity

`warning`, weight 1, and listed by Book Production Press in `audit.determination.must_review`: Apple Books refuses the file, other retailers take it, so whether it matters depends on where the book is sold.

## Repair

Scale the image down so its width times height is at most `max_pixels`, from its source, keeping its proportions. Apple suggests 1.5 times the size it is shown at; for a full-page image that is well under the limit.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the figure image is 2,400 by 2,400 pixels, 5,760,000 in all.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
