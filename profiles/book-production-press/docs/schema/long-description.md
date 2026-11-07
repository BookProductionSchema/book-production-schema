<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# long-description

A figure's long description, immediately after the figure, which points at it with aria-details.

| | |
|---|---|
| Selector | `details` |
| Kind | object |
| Feature | `Long Description`: the first part of the style names of everything within it |
| Code | `<long-description>` |
| In a manuscript | the code `<long-description>`, or its members' styles (`Long Description Text`) |

## Structure

- within it: [`long-description-text`](long-description-text.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `fig.details.pairing` | failure | A long description immediately follows the figure that points at it with aria-details, and has a summary. | WAI-ARIA 1.2 aria-details; DAISY Knowledge Base html/images |
| `fig.details.no-table` | warning | A long description holds no data table; a table belongs in the body. | DAISY Knowledge Base html/tables, html/images (extended descriptions) |

## CSS

```css
details {
  margin: 0 0 1.35em 0;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
details = element details { details.attrs, attribute class { bps.class.details }?, details.content }
```
