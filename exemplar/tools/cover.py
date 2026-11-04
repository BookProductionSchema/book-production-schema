#!/usr/bin/env python3
"""Draw the exemplar's typographic cover as SVG with its lettering outlined (M3-S08).

An authoring helper, not part of the standard: it sets the cover's text in the house's own
typefaces (Source Serif 4 and Source Sans 3, from css/fonts/) and writes every glyph as a path,
so the SVG needs no font and rasterises the same everywhere (`pubstandard rasterise`). Needs
fontTools and brotli (pip install fonttools brotli). Run from the standard's root:

    python3 exemplar/tools/cover.py > exemplar/cover/cover.svg

The cover is a placeholder Sean may replace with a designed one.
"""
from fontTools.pens.svgPathPen import SVGPathPen
from fontTools.pens.transformPen import TransformPen
from fontTools.ttLib import TTFont

W, H = 1600, 2560
PAPER, INK, ACCENT = "#f4efe6", "#1d2a33", "#a8432a"
FONTS = {
    "serif-bold": "css/fonts/SourceSerif4-Bold.woff2",
    "serif-it": "css/fonts/SourceSerif4-It.woff2",
    "sans": "css/fonts/SourceSans3-Regular.woff2",
    "sans-bold": "css/fonts/SourceSans3-Bold.woff2",
}
_cache = {}


def font(name):
    if name not in _cache:
        _cache[name] = TTFont(FONTS[name])
    return _cache[name]


def width(text, name, size, tracking=0.0):
    f = font(name)
    upm = f["head"].unitsPerEm
    cmap, hmtx = f.getBestCmap(), f["hmtx"]
    return sum(hmtx[cmap[ord(c)]][0] for c in text) * size / upm + tracking * size * (len(text) - 1)


def line(text, name, size, x, y, tracking=0.0, anchor="start"):
    """One line of text as a path, its baseline at y."""
    f = font(name)
    upm = f["head"].unitsPerEm
    cmap, hmtx, glyphs = f.getBestCmap(), f["hmtx"], f.getGlyphSet()
    scale = size / upm
    if anchor == "middle":
        x -= width(text, name, size, tracking) / 2
    pen = SVGPathPen(glyphs)
    cursor = x
    for c in text:
        g = cmap[ord(c)]
        glyphs[g].draw(TransformPen(pen, (scale, 0, 0, -scale, cursor, y)))
        cursor += hmtx[g][0] * scale + tracking * size
    return pen.getCommands()


def path(d, fill):
    return f'<path fill="{fill}" d="{d}"/>'


out = [
    f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} {H}" width="{W}" height="{H}">',
    "<title>The Book Production Schema</title>",
    "<desc>The cover: the title in a serif type above a pattern of nested frames, the subtitle in italic, the author and the publisher in a sans-serif type, dark on a warm paper colour.</desc>",
    f'<rect width="{W}" height="{H}" fill="{PAPER}"/>',
    path(line("BOOK PRODUCTION PRESS", "sans-bold", 46, W / 2, 230, tracking=0.18, anchor="middle"), INK),
]
y = 620
for word in ["The Book", "Production", "Schema"]:
    out.append(path(line(word, "serif-bold", 200, 160, y), INK))
    y += 230
out.append(f'<rect x="160" y="{y - 120}" width="420" height="10" fill="{ACCENT}"/>')
y += 20
for part in ["The documentation of an open", "standard for book production"]:
    out.append(path(line(part, "serif-it", 72, 160, y), INK))
    y += 96
# The motif: a book's structure, frames within frames.
top = 1720
for i, (w, h) in enumerate([(1280, 520), (1000, 380), (720, 240), (440, 100)]):
    x0 = (W - w) / 2
    y0 = top + (520 - h) / 2
    colour = ACCENT if i == 3 else INK
    out.append(f'<rect x="{x0}" y="{y0}" width="{w}" height="{h}" fill="none" stroke="{colour}" stroke-width="8"/>')
out.append(path(line("Sean Harrison", "sans", 84, W / 2, 2420, anchor="middle"), INK))
out.append("</svg>")
print("\n".join(out))
