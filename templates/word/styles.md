# bps-base: the Word styles

*Generated from `bps-base 0.4.0`; the profile is the source, and the next release regenerates this file. The same list as data is `manifest.yaml` beside it.*

A template for this profile has these 161 paragraph, character and table styles, and its lists, beside the four defaults Word requires (`Normal`, `Default Paragraph Font`, `Normal Table`, `No List`). A style takes everything from the style it is based on and adds only what is set on it. The tree below is about appearance: a style sits under the style it most looks like, so that a change to the design touches as few styles as it can. So the template is designed from the top of the tree down, each thing once, on the highest style that it is true of.

| Kind | Styles |
|---|---|
| paragraph | 149 (29 directly on `Normal`; 25 that others follow; 3 hidden, for design only) |
| character | 11 |
| table | 1 |
| list (a numbering definition) | 10 |

## The order to design in

Work from the parent down, and give a child only what it has of its own.

1. **`Normal`, and the document's defaults.** Every paragraph style is based on `Normal`, at one step or more: its typeface, size and line spacing are every style's until a style says otherwise. It is the direct parent of 29 styles. Set here what is true of the whole book.
2. **The styles on `Normal` that others follow**, each with the number of styles under it: `Title` (31), `List 1` (27), `Text` (20), `Figure Caption` (8), `Section Title` (6), `Source` (6), `TOC 1` (5), `Index 1` (4), `Number` (3), `Poetry Line 1` (3), `Dialogue Speech 1` (2), `Table Text` (2), `Bibliography Entry` (1), `List Term` (1), `List Definition` (1). What is set on one reaches every style under it.
3. **The styles lower down that others follow**, each after the style it is based on: `Copyright Text` (5), `Epigraph Text` (1), `Box Text` (1), `Footnote Text` (3), `Quote Text` (3), `Poetry Line 2` (1), `List 2` (8), `List 3` (8), `Figure Alt` (1), `Table Head` (1).
4. **A style under another**, only for what it has of its own. Left alone, it follows the style it is based on, and a change there reaches it.
5. **The 14 styles that stand alone on `Normal`**, each by itself: `Section`, `Endorsements Text`, `Title Page Edition`, `Title Page Publisher`, `Dedication Text`, `Table of Figures`, `Head A`, `Head B`, `Head C`, `Head D`, `Subtitle`, `Authors`, `Signature`, `List Head`.
6. **What is outside the tree**: the character styles and the table's, and each list's markers and indents, which are set on the list and not on a paragraph style.

## The tree

Every paragraph style, under the style it is based on: 149 styles under `Normal`, 29 of them directly on it. A style in bold has styles under it. A *hidden* style is for design only and is not in a writer's list of styles.

- **Normal** (149 under it)
  - Section
  - **Title** (31 under it, hidden)
    - Endorsements Title
    - Half Title
    - Series Page Title
    - Title Page Title
    - Copyright Title
    - TOC Title
    - LOI Title
    - LOT Title
    - LOA Title
    - LOV Title
    - Foreword Title
    - Preface Title
    - Acknowledgements Title
    - Introduction Title
    - Abbreviations Title
    - Chronology Title
    - Front Matter Title
    - Prologue Title
    - Part Title
    - Chapter Title
    - Conclusion Title
    - Epilogue Title
    - Afterword Title
    - Appendix Title
    - Endnotes Title
    - Glossary Title
    - Bibliography Title
    - Contributors Title
    - Index Title
    - About the Author Title
    - Back Matter Title
  - **Section Title** (6 under it, hidden)
    - Part TOC Title
    - Chapter Endnotes Title
    - Chapter References Title
    - Box Title
    - Poetry Title
    - Dialogue Title
  - **Number** (3 under it, hidden)
    - Part Number
    - Chapter Number
    - Appendix Number
  - Endorsements Text
  - Title Page Edition
  - Title Page Publisher
  - Dedication Text
  - **TOC 1** (5 under it)
    - TOC 2
    - TOC Front
    - TOC Part
    - TOC Back
    - Part TOC Level 1
  - Table of Figures
  - **Bibliography Entry** (1 under it)
    - Chapter References Entry
  - **Index 1** (4 under it)
    - Index Heading
    - Index 2
    - Index 3
    - Index 4
  - Head A
  - Head B
  - Head C
  - Head D
  - Subtitle
  - Authors
  - **Text** (20 under it)
    - **Copyright Text** (5 under it)
      - Copyright Head
      - Copyright Break
      - Copyright Notice
      - Copyright CIP
      - Copyright Colophon
    - **Epigraph Text** (1 under it)
      - Epigraph Page Text
    - **Box Text** (1 under it)
      - Box Text First
    - **Footnote Text** (3 under it)
      - Chapter Endnotes Note 1
      - Endnotes Note 1
      - Endnote Text
    - Text First
    - Text Break
    - **Quote Text** (3 under it)
      - Pull Quote Text
      - Block
      - Block Equation
  - Signature
  - **Source** (6 under it)
    - Endorsements Credits
    - Epigraph Page Credits
    - Epigraph Credits
    - Poetry Credits
    - Figure Credits
    - Table Credits
  - **Poetry Line 1** (3 under it)
    - Poetry Line 1 Break
    - **Poetry Line 2** (1 under it)
      - Poetry Line 2 Break
  - **Dialogue Speech 1** (2 under it)
    - Dialogue Speech 2
    - Dialogue Speech Break
  - List Head
  - **List 1** (27 under it)
    - Box List 1
    - List Number 1
    - List Alpha Upper 1
    - List Alpha Lower 1
    - List Roman Upper 1
    - List Roman Lower 1
    - List Legal 1
    - List Unnumbered 1
    - **List 2** (8 under it)
      - List Number 2
      - List Alpha Upper 2
      - List Alpha Lower 2
      - List Roman Upper 2
      - List Roman Lower 2
      - List Legal 2
      - List Unnumbered 2
      - List Bullet 2
    - **List 3** (8 under it)
      - List Number 3
      - List Alpha Upper 3
      - List Alpha Lower 3
      - List Roman Upper 3
      - List Roman Lower 3
      - List Legal 3
      - List Unnumbered 3
      - List Bullet 3
    - List Bullet 1
  - **List Term** (1 under it)
    - Glossary Term
  - **List Definition** (1 under it)
    - Glossary Definition
  - **Figure Caption** (8 under it)
    - Figure Media
    - **Figure Alt** (1 under it)
      - Long Description Text
    - Figure Note
    - Table Caption
    - Table Note
    - Audio Caption
    - Video Caption
  - **Table Text** (2 under it)
    - **Table Head** (1 under it)
      - Table Subhead

No style is more than 3 steps below `Normal`: `Normal`, `Text`, `Copyright Text`, `Copyright Head`.

## The styles others follow

The 25 styles that have styles under them, in the profile's order.

| Style | Based on | In the styles pane | Directly on it | Under it | What it is for |
|---|---|---|---|---|---|
| `Title` | `Normal` | hidden | 31 | 31 | design only: no paragraph is left in it; the styles under it follow it |
| `Section Title` | `Normal` | hidden | 6 | 6 | design only: no paragraph is left in it; the styles under it follow it |
| `Number` | `Normal` | hidden | 3 | 3 | design only: no paragraph is left in it; the styles under it follow it |
| `Copyright Text` | `Text` | shown | 5 | 5 | `copyright-text`: A paragraph of the copyright page. |
| `TOC 1` | `Normal` | shown | 5 | 5 | `toc-list`: The ordered list of contents items. (its level 1) |
| `Epigraph Text` | `Text` | shown | 1 | 1 | `epigraph-text`: A paragraph of a chapter epigraph. |
| `Bibliography Entry` | `Normal` | shown | 1 | 1 | `bibliography-entry`: One work cited. |
| `Index 1` | `Normal` | shown | 4 | 4 | `index-list`: A list of index entries at one level. (its level 1) |
| `Box Text` | `Text` | shown | 1 | 1 | `box-text`: A paragraph in a box. |
| `Footnote Text` | `Text` | shown | 3 | 3 | `footnote-text`: A paragraph of footnote text. |
| `Text` | `Normal` | shown | 7 | 20 | `text`: An indented body paragraph. |
| `Source` | `Normal` | shown | 6 | 6 | `source`: A source line. |
| `Quote Text` | `Text` | shown | 3 | 3 | `quote-text`: A paragraph of a block quotation. |
| `Poetry Line 1` | `Normal` | shown | 2 | 3 | `poetry-line-1`: A line of verse. |
| `Poetry Line 2` | `Poetry Line 1` | shown | 1 | 1 | `poetry-line-2`: An indented line of verse. |
| `Dialogue Speech 1` | `Normal` | shown | 2 | 2 | `dialogue-speech-1`: A speech. |
| `List 1` | `Normal` | shown | 11 | 27 | `list`: An unordered list with no marker. (its level 1) |
| `List 2` | `List 1` | shown | 8 | 8 | `list`: An unordered list with no marker. (its level 2) |
| `List 3` | `List 1` | shown | 8 | 8 | `list`: An unordered list with no marker. (its level 3) |
| `List Term` | `Normal` | shown | 1 | 1 | `list-definition-term`: A term in a definition list. |
| `List Definition` | `Normal` | shown | 1 | 1 | `list-definition-definition`: The definition of a term in a definition list. |
| `Figure Caption` | `Normal` | shown | 7 | 8 | `figure-caption`: The caption of a figure: its paragraphs, the first with the label, the number and, where one is marked, the title. |
| `Figure Alt` | `Figure Caption` | shown | 1 | 1 | `figure-alt`: The alternative text, as typed in the manuscript; the converter moves it to the image's alt. |
| `Table Head` | `Table Text` | shown | 1 | 1 | `table-head`: A paragraph in a header cell. |
| `Table Text` | `Normal` | shown | 1 | 2 | `table-text`: A paragraph in a data cell. |

**Hidden from the styles pane:** `Title`, `Section Title`, `Number`. Each is a style that is no paragraph's own in this profile: it is there to be designed, and the styles under it are what a writer applies. Word keeps it out of the styles pane and the gallery, and shows it in the full list of styles (Format, Style), where it is changed like any other.

## The lists and their level styles

A list level depends on its parent in the tree and also on its list. The list (a numbering definition) sets the marker and the indent of each level, and the level's paragraph style sets everything else. A marker or an indent is changed on the list, not on the paragraph. These are the lists that are lists in Word; a list with no marker is not one, and its levels are below.

| List | Its levels, each with its marker |
|---|---|
| `Chapter Endnotes List` | 1: `Chapter Endnotes Note 1` (`%1.`, decimal) |
| `Endnotes List` | 1: `Endnotes Note 1` (`%1.`, decimal) |
| `Box List` | 1: `Box List 1` (`•`) |
| `List Number` | 1: `List Number 1` (`%1.`, decimal); 2: `List Number 2` (`%2.`, lowerLetter); 3: `List Number 3` (`%3.`, lowerRoman) |
| `List Alpha Upper` | 1: `List Alpha Upper 1` (`%1.`, upperLetter); 2: `List Alpha Upper 2` (`%2.`, decimal); 3: `List Alpha Upper 3` (`%3.`, lowerRoman) |
| `List Alpha Lower` | 1: `List Alpha Lower 1` (`%1.`, lowerLetter); 2: `List Alpha Lower 2` (`%2.`, lowerRoman); 3: `List Alpha Lower 3` (`%3.`, decimal) |
| `List Roman Upper` | 1: `List Roman Upper 1` (`%1.`, upperRoman); 2: `List Roman Upper 2` (`%2.`, upperLetter); 3: `List Roman Upper 3` (`%3.`, decimal) |
| `List Roman Lower` | 1: `List Roman Lower 1` (`%1.`, lowerRoman); 2: `List Roman Lower 2` (`%2.`, lowerLetter); 3: `List Roman Lower 3` (`%3.`, decimal) |
| `List Legal` | 1: `List Legal 1` (`%1.`, decimal); 2: `List Legal 2` (`%1.%2.`, decimal); 3: `List Legal 3` (`%1.%2.%3.`, decimal) |
| `List Bullet` | 1: `List Bullet 1` (`•`); 2: `List Bullet 2` (`•`); 3: `List Bullet 3` (`•`) |

**The levels of a list with no marker:** `TOC 1`, `TOC 2`, `Table of Figures`, `Part TOC Level 1`, `Index 1`, `Index 2`, `Index 3`, `Index 4`, `List Unnumbered 1`, `List Unnumbered 2`, `List Unnumbered 3`, `List 1`, `List 2`, `List 3`. A list with no marker (a contents, an index, a plain list) is not a list in Word, so each of these is a plain paragraph style: it names no list, the template holds no list definition for it, and Word shows no marker and no empty number before it. It stands where its own style puts it, and its indent is designed on the style; where the style says nothing, a first level is at the margin and each level below it a quarter of an inch further in.

**Levels that stand where their base does:** `Part TOC Level 1` (on `TOC 1`), `List Unnumbered 1` (on `List 1`), `List Unnumbered 2` (on `List 2`), `List Unnumbered 3` (on `List 3`). Each is based on a level of another list with no marker, at its own depth, and has that level's indent with the rest of its paragraph format: the template gives it none of its own, so moving the one moves the other.

## Outside the tree

These follow no other style of the profile: each is designed by itself.

**`Section`**, based on `Normal`: the paragraph style of a section code, which is read by the conversion and never printed. Nothing follows it.

**Character styles** (11), each based on `Default Paragraph Font` and setting only what it changes in the paragraph it is in: `TOC Authors`, `Caption Title`, `Equation Inline`, `Emphasis`, `Strong`, `Superscript`, `Subscript`, `Small Caps`, `Citation`, `URL`, `Note Reference`.

**Table styles** (1), based on `Normal Table`: `Table`. The paragraphs in a table's cells are in paragraph styles of the tree.
