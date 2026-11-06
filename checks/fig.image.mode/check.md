# fig.image.mode

Every image but the cover is in RGB or greyscale, without transparency.

## What is examined

Every raster image of the manifest but the `cover-image` item (the cover is `cover.format`'s), read from its bytes: a PNG's colour type and `tRNS` chunk; a JPEG's component count, its Adobe marker's transform, and the colour space of an embedded ICC profile; a GIF's transparency flag.

## Parameters

| Parameter | Default in the base | Meaning |
|---|---|---|
| `alpha` | `notice` | the severity of a transparent image |

## The finding

One finding at each image that is CMYK (four components, or a CMYK ICC profile) or CIELAB (a Lab ICC profile), at the check's severity. One finding at each RGB or greyscale image with an alpha channel or a transparent colour, at the severity `alpha` names. An image whose header cannot be read is `fig.image.dpi`'s.

## Citation

Amazon Kindle Publishing Guidelines, version 2026.3, §11.4.1 ("Kindle devices and reading applications do not support … any image with a transparency"; "Use RGB as the color profile … Kindle does not support … CMYK"); Apple Books Asset Guide, Interior Image Requirements ("RGB (screen standard)"; transparent areas in PNG are accepted). Read 3 November 2026. The 2019 practice's tiers (RGB and greyscale pass, transparency a notice, CMYK and Lab fail) agree with both current texts.

## Severity

`failure`, weight 2, for CMYK and Lab: screens show RGB, and a CMYK or Lab image shows with the wrong colours or not at all. `notice`, weight 1, for transparency: Kindle converts a transparent background to white, which is right on a white page and wrong in a dark theme, so a person looks.

## Repair

Convert a CMYK or Lab image to RGB (sRGB) from its source, and check the colours after converting. For a transparent image, flatten it onto the page colour, or keep it where the transparency is meant and the notice is accepted.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the figure image is a four-component (CMYK) JPEG.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
