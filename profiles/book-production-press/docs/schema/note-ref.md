<!-- Generated from book-production-press 0.2.0 by `pubstandard docs schema`; the profile is the source, and the next release regenerates this file. -->

# note-ref

The in-text note reference, holding the link to the note.

| | |
|---|---|
| Element and class | `span.note-reference` |
| Kind | character |
| Word and InDesign style | `Note Reference` |

## Rules

| Rule | Severity | What it says | Citation |
|---|---|---|---|
| `note.ref.role` | failure | A note reference holds a link with role doc-noteref to its note. | DPUB-ARIA 1.1 doc-noteref; DAISY Knowledge Base html/notes |

## CSS

```css
span.note-reference {
  font-size: 0.75em;
  vertical-align: super;
  line-height: 0;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
span = element span { span.attrs, attribute class { bps.class.span }?, span.content }
```
