<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# box

Boxed matter set apart from the running text; labelled uniquely by the generator; heading levels inside continue by default.

| | |
|---|---|
| Selector | `aside.box` |
| Kind | section |
| Labelled | `aria-label`, or `aria-labelledby` naming an id inside it |
| Feature | `Box`: the first part of the style names of everything within it |
| Code | `<box>` |
| In a manuscript | `Box Title`, or the code `<box>` |
| Severity | warning |

## Structure

- may open with a heading, one of [`box-title`](box-title.md); a page marker ([`pagebreak`](pagebreak.md)) before the heading is passed over
- within it: [`box-title`](box-title.md) or [`box-text-first`](box-text-first.md) or [`box-text`](box-text.md) or [`box-list`](box-list.md)

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `vocab.box.labelled` | warning | `box` (aside.box) carries aria-label, or an aria-labelledby that resolves inside it. | WAI-ARIA 1.2 §6.7; DAISY Knowledge Base html/sections |
| `vocab.box.heading` | warning | `box` (aside.box) opens with its heading, one of `box-title`, when it has one. | WCAG 2.2 1.3.1, 2.4.6; DAISY Knowledge Base html/headings; DAISY Knowledge Base navigation/pagebreaks (a page marker stands before the heading its page begins with, and is passed over) |

## CSS

```css
aside.box {
  margin: 1.35em 0;
  padding: 0.5em 0;
  border-top: 1px solid currentColor;
  border-bottom: 1px solid currentColor;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
aside =
  element aside { aside.attrs, attribute class { bps.class.aside }?, aside.content }
```
