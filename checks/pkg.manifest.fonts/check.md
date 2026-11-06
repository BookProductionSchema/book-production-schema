# pkg.manifest.fonts

Every embedded font is one a reading system recognises and the stylesheets use.

## What is examined

Every manifest item that is a font, by its media type (`font/…`, or one naming a font) or its file name (`.otf`, `.ttf`, `.ttc`, `.woff`, `.woff2`); the first four bytes of its file; and every `@font-face` `src` `url()` of the manifest's stylesheets.

## Parameters

None.

## The finding

- One finding at the manifest item when its media type is not one of EPUB 3.3's core font media types (`font/ttf`, `font/otf`, `application/font-sfnt`, `application/vnd.ms-opentype`, `font/woff`, `application/font-woff`, `font/woff2`).
- One finding at the item when its bytes are not the format its media type names: an OpenType or TrueType font (`0x00010000`, `OTTO`, `true`, `ttcf`), WOFF (`wOFF`) or WOFF 2 (`wOF2`). A font `META-INF/encryption.xml` names (obfuscated) is not read.
- One finding at the item when no stylesheet's `@font-face` refers to it.

## Citation

EPUB 3.3 §3.2 (core media types: fonts); CSS Fonts 4 §4 (`@font-face`).

## Severity

`warning`, weight 1: a font with an unrecognised type may not be used, and one no stylesheet names is carried for nothing.

## Repair

Give the font the core media type of its format (for a `.woff2` file, `font/woff2`). If its bytes are not that format, the file is misnamed or damaged: replace it with the font itself. Remove a font no stylesheet uses, or add the `@font-face` rule that uses it.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: an OpenType font with the unrecognised media type `application/x-font-otf`, which no stylesheet refers to.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
