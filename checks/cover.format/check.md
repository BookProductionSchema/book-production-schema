# cover.format

The cover image is in a format and colour mode every retailer takes.

## What is examined

The cover image's bytes: PNG `IHDR`, JPEG start-of-frame, GIF and SVG headers, never the media type alone.

## Parameters

| Parameter | Default in the base | Meaning |
|---|---|---|
| `formats` | `[jpeg, png]` | the formats accepted |

## The finding

One finding at the image when its format is not in `formats`, or it is neither RGB nor greyscale (a four-component JPEG is CMYK).

## Citation

Kindle Publishing Guidelines (cover image: JPEG or TIFF, RGB); Apple Books Asset Guide (cover art: JPEG or PNG, RGB).

## Severity

`warning`, weight 1: a CMYK cover shows with the wrong colours, or not at all, on some devices.

## Repair

Re-export the cover as a JPEG or PNG (whatever the profile's `formats` names) in RGB or greyscale. A CMYK cover from a print file must be converted to RGB, not merely re-saved; check the colours after converting.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the cover image is a four-component (CMYK) JPEG.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
