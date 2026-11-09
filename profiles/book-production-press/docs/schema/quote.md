<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# quote

A block quotation of one or more paragraphs.

| | |
|---|---|
| Selector | `blockquote` |
| Kind | group |
| Feature | `Quote`: the first part of the style names of everything within it |
| Code | `<quote>` |
| In a manuscript | the code `<quote>`, or its members' styles (`Quote Text`) |

## Structure

- within it: [`quote-text`](quote-text.md)

## CSS

```css
blockquote {
  margin: 1.35em 1.5em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
blockquote =
  element blockquote { blockquote.attrs, attribute class { bps.class.blockquote }?, blockquote.content }
```
