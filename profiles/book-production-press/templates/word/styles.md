# book-production-press: the Word styles

*Generated from `book-production-press 0.2.0`; the profile is the source, and the next release regenerates this file. The same list as data is `manifest.yaml` beside it.*

A template for this profile has these 61 paragraph, character and table styles, and its lists, beside the four defaults Word requires (`Normal`, `Default Paragraph Font`, `Normal Table`, `No List`). Every paragraph style is based on a base style of the profile, and a base style on another or on Word's `Normal`; so the template is designed from the top of that chain down, each thing once, on the highest style that it is true of.

| Kind | Styles |
|---|---|
| paragraph | 52 (17 base styles, 34 built on them, 1 outside the chain) |
| character | 8 |
| table | 1 |
| list (a numbering definition) | 5 |

## The order to design in

1. **`Normal`, and the document's defaults.** Every paragraph style is based on `Normal`, at one step or more: its typeface, size and line spacing are every style's until a style says otherwise. Set here what is true of the whole book.
2. **`Text`.** 15 styles stand on it, more than on any other base style: 14 directly, the rest through the base styles based on it.
3. **The other base styles**, in the table below: first those based on `Normal`, then those based on another base style, which take that style's design and add their own.
4. **A style built on a base style**, only for what it has of its own. Left alone, it follows its base style, and a change to the base style reaches it.
5. **The styles outside the chain**, each by itself: they follow no base style.

## The chain

Each base style under the style it is based on, with the number of styles based directly on it.

```
Normal
    Title (8)
    Number (1)
    Caption (2)
    Credits (1)
    Note (1)
    Entry (1)
    Head A (0)
    Head B (0)
    Subtitle (0)
    Text (14)
        Text First (1)
        Text Break (0)
    List 1 (3)
    List 2 (2)
    List 3 (2)
    Table Text (1)
        Table Head (0)
```

No style is more than 3 steps below `Normal`: `Normal`, `Text`, `Text First`, `Box Text First`.

## The base styles

The 17 styles the others follow: 14 based on `Normal`, 3 on another base style.

| Base style | Based on | In the styles pane | Based directly on it | What it is for |
|---|---|---|---|---|
| `Title` | `Normal` | hidden | 8 | design only: no paragraph is left in it; the styles based on it follow it |
| `Number` | `Normal` | hidden | 1 | design only: no paragraph is left in it; the styles based on it follow it |
| `Caption` | `Normal` | hidden | 2 | design only: no paragraph is left in it; the styles based on it follow it |
| `Credits` | `Normal` | hidden | 1 | design only: no paragraph is left in it; the styles based on it follow it |
| `Note` | `Normal` | hidden | 1 | design only: no paragraph is left in it; the styles based on it follow it |
| `Entry` | `Normal` | hidden | 1 | design only: no paragraph is left in it; the styles based on it follow it |
| `Head A` | `Normal` | shown | 0 | `head-a`: An interior head of rank A; which rank a section takes is the editor's choice, and its depth is its nesting. |
| `Head B` | `Normal` | shown | 0 | `head-b`: An interior head of rank B; which rank a section takes is the editor's choice, and its depth is its nesting. |
| `Subtitle` | `Normal` | shown | 0 | `subtitle`: A section subtitle, inside the section's header. |
| `Text` | `Normal` | shown | 14 | `text`: An indented body paragraph. |
| `List 1` | `Normal` | shown | 3 | `list`: An unordered list with no marker. (its level 1) |
| `List 2` | `Normal` | shown | 2 | `list`: An unordered list with no marker. (its level 2) |
| `List 3` | `Normal` | shown | 2 | `list`: An unordered list with no marker. (its level 3) |
| `Table Text` | `Normal` | shown | 1 | `table-text`: A paragraph in a data cell. |
| `Text First` | `Text` | shown | 1 | `text-first`: The first paragraph after a heading or a block, set full out. |
| `Text Break` | `Text` | shown | 0 | `text-break`: A full-out paragraph after a space break. |
| `Table Head` | `Table Text` | shown | 0 | `table-head`: A paragraph in a header cell. |

**Hidden from the styles pane:** `Title`, `Number`, `Caption`, `Credits`, `Note`, `Entry`. Each is a base style that is no paragraph's own: it is there to be designed, and the styles based on it are what a writer applies. Word keeps it out of the styles pane and the gallery, and shows it in the full list of styles (Format, Style), where it is changed like any other.

## What is based on each base style

The styles based directly on each, in the profile's order. A base style among them is marked, and has its own list.

### `Title` (8)

`Title Page Title`, `Copyright Title`, `TOC Title`, `Introduction Title`, `Chapter Title`, `Bibliography Title`, `About the Author Title`, `Box Title`

### `Number` (1)

`Chapter Number`

### `Caption` (2)

`Figure Caption`, `Table Caption`

### `Credits` (1)

`Figure Credits`

### `Note` (1)

`Table Note`

### `Entry` (1)

`Bibliography Entry`

### `Head A` (0)

No other style is based on it.

### `Head B` (0)

No other style is based on it.

### `Subtitle` (0)

No other style is based on it.

### `Text First` (1)

`Box Text First`

### `Text` (14)

`Title Page Edition`, `Title Page Publisher`, `Copyright Text`, `TOC Level 1`, `TOC Level 2`, `Authors`, `Box Text`, `Footnote Text`, `Text First` (a base style), `Text Break` (a base style), `Quote Text`, `List Head`, `Figure Media`, `Figure Alt`

### `Text Break` (0)

No other style is based on it.

### `List 1` (3)

`Box List 1`, `List Number 1`, `List Bullet 1`

### `List 2` (2)

`List Number 2`, `List Bullet 2`

### `List 3` (2)

`List Number 3`, `List Bullet 3`

### `Table Head` (0)

No other style is based on it.

### `Table Text` (1)

`Table Head` (a base style)

## Outside the chain

These follow no base style of the profile: each is designed by itself.

**Paragraph styles based on `Normal` alone** (1): `Section`. `Section` is the style of a section code, which is read by the conversion and never printed.

**Character styles** (8), each based on `Default Paragraph Font` and setting only what it changes in the paragraph it is in: `Emphasis`, `Strong`, `Superscript`, `Subscript`, `Small Caps`, `Citation`, `URL`, `Note Reference`.

**Table styles** (1), based on `Normal Table`: `Table`. The paragraphs in a table's cells are in paragraph styles of the chain.

**Lists** (5): `TOC List`, `Box List`, `List Number`, `List`, `List Bullet`. A list is a numbering definition, which gives each level its number or its bullet; the paragraphs of its levels are paragraph styles of the chain, and are designed there.
