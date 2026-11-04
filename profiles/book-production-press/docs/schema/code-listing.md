<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# code-listing

Program text or markup, set as it is written, line for line; its language in data-language.

| | |
|---|---|
| Element and class | `pre.code-listing` |
| Kind | paragraph |
| Word and InDesign style | `Code Listing` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `bpp.listing.language` | warning | Every code listing names its language in data-language. | Book Production Press style guide (README.md, Code) |

## CSS

```css
pre.code-listing {
  font-family: "Source Code Pro", Menlo, Consolas, "DejaVu Sans Mono", monospace;
  font-size: 0.9em;
  line-height: 1.3;
  text-align: left;
  text-indent: 0;
  white-space: pre-wrap;
  overflow-wrap: break-word;
  margin: 1.35em 0;
  -webkit-hyphens: none;
  hyphens: none;
}

figure.listing > pre.code-listing {
  margin: 0;
}
```

## Content model

From `profiles/book-production-press/grammar/house.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
bps.house.flow =
  element pre {
    attr.common,
    attribute class { bps.class.pre }?,
    attribute data-language { text }?,
    text
  }
```
