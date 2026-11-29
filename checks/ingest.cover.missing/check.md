# ingest.cover.missing

A book has a cover.

## What is examined

The manuscript, for a cover of its own (the profile's cover section, or a picture that is the cover's image), and what the submission hands over beside the manuscript: the cover's image (`cover.png`, `cover.jpg` or `cover.jpeg`) and its description (`cover.txt`), which becomes the image's text alternative.

## Parameters

None.

## The finding

One finding when the manuscript carries no cover and the submission hands over no image for one. The book is made without a cover, and what a book with no cover is, the audit's cover checks judge. A manuscript that carries its own cover keeps it, whatever is handed over. A description with no image is no cover. The finding names no text of the manuscript.

## Citation

Book Production Schema, `docs/conversion-spec.md` §8 (the cover may be given with the manuscript); EPUB 3.3 Appendix D.6.1 (the cover-image property) and DAISY Knowledge Base, html/cover, which the audit's cover checks hold a book to.

## Severity

`warning`: the book is made, and the audit's cover checks decide what a book with no cover is under the house's rules.

## Repair

Hand the cover over with the manuscript, its image and its description, or put the cover in the manuscript as the editorial guide gives it.

## Fixtures

Generated from the base specimen's manuscript, never edited by hand; the next release regenerates them. No manuscript by itself raises this finding: it is raised of a submission, so each fixture is a folder holding what a submission hands over, the manuscript and what stands beside it.

- `failing/manuscript.docx`: the base specimen's manuscript, in which the cover is taken out (its code and its picture), with nothing beside it.
- `passing/manuscript.docx`, `passing/cover.png` and `passing/cover.txt`: the same manuscript, with the cover handed over beside it, its image and its description. The package made from them has the cover's document, first in the reading order.
- The base specimen's manuscript itself, `exemplar/base/manuscript/`, which carries its own cover, passes too.
