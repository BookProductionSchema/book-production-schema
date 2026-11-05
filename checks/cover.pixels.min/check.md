# cover.pixels.min

Each side of the cover image is at least the minimum the house's retailers accept.

## What is examined

The manifest item whose `properties` contains the token `cover-image` (EPUB 3.3 §D.6.1), and the image it names: its width and height in pixels, read from the image data (PNG `IHDR`, JPEG start-of-frame), never from attributes in the markup.

## Parameters

| Parameter | Default in the base | Meaning |
|---|---|---|
| `min_width` | 625 | the least width in pixels |
| `min_height` | 1000 | the least height in pixels |

A house changes either with a check patch (`profile-format.md` §9).

## The finding

One finding, at the cover image, when its width is less than `min_width` or its height is less than `min_height`, naming both measured sides and both minimums. No cover image is not this check's finding (it is `cover.manifest`'s). An image whose dimensions cannot be read is not this check's finding (it is `fig.image.dpi`'s, "corrupt file").

## Citation

Kindle Direct Publishing help, "What criteria does my eBook's cover image need to meet?": "Minimum dimensions of 1000 pixels in height and 625 pixels in width" (and ideally "2,560 pixels in height x 1,600 pixels in width"). Read 3 November 2026. Kindle states its sizes height first: the minimum is a portrait cover 625 wide and 1,000 high. Until base 0.4.0 the parameters had the two sides the wrong way round, which refused a 625 by 1,000 cover and passed a 1,000 by 625 one. The minimum is re-verified against the current text at each base release.

## Severity

`warning`, weight 1, and listed in `audit.determination.must_review`: a small cover is accepted by some retailers and refused by others, so a person decides; a house that sells only where it is refused raises it to `failure`.

## Repair

Supply a larger cover, from the source artwork, so that it is at least `min_width` wide and `min_height` high. Never enlarge a small image to pass: the retailer judges the result, and so does the reader.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the cover image is 600 pixels wide by 900 high.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
