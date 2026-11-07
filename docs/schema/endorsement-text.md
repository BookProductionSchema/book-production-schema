<!-- Generated from bps-base 0.4.0; the profile is the source, and the next release regenerates this file. -->

# endorsement-text

One endorsement.

| | |
|---|---|
| Selector | `section.endorsements p.text` |
| Kind | paragraph |
| Within | [`endorsements`](endorsements.md) |
| Word and InDesign style | `Endorsements Text` |

## CSS

```css
section.endorsements > p.text {
  margin-top: 1.4em;
}
```

## Content model

From `grammar/base.rnc`; the classes it may carry are `bps.class.*` in `grammar/classes.rnc`.

```rnc
p = element p { p.attrs, attribute class { bps.class.p }?, p.content }
```
