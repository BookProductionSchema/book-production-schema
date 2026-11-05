# css.inline

No styles in the content.

## What is examined

Every element of every spine document.

## Parameters

None.

## The finding

One finding at each `style` element and each element with a `style` attribute.

## Citation

DAISY Knowledge Base, css; WCAG 2.2 SC 1.4.4 (resize text): inline styles defeat the reader's settings.

## Severity

`failure`, weight 1: an inline style overrides the house stylesheet and the reader both.

## Repair

Delete each `style` element and `style` attribute. If the look matters, it belongs to a vocabulary entry: use the entry's class, and let the house stylesheet style it.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: a paragraph of the last spine document carries `style="color: black"`.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
