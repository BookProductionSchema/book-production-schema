<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# image

An image: alt always; empty alt only when presentational; no title.

| | |
|---|---|
| Selector | `img` |
| Kind | object |
| InDesign object style | `Image` |
| Code | `<image>` |
| In a manuscript | the code `<image>` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `fig.img.alt` | failure | Every image has alt; an empty alt only with role presentation; no title or aria-label. | WCAG 2.2 1.1.1; DAISY Knowledge Base html/images |

## CSS

```css
img {
  max-width: 100%;
  height: auto;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
img = element img { img.attrs, attribute class { bps.class.img }?, img.content }
```
