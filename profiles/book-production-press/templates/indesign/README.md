# Book Production Press: the InDesign template

The house's InDesign style manifest, and the place of its InDesign template. The template is made by hand in InDesign; the two lists here are generated from the house profile, `../../book-production-press.yaml`, and say what it must hold: the styles of the entries the house keeps, and no others.

| File | Written | What it is |
|---|---|---|
| `manifest.yaml` | generated | every InDesign style the house needs, by kind, each with the style it is based on, the entries it carries and, for a list's level, its numbering |
| `styles.md` | generated | the same list to build the template from: the base styles to design first, then each kind, each style with what it is for |
| `book-production-press.indt` | by hand | the template. Not yet made |
| `book-production-press.idml` | by hand | the template's copy saved as IDML (File, Save As, InDesign Markup), which is what a check of the template reads. Saved again whenever the template's styles change |

## Building it

1. **The styles.** Make every style `styles.md` lists, named exactly so, of the kind it says, at the root of its panel and not in a style group: 53 paragraph styles, 8 character styles, 1 table style, 2 cell styles, 3 object styles and 1 named list.
2. **The design, on the base styles.** Seventeen of the paragraph styles are base styles: `Text`, `Text First`, `Text Break`, `Title`, `Subtitle`, `Number`, `Head A`, `Head B`, `Caption`, `Credits`, `Note`, `List 1` to `List 3`, `Entry`, `Table Text` and `Table Head`. Design these. Set every other paragraph style's "Based On" as `styles.md` says and give it only what it has of its own: `Chapter Title` follows `Title`, `Box Text First` follows `Text First`, `Figure Caption` follows `Caption`. Six of the base styles (`Title`, `Number`, `Caption`, `Credits`, `Note`, `Entry`) are for design only: no paragraph of a book is set in one.
3. **The lists.** A list's level carries its bullet or its numbering in its paragraph style. Define the list `List Number`, and have `List Number 1` to `List Number 3` refer to it at levels 1 to 3.
4. **The breaks.** `ForceNextPage`, `ForceOddPage` and `ForceEvenPage` each start their paragraph on the next page, the next odd page and the next even page.
5. **Footnotes.** The house's specimen letters its footnotes, `a`, `b`, `c`, through the book and does not restart them by chapter: set the document's footnote options so. A footnote's paragraph is `Footnote Text`, and its reference in the text is in the character style `Note Reference`.
6. **Save** the template here as `book-production-press.indt`, and its copy as `book-production-press.idml` beside it.

The template has what else its design needs: master pages, running heads and folios, and their styles. A check lists those as styles no entry uses, which is no fault.

## The check

A check of the template against the profile reads `book-production-press.idml`. A style the lists name and the template lacks fails it. A style based on something other than `styles.md` says is reported and does not fail it. A style of the template's own is listed and does not fail it.
