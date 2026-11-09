<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# poetry

A poem or a passage of verse, a paragraph to the line; a break line opens a stanza.

| | |
|---|---|
| Selector | `div.poetry` |
| Kind | group |
| Feature | `Poetry`: the first part of the style names of everything within it |
| Code | `<poetry>` |
| In a manuscript | the code `<poetry>`, or its members' styles (`Poetry Title`, `Poetry Line 1`, `Poetry Line 1 Break`, `Poetry Line 2`, `Poetry Line 2 Break`, `Poetry Credits`) |

## Structure

- within it: [`poetry-title`](poetry-title.md) or [`poetry-line-1`](poetry-line-1.md) or [`poetry-line-1-break`](poetry-line-1-break.md) or [`poetry-line-2`](poetry-line-2.md) or [`poetry-line-2-break`](poetry-line-2-break.md) or [`poetry-credits`](poetry-credits.md)

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
division =
  element div { division.attrs, attribute class { bps.class.div }?, division.content }
```
