# book-production-press: the InDesign styles

*Generated from `book-production-press 0.2.0`; the profile is the source, and the next release regenerates this file. The same list as data is `manifest.yaml` beside it.*

A template for this profile has these 69 styles, named exactly so, each at the root of its panel and not in a style group: an exported document applies each by name, and a style it does not find is made new, with no design. Check a template with its copy saved as IDML (File, Save As, InDesign Markup).

| Kind | Styles |
|---|---|
| paragraph | 54 (17 base styles, 34 built on them, 3 for breaks) |
| character | 8 |
| table | 1 |
| cell | 2 |
| object | 3 |
| list | 1 |

## Design these: the base styles

Every other paragraph style is based on one of these, so the template's working design is the design of these 17. Set each one's type, then give a style built on one only what it has of its own. A base style based on `[No Paragraph Style]` takes nothing from another style.

| Style | Based on | What it is for |
|---|---|---|
| `Text` | `[No Paragraph Style]` | `text`: An indented body paragraph. |
| `Text First` | `Text` | `text-first`: The first paragraph after a heading or a block, set full out. |
| `Text Break` | `Text` | `text-break`: A full-out paragraph after a space break. |
| `Title` | `[No Paragraph Style]` | design only: no paragraph is set in it; the styles based on it follow it |
| `Subtitle` | `[No Paragraph Style]` | `subtitle`: A section subtitle, inside the section's header. |
| `Number` | `[No Paragraph Style]` | design only: no paragraph is set in it; the styles based on it follow it |
| `Head A` | `[No Paragraph Style]` | `head-a`: An interior head of rank A; which rank a section takes is the editor's choice, and its depth is its nesting. |
| `Head B` | `[No Paragraph Style]` | `head-b`: An interior head of rank B; which rank a section takes is the editor's choice, and its depth is its nesting. |
| `Caption` | `[No Paragraph Style]` | design only: no paragraph is set in it; the styles based on it follow it |
| `Credits` | `[No Paragraph Style]` | design only: no paragraph is set in it; the styles based on it follow it |
| `Note` | `[No Paragraph Style]` | design only: no paragraph is set in it; the styles based on it follow it |
| `List 1` | `[No Paragraph Style]` | `list`: An unordered list with no marker. (level 1: marked `•`) |
| `List 2` | `[No Paragraph Style]` | `list`: An unordered list with no marker. (level 2: marked `–`) |
| `List 3` | `[No Paragraph Style]` | `list`: An unordered list with no marker. (level 3: marked `▪`) |
| `Entry` | `[No Paragraph Style]` | design only: no paragraph is set in it; the styles based on it follow it |
| `Table Text` | `[No Paragraph Style]` | `table-text`: A paragraph in a data cell. |
| `Table Head` | `Table Text` | `table-head`: A paragraph in a header cell. |

## Paragraph styles built on them

Set "Based On" as the table says and leave the rest to the base style until the design gives a style something of its own. A list's level takes its bullet or its numbering in the style, so that no number is typed.

| Style | Based on | What it is for |
|---|---|---|
| `Title Page Title` | `Title` | `title-page-title`: The heading that opens title page. |
| `Title Page Edition` | `Text` | `title-page-edition`: The edition line of the title page. |
| `Title Page Publisher` | `Text` | `title-page-publisher`: The publisher line of the title page. |
| `Copyright Title` | `Title` | `copyright-title`: The heading that opens copyright. |
| `Copyright Text` | `Text` | `copyright-text`: A paragraph of the copyright page. |
| `TOC Title` | `Title` | `toc-title`: The heading that opens toc. |
| `TOC Level 1` | `Text` | `toc-list`: The ordered list of contents items. (level 1: no marker) |
| `TOC Level 2` | `Text` | `toc-list`: The ordered list of contents items. (level 2: no marker) |
| `Introduction Title` | `Title` | `introduction-title`: The heading that opens introduction. |
| `Chapter Title` | `Title` | `chapter-title`: The heading that opens chapter. |
| `Chapter Number` | `Number` | `chapter-number`: The number line of a chapter opener. |
| `Bibliography Title` | `Title` | `bibliography-title`: The heading that opens bibliography. |
| `Bibliography Entry` | `Entry` | `bibliography-entry`: One work cited. |
| `About the Author Title` | `Title` | `about-the-author-title`: The heading that opens about the author. |
| `Authors` | `Text` | `authors`: One author line of a section or the title page. |
| `Box Title` | `Title` | `box-title`: The heading that opens box. |
| `Box Text First` | `Text First` | `box-text-first`: The first paragraph in a box, or after a heading in one. |
| `Box Text` | `Text` | `box-text`: A paragraph in a box. |
| `Box List 1` | `List 1` | `box-list`: A bulleted list in a box. (level 1: marked `•`) |
| `Footnote Text` | `Text` | `footnote-text`: A paragraph of footnote text. |
| `Quote Text` | `Text` | `quote-text`: A paragraph of a block quotation. |
| `List Head` | `Text` | `list-head`: The head of a list, in a paragraph of its own directly above the list. |
| `List Number 1` | `List 1` | `list-number`: A numbered list. (level 1: numbered `decimal`, as `%1.`, in the list `List Number`) |
| `List Number 2` | `List 2` | `list-number`: A numbered list. (level 2: numbered `lower-alpha`, as `%2.`, in the list `List Number`) |
| `List Number 3` | `List 3` | `list-number`: A numbered list. (level 3: numbered `lower-roman`, as `%3.`, in the list `List Number`) |
| `List Bullet 1` | `List 1` | `list-bullet`: A bulleted list. (level 1: marked `•`) |
| `List Bullet 2` | `List 2` | `list-bullet`: A bulleted list. (level 2: marked `•`) |
| `List Bullet 3` | `List 3` | `list-bullet`: A bulleted list. (level 3: marked `•`) |
| `Figure Caption` | `Caption` | `figure-caption`: The caption of a figure, with its label and number. |
| `Figure Media` | `Text` | `figure-media`: The paragraph that holds the figure's image. |
| `Figure Alt` | `Text` | `figure-alt`: The alternative text, as typed in the manuscript; the converter moves it to the image's alt. |
| `Figure Credits` | `Credits` | `figure-credits`: The credit line of a figure. |
| `Table Caption` | `Caption` | `table-caption`: The caption of a table, with its label and number. |
| `Table Note` | `Note` | `table-note`: A note under a table. |

## Break styles

A forced break in the manuscript is exported as an empty paragraph in one of these, which makes the break by its "Start Paragraph" setting (Keep Options).

| Style | Based on | What it is for |
|---|---|---|
| `ForceNextPage` | `[No Paragraph Style]` | an empty paragraph that forces a break: set its start to the next page |
| `ForceOddPage` | `[No Paragraph Style]` | an empty paragraph that forces a break: set its start to the next odd page |
| `ForceEvenPage` | `[No Paragraph Style]` | an empty paragraph that forces a break: set its start to the next even page |

## Character styles

Each is based on `[None]`, and sets only what it changes.

| Style | Based on | What it is for |
|---|---|---|
| `Emphasis` | `[None]` | `emphasis`: Emphasis (italic). |
| `Strong` | `[None]` | `strong`: Strong (bold). |
| `Superscript` | `[None]` | `superscript`: Superscript. |
| `Subscript` | `[None]` | `subscript`: Subscript. |
| `Small Caps` | `[None]` | `small-caps`: Small capitals. |
| `Citation` | `[None]` | `citation`: The title of a cited work. |
| `URL` | `[None]` | `url`: An external URL's text, inside its link, so a long URL can break. |
| `Note Reference` | `[None]` | `note-ref`: The in-text note reference, holding the link to the note. |

## Table styles

The style of a whole table; it may name the cell styles below for its header and body rows.

| Style | Based on | What it is for |
|---|---|---|
| `Table` | `[No Table Style]` | `table`: A data table, in its wrapper; thead and tbody as row groups; header cells scoped. |

## Cell styles

An exported table applies one to each cell.

| Style | Based on | What it is for |
|---|---|---|
| `Header Cell` | `[None]` | `header-cell`: A header cell, scoped by the algorithm: colgroup, rowgroup, row or col. |
| `Data Cell` | `[None]` | `data-cell`: A data cell. |

## Object styles

An image is exported as an anchored placeholder frame in its object style, for the typesetter to place the picture in.

| Style | Based on | What it is for |
|---|---|---|
| `Cover Image` | `[None]` | `cover-image`: The cover image, in a paragraph of the cover document. |
| `Image` | `[None]` | `image`: An image: alt always; empty alt only when presentational; no title. |
| `Image Inline` | `[None]` | `image-inline`: An image in the line of text. |

## Lists

A named list (Type, Bulleted and Numbered Lists, Define Lists), which the numbered paragraph styles above refer to by level.

| Style | Based on | What it is for |
|---|---|---|
| `List Number` |  | `list-number`: A numbered list. |
