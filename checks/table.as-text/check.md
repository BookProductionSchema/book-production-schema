# table.as-text

Each table is measured, and one larger than the profile's limits is reported with its measure, so that a person decides whether it stays a table, becomes text or is split.

## What is examined

Every `table` of the documents of the reading order (the spine without the navigation document): its rows (`tr`, nested tables included), its columns (the widest row, each cell counting its `colspan`), its cells (`th` and `td`) and the characters of its text, with each run of whitespace counted as one.

## Parameters

- `max_rows` (default 99): Kindle recommends tables of fewer than 100 rows.
- `max_columns` (default 9): Kindle recommends fewer than 10 columns.
- `max_cells` (default 1800) and `max_characters` (default 20000): Kindle's Enhanced Typesetting does not support a table of more than 1,800 cells and 20,000 characters.

The thresholds of the earlier practice (2,000 characters and 4 columns, house practice of 2019) are a house's to set; the base takes Kindle's published ones, re-verified on 3 November 2026.

## The finding

One finding per table over any limit, at the table, stating its rows, columns, cells and characters and each limit it is over. Only the measure is reported; what to do is a house's decision, which a house makes reviewable by listing the check in `audit.determination.must_review`.

## Citation

Kindle Direct Publishing help, "Table Guidelines - Reflowable" (read 3 November 2026): "Amazon recommends creating tables with less than 100 rows and 10 columns"; "Tables containing more than 1,800 cells and 20,000 characters are not supported"; and HTML tables rather than images of tables, which cannot paginate and which a screen reader cannot read. DAISY Knowledge Base, html/tables.

## Severity

`notice`, weight 1: a large table still reads; on a small screen it may be hard to use, and over Kindle's cell and character limits it falls back from Enhanced Typesetting.

## Repair

Split a long table into tables of fewer rows, each with its header row; split a wide one by columns, repeating the row headers; or, where the data reads as well in sentences or a list, set it as text. Keep it an HTML table rather than an image.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: the first table of the reading order is widened to ten columns.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
