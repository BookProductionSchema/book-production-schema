# nav.loi-lot.required

Captioned figures and tables are listed.

## What is examined

The spine's elements of every entry the profile lists in a nav (`structure.nav`: in the base, a `figure` in the `loi` and a table figure in the `lot`), each by its id; against the `loi` and `lot` navs.

## Parameters

None.

## The finding

One finding at the navigation document when figures (tables) exist and there is no `loi` (`lot`) nav; one at each figure (table) the nav does not link.

## Citation

EPUB Structural Semantics Vocabulary (loi, lot); DAISY Knowledge Base, navigation/toc (lists of figures and tables).

## Severity

`failure`: a reader who cannot see the page finds a figure only through the list.

## Repair

Add a list of illustrations (`nav` with `epub:type="loi"`) when the book has figures, and a list of tables (`lot`) when it has tables, each linking every figure or table by its id.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the `loi` nav loses its entry for the figure.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
