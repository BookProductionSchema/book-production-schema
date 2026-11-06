# fig.image.svg-fonts

An SVG image's text is outlined or set in a font the package embeds.

## What is examined

Every SVG image of the manifest: each `text` element with text in it, and the font family it names, by its own `font-family` attribute or `style` property, else its nearest ancestor's, else what the SVG's `style` elements declare. The families the package embeds are every `@font-face` family of its stylesheets and of the SVG's own `style` elements. Generic families (`serif`, `sans-serif`, `monospace` and the rest of CSS Fonts 4 §2.1.3) are not embedded fonts.

## Parameters

None.

## The finding

One finding per SVG, at its first `text` element that names no embedded family (or names none at all). An SVG with no text, its lettering drawn as paths, is outlined and passes.

## Citation

EPUB 3.3 §6.2 (SVG content documents) and §3.2 (core media types: fonts); DAISY Knowledge Base, html/svg. A reading system draws an SVG's text in whatever font it has when the named one is not embedded, so the lettering of a diagram may not fit its shapes.

## Severity

`warning`, weight 1: the text is still there, but may overrun or misalign.

## Repair

Outline the text in the drawing program (convert it to paths), keeping a text alternative on the image, or set it in a font the package embeds and name that family.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the figure image is an SVG whose label names the family `Fixture Sans`, which the package does not embed.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
