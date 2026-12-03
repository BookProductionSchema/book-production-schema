# book-production-press: the Word styles

*Generated from `book-production-press 0.2.0`; the profile is the source, and the next release regenerates this file. The same list as data is `manifest.yaml` beside it.*

A template for this profile has these 60 paragraph, character and table styles, and its lists, beside the four defaults Word requires (`Normal`, `Default Paragraph Font`, `Normal Table`, `No List`). A style takes everything from the style it is based on and adds only what is set on it. The tree below is about appearance: a style sits under the style it most looks like, so that a change to the design touches as few styles as it can. So the template is designed from the top of the tree down, each thing once, on the highest style that it is true of.

| Kind | Styles |
|---|---|
| paragraph | 50 (18 directly on `Normal`; 12 that others follow; 4 hidden, for design only) |
| character | 9 |
| table | 1 |
| list (a numbering definition) | 4 |

## The order to design in

Work from the parent down, and give a child only what it has of its own.

1. **`Normal`, and the document's defaults.** Every paragraph style is based on `Normal`, at one step or more: its typeface, size and line spacing are every style's until a style says otherwise. It is the direct parent of 18 styles. Set here what is true of the whole book.
2. **The styles on `Normal` that others follow**, each with the number of styles under it: `List 1` (9), `Title` (7), `Text` (7), `Figure Caption` (4), `Section Title` (1), `Number` (1), `Source` (1), `TOC Level 1` (1), `Table Text` (1). What is set on one reaches every style under it.
3. **The styles lower down that others follow**, each after the style it is based on: `Box Text` (1), `List 2` (2), `List 3` (2).
4. **A style under another**, only for what it has of its own. Left alone, it follows the style it is based on, and a change there reaches it.
5. **The 9 styles that stand alone on `Normal`**, each by itself: `Section`, `Title Page Edition`, `Title Page Publisher`, `Bibliography Entry`, `Head A`, `Head B`, `Subtitle`, `Authors`, `List Head`.
6. **What is outside the tree**: the character styles and the table's, and each list's markers and indents, which are set on the list and not on a paragraph style.

## The tree

Every paragraph style, under the style it is based on: 50 styles under `Normal`, 18 of them directly on it. A style in bold has styles under it. A *hidden* style is for design only and is not in a writer's list of styles.

- **Normal** (50 under it)
  - Section
  - **Title** (7 under it, hidden)
    - Title Page Title
    - Copyright Title
    - TOC Title
    - Introduction Title
    - Chapter Title
    - Bibliography Title
    - About the Author Title
  - **Section Title** (1 under it, hidden)
    - Box Title
  - **Number** (1 under it, hidden)
    - Chapter Number
  - **Source** (1 under it, hidden)
    - Figure Credits
  - Title Page Edition
  - Title Page Publisher
  - **TOC Level 1** (1 under it)
    - TOC Level 2
  - Bibliography Entry
  - Head A
  - Head B
  - Subtitle
  - Authors
  - **Text** (7 under it)
    - Copyright Text
    - **Box Text** (1 under it)
      - Box Text First
    - Footnote Text
    - Text First
    - Text Break
    - Quote Text
  - List Head
  - **List 1** (9 under it)
    - Box List 1
    - List Number 1
    - **List 2** (2 under it)
      - List Number 2
      - List Bullet 2
    - **List 3** (2 under it)
      - List Number 3
      - List Bullet 3
    - List Bullet 1
  - **Figure Caption** (4 under it)
    - Figure Media
    - Figure Alt
    - Table Caption
    - Table Note
  - **Table Text** (1 under it)
    - Table Head

No style is more than 3 steps below `Normal`: `Normal`, `Text`, `Box Text`, `Box Text First`.

## The styles others follow

The 12 styles that have styles under them, in the profile's order.

| Style | Based on | In the styles pane | Directly on it | Under it | What it is for |
|---|---|---|---|---|---|
| `Title` | `Normal` | hidden | 7 | 7 | design only: no paragraph is left in it; the styles under it follow it |
| `Section Title` | `Normal` | hidden | 1 | 1 | design only: no paragraph is left in it; the styles under it follow it |
| `Number` | `Normal` | hidden | 1 | 1 | design only: no paragraph is left in it; the styles under it follow it |
| `Source` | `Normal` | hidden | 1 | 1 | design only: no paragraph is left in it; the styles under it follow it |
| `TOC Level 1` | `Normal` | shown | 1 | 1 | `toc-list`: The ordered list of contents items. (its level 1) |
| `Box Text` | `Text` | shown | 1 | 1 | `box-text`: A paragraph in a box. |
| `Text` | `Normal` | shown | 6 | 7 | `text`: An indented body paragraph. |
| `List 1` | `Normal` | shown | 5 | 9 | `list`: An unordered list with no marker. (its level 1) |
| `List 2` | `List 1` | shown | 2 | 2 | `list`: An unordered list with no marker. (its level 2) |
| `List 3` | `List 1` | shown | 2 | 2 | `list`: An unordered list with no marker. (its level 3) |
| `Figure Caption` | `Normal` | shown | 4 | 4 | `figure-caption`: The caption of a figure: its paragraphs, the first with the label, the number and, where one is marked, the title. |
| `Table Text` | `Normal` | shown | 1 | 1 | `table-text`: A paragraph in a data cell. |

**Hidden from the styles pane:** `Title`, `Section Title`, `Number`, `Source`. Each is a style that is no paragraph's own in this profile: it is there to be designed, and the styles under it are what a writer applies. Word keeps it out of the styles pane and the gallery, and shows it in the full list of styles (Format, Style), where it is changed like any other.

## The lists and their level styles

A list level depends on its parent in the tree and also on its list. The list (a numbering definition) sets the marker and the indent of each level, and the level's paragraph style sets everything else. A marker or an indent is changed on the list, not on the paragraph. These are the lists that are lists in Word; a list with no marker is not one, and its levels are below.

| List | Its levels, each with its marker |
|---|---|
| `Box List` | 1: `Box List 1` (`•`) |
| `List Number` | 1: `List Number 1` (`%1.`, decimal); 2: `List Number 2` (`%2.`, lowerLetter); 3: `List Number 3` (`%3.`, lowerRoman) |
| `List` | 1: `List 1` (`•`); 2: `List 2` (`–`); 3: `List 3` (`▪`) |
| `List Bullet` | 1: `List Bullet 1` (`•`); 2: `List Bullet 2` (`•`); 3: `List Bullet 3` (`•`) |

**The levels of a list with no marker:** `TOC Level 1`, `TOC Level 2`. A contents line and an index entry have no marker, so each of these is a plain paragraph style: it names no list, the template holds no list definition for it, and Word shows no empty number before it. It stands where its own style puts it, and its indent is designed on the style; where the style says nothing, a first level is at the margin and each level below it a quarter of an inch further in.

## Outside the tree

These follow no other style of the profile: each is designed by itself.

**`Section`**, based on `Normal`: the paragraph style of a section code, which is read by the conversion and never printed. Nothing follows it.

**Character styles** (9), each based on `Default Paragraph Font` and setting only what it changes in the paragraph it is in: `Caption Title`, `Emphasis`, `Strong`, `Superscript`, `Subscript`, `Small Caps`, `Citation`, `URL`, `Note Reference`.

**Table styles** (1), based on `Normal Table`: `Table`. The paragraphs in a table's cells are in paragraph styles of the tree.
