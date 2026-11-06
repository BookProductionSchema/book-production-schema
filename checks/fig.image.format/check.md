# fig.image.format

Every image but the cover is in a format every reading system shows, with the media type its bytes are.

## What is examined

Every image of the manifest but the `cover-image` item (the cover is `cover.format`'s): its format read from its signature (PNG, JPEG, GIF, WebP, SVG), and its manifest media type.

## Parameters

| Parameter | Default in the base | Meaning |
|---|---|---|
| `formats` | `[jpeg, png, svg, gif]` | the formats accepted |

## The finding

One finding at the image when its bytes are no format the check knows (a BMP, a TIFF, a damaged file); else when its format is not in `formats`; else when its media type is not its format's (`image/png` for a PNG, `image/jpeg`, `image/gif`, `image/svg+xml`, `image/webp`).

## Citation

EPUB 3.3 §3.2 (core media types: `image/gif`, `image/jpeg`, `image/png`, `image/svg+xml`, `image/webp`; a resource's media type is its format's). WebP is a core media type but is not in the base's `formats`: neither Kindle (Kindle Publishing Guidelines 2026.3 §11.4.1, JPEG and PNG) nor Apple Books (Asset Guide, Interior Image Requirements, JPEG and PNG) lists it. Read 3 November 2026.

## Severity

`failure`, weight 2: an image in a format the reading system does not know, or whose type misstates it, is not shown at all.

## Repair

Convert the image to PNG (line art, text, screenshots) or JPEG (photographs), and give the manifest item the media type of the file it names.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the figure image holds a Windows bitmap's header under its PNG name and media type.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
