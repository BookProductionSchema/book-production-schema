# fig.image.dpi

Every image's data can be read.

## What is examined

Every raster image of the manifest, the cover included: whether a file that starts with a PNG, JPEG, GIF or WebP signature has a header from which its dimensions can be read (a PNG's first chunk is a whole `IHDR`; a JPEG has a start-of-frame segment before its scan; a GIF its logical screen), and neither dimension is zero. A file with no image signature is `fig.image.format`'s (or `cover.format`'s, for the cover).

## Parameters

None.

## The finding

One finding at each image whose header cannot be read: a corrupt or truncated file. Every other image check is silent on such an image, so the corrupt file is this check's alone.

## Citation

The formats' own specifications: PNG (Third Edition) §11.2.1 (`IHDR` must be the first chunk); ITU-T T.81 (JPEG) §B.2.2 (frame header); GIF89a §18 (logical screen descriptor).

## Severity

`failure`, weight 2: an image that cannot be read is not shown, and EPUBCheck and the retailers refuse the file.

## Repair

Replace the file with a good export from the image's source; a file cut short in transfer is the usual cause, so copy it again before re-exporting.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the figure image is a PNG signature followed by sixteen zero bytes.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
