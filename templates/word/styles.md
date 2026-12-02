# bps-base: the Word styles

*Generated from `bps-base 0.4.0`; the profile is the source, and the next release regenerates this file. The same list as data is `manifest.yaml` beside it.*

A template for this profile has these 164 paragraph, character and table styles, and its lists, beside the four defaults Word requires (`Normal`, `Default Paragraph Font`, `Normal Table`, `No List`). Every paragraph style is based on a base style of the profile, and a base style on another or on Word's `Normal`; so the template is designed from the top of that chain down, each thing once, on the highest style that it is true of.

| Kind | Styles |
|---|---|
| paragraph | 153 (21 base styles, 131 built on them, 1 outside the chain) |
| character | 10 |
| table | 1 |
| list (a numbering definition) | 15 |

## The order to design in

1. **`Normal`, and the document's defaults.** Every paragraph style is based on `Normal`, at one step or more: its typeface, size and line spacing are every style's until a style says otherwise. Set here what is true of the whole book.
2. **`Text`.** 44 styles stand on it, more than on any other base style: 43 directly, the rest through the base styles based on it.
3. **The other base styles**, in the table below: first those based on `Normal`, then those based on another base style, which take that style's design and add their own.
4. **A style built on a base style**, only for what it has of its own. Left alone, it follows its base style, and a change to the base style reaches it.
5. **The styles outside the chain**, each by itself: they follow no base style.

## The chain

Each base style under the style it is based on, with the number of styles based directly on it.

```
Normal
    Title (36)
    Number (3)
    Caption (4)
    Credits (6)
    Note (4)
    Entry (6)
    Term (2)
    Definition (2)
    Head A (0)
    Head B (0)
    Head C (0)
    Head D (0)
    Subtitle (0)
    Text (43)
        Text First (1)
        Text Break (0)
    List 1 (9)
    List 2 (8)
    List 3 (8)
    Table Text (1)
        Table Head (1)
```

No style is more than 3 steps below `Normal`: `Normal`, `Text`, `Text First`, `Box Text First`.

## The base styles

The 21 styles the others follow: 18 based on `Normal`, 3 on another base style.

| Base style | Based on | In the styles pane | Based directly on it | What it is for |
|---|---|---|---|---|
| `Title` | `Normal` | hidden | 36 | design only: no paragraph is left in it; the styles based on it follow it |
| `Number` | `Normal` | hidden | 3 | design only: no paragraph is left in it; the styles based on it follow it |
| `Caption` | `Normal` | hidden | 4 | design only: no paragraph is left in it; the styles based on it follow it |
| `Credits` | `Normal` | hidden | 6 | design only: no paragraph is left in it; the styles based on it follow it |
| `Note` | `Normal` | hidden | 4 | design only: no paragraph is left in it; the styles based on it follow it |
| `Entry` | `Normal` | hidden | 6 | design only: no paragraph is left in it; the styles based on it follow it |
| `Term` | `Normal` | hidden | 2 | design only: no paragraph is left in it; the styles based on it follow it |
| `Definition` | `Normal` | hidden | 2 | design only: no paragraph is left in it; the styles based on it follow it |
| `Head A` | `Normal` | shown | 0 | `head-a`: An interior head of rank A; which rank a section takes is the editor's choice, and its depth is its nesting. |
| `Head B` | `Normal` | shown | 0 | `head-b`: An interior head of rank B; which rank a section takes is the editor's choice, and its depth is its nesting. |
| `Head C` | `Normal` | shown | 0 | `head-c`: An interior head of rank C; which rank a section takes is the editor's choice, and its depth is its nesting. |
| `Head D` | `Normal` | shown | 0 | `head-d`: An interior head of rank D; which rank a section takes is the editor's choice, and its depth is its nesting. |
| `Subtitle` | `Normal` | shown | 0 | `subtitle`: A section subtitle, inside the section's header. |
| `Text` | `Normal` | shown | 43 | `text`: An indented body paragraph. |
| `List 1` | `Normal` | shown | 9 | `list`: An unordered list with no marker. (its level 1) |
| `List 2` | `Normal` | shown | 8 | `list`: An unordered list with no marker. (its level 2) |
| `List 3` | `Normal` | shown | 8 | `list`: An unordered list with no marker. (its level 3) |
| `Table Text` | `Normal` | shown | 1 | `table-text`: A paragraph in a data cell. |
| `Text First` | `Text` | shown | 1 | `text-first`: The first paragraph after a heading or a block, set full out. |
| `Text Break` | `Text` | shown | 0 | `text-break`: A full-out paragraph after a space break. |
| `Table Head` | `Table Text` | shown | 1 | `table-head`: A paragraph in a header cell. |

**Hidden from the styles pane:** `Title`, `Number`, `Caption`, `Credits`, `Note`, `Entry`, `Term`, `Definition`. Each is a base style that is no paragraph's own: it is there to be designed, and the styles based on it are what a writer applies. Word keeps it out of the styles pane and the gallery, and shows it in the full list of styles (Format, Style), where it is changed like any other.

## What is based on each base style

The styles based directly on each, in the profile's order. A base style among them is marked, and has its own list.

### `Title` (36)

`Endorsements Title`, `Series Page Title`, `Title Page Title`, `Copyright Title`, `TOC Title`, `LOI Title`, `LOT Title`, `LOA Title`, `LOV Title`, `Foreword Title`, `Preface Title`, `Acknowledgements Title`, `Introduction Title`, `Abbreviations Title`, `Chronology Title`, `Front Matter Title`, `Prologue Title`, `Part Title`, `Part TOC Title`, `Chapter Title`, `Chapter Endnotes Title`, `Chapter References Title`, `Conclusion Title`, `Epilogue Title`, `Afterword Title`, `Appendix Title`, `Endnotes Title`, `Glossary Title`, `Bibliography Title`, `Contributors Title`, `Index Title`, `About the Author Title`, `Back Matter Title`, `Box Title`, `Poetry Title`, `Dialogue Title`

### `Number` (3)

`Part Number`, `Chapter Number`, `Appendix Number`

### `Caption` (4)

`Figure Caption`, `Table Caption`, `Audio Caption`, `Video Caption`

### `Credits` (6)

`Endorsements Credits`, `Epigraph Page Credits`, `Epigraph Credits`, `Poetry Credits`, `Figure Credits`, `Table Credits`

### `Note` (4)

`Chapter Endnotes Note 1`, `Endnotes Note 1`, `Figure Note`, `Table Note`

### `Entry` (6)

`Chapter References Entry`, `Bibliography Entry`, `Index Entry 1`, `Index Entry 2`, `Index Entry 3`, `Index Entry 4`

### `Term` (2)

`Glossary Term`, `List Term`

### `Definition` (2)

`Glossary Definition`, `List Definition`

### `Head A` (0)

No other style is based on it.

### `Head B` (0)

No other style is based on it.

### `Head C` (0)

No other style is based on it.

### `Head D` (0)

No other style is based on it.

### `Subtitle` (0)

No other style is based on it.

### `Text First` (1)

`Box Text First`

### `Text` (43)

`Endorsements Text`, `Half Title Text`, `Title Page Edition`, `Title Page Publisher`, `Copyright Text`, `Copyright Head`, `Copyright Break`, `Copyright Notice`, `Copyright CIP`, `Copyright Colophon`, `Dedication Text`, `Epigraph Page Text`, `TOC Level 1`, `TOC Level 2`, `TOC Front`, `TOC Part`, `TOC Back`, `Part TOC Level 1`, `Epigraph Text`, `Endnote Text`, `Index Letter`, `Authors`, `Box Text`, `Pull Quote Text`, `Footnote Text`, `Text First` (a base style), `Text Break` (a base style), `Block`, `Signature`, `Source`, `Quote Text`, `Poetry Line 1`, `Poetry Line 1 Break`, `Poetry Line 2`, `Poetry Line 2 Break`, `Dialogue Speech 1`, `Dialogue Speech 2`, `Dialogue Speech Break`, `List Head`, `Figure Media`, `Figure Alt`, `Long Description Text`, `Block Equation`

### `Text Break` (0)

No other style is based on it.

### `List 1` (9)

`Box List 1`, `List Number 1`, `List Alpha Upper 1`, `List Alpha Lower 1`, `List Roman Upper 1`, `List Roman Lower 1`, `List Legal 1`, `List Unnumbered 1`, `List Bullet 1`

### `List 2` (8)

`List Number 2`, `List Alpha Upper 2`, `List Alpha Lower 2`, `List Roman Upper 2`, `List Roman Lower 2`, `List Legal 2`, `List Unnumbered 2`, `List Bullet 2`

### `List 3` (8)

`List Number 3`, `List Alpha Upper 3`, `List Alpha Lower 3`, `List Roman Upper 3`, `List Roman Lower 3`, `List Legal 3`, `List Unnumbered 3`, `List Bullet 3`

### `Table Head` (1)

`Table Subhead`

### `Table Text` (1)

`Table Head` (a base style)

## Outside the chain

These follow no base style of the profile: each is designed by itself.

**Paragraph styles based on `Normal` alone** (1): `Section`. `Section` is the style of a section code, which is read by the conversion and never printed.

**Character styles** (10), each based on `Default Paragraph Font` and setting only what it changes in the paragraph it is in: `TOC Authors`, `Equation Inline`, `Emphasis`, `Strong`, `Superscript`, `Subscript`, `Small Caps`, `Citation`, `URL`, `Note Reference`.

**Table styles** (1), based on `Normal Table`: `Table`. The paragraphs in a table's cells are in paragraph styles of the chain.

**Lists** (15): `TOC List`, `Part TOC List`, `Chapter Endnotes List`, `Endnotes List`, `Index List`, `Box List`, `List Number`, `List Alpha Upper`, `List Alpha Lower`, `List Roman Upper`, `List Roman Lower`, `List Legal`, `List Unnumbered`, `List`, `List Bullet`. A list is a numbering definition, which gives each level its number or its bullet; the paragraphs of its levels are paragraph styles of the chain, and are designed there.
