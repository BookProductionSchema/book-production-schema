# css.units

Font sizes are relative, and media queries only target what the house's targets read.

## What is examined

Every declaration and every `@media` rule of every stylesheet of the manifest, comments ignored.

## Parameters

| Parameter | Default in the base | Meaning |
|---|---|---|
| `absolute` | `[px, pt, pc, cm, mm, in, q]` | the units a `font-size` may not use |
| `forbid_rem` | `false` | whether a `rem` length is a finding |
| `media_queries` | `{ kindle: [amzn-kf8, amzn-mobi] }` | for each target, the media types it allows in a query |

A media query is allowed when each of its comma-separated queries names a media type that a target the profile declares (`targets`) allows. A query of features alone (`@media (min-width: …)`) names none. `rem` is supported by current reading systems, Kindle among them (Kindle Publishing Guidelines 2026.3, Appendix B, §18.1: `rem` is a supported unit of `font-size`, margins and padding), so the base allows it; a house that serves older ones sets `forbid_rem`.

## The finding

One finding at the line of each `font-size` in an absolute unit; one at the line of each `rem` length when `forbid_rem` is set; one at the line of each `@media` rule no target allows.

## Citation

Amazon Kindle Publishing Guidelines, version 2026.3, §11.3.4 ("Avoid using fixed values such as points and pixels for CSS properties such as font-size … specify these values in ems or percentages") and Appendix D (media queries: the `amzn-kf8` and `amzn-mobi` media types); WCAG 2.2 SC 1.4.4 (resize text). Read 3 November 2026.

## Severity

`warning`, weight 1: a fixed font size defeats the reader's choice of size; a media query no target reads is dead code, or worse, read by a device it was not written for.

## Repair

Set font sizes in `em` or `%`, relative to the body text. Move what a media query does into the default rules, or into a query of a media type the house's targets read.

## Fixtures

Generated from the base profile, never edited by hand; the next release regenerates them.

- `failing/`: a title's own stylesheet sets `font-size: 12pt`.
- `passing/`: the catalogue's minimal EPUB, which passes every check of the base.
