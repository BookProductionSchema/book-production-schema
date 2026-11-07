<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# list-tick

A list marked with ticks.

| | |
|---|---|
| Selector | `ul.list-tick` |
| Kind | list |
| Word and InDesign style | `List Tick` (the list style; its levels' paragraph styles are below) |

## Levels

| Level | Numbering | Number text | Word style | InDesign style |
|---|---|---|---|---|
| 1 | none | `✓` | `List Tick 1` | `List Tick 1` |
| 2 | none | `✓` | `List Tick 2` | `List Tick 2` |
| 3 | none | `✓` | `List Tick 3` | `List Tick 3` |

## CSS

```css
ul.list-dash,
ul.list-tick {
  list-style-type: none;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `profiles/book-production-press/grammar/classes.rnc`.

```rnc
ul = element ul { ul.attrs, attribute class { bps.class.ul }?, ul.content }
```
