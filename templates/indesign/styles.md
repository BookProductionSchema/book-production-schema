# bps-base: the InDesign styles

*Generated from `bps-base 0.4.0`; the profile is the source, and the next release regenerates this file. The same list as data is `manifest.yaml` beside it.*

A template for this profile has these 179 styles, named exactly so, each at the root of its panel and not in a style group: an exported document applies each by name, and a style it does not find is made new, with no design. Check a template with its copy saved as IDML (File, Save As, InDesign Markup).

| Kind | Styles |
|---|---|
| paragraph | 151 (38 base styles, 110 others, 3 for breaks) |
| character | 11 |
| table | 1 |
| cell | 2 |
| object | 6 |
| list | 8 |

## Design these first: the base styles

A paragraph style that is based on another is based on one of these 38, so what is set on one reaches every style under it. A style sits under the style it most looks like, so that a change to the design touches as few styles as it can. Set each one's type, then give a style based on one only what it has of its own. A style based on `[No Paragraph Style]` takes nothing from another style.

| Style | Based on | What it is for |
|---|---|---|
| `Text` | `[No Paragraph Style]` | `text`: An indented body paragraph. |
| `Copyright Text` | `Text` | `copyright-text`: A paragraph of the copyright page. |
| `Epigraph Text` | `Text` | `epigraph-text`: A paragraph of a chapter epigraph. |
| `Quote Text` | `Text` | `quote-text`: A paragraph of a block quotation. |
| `Box Text` | `Text` | `box-text`: A paragraph in a box. |
| `Footnote Text` | `Text` | `footnote-text`: A paragraph of footnote text. |
| `Title` | `[No Paragraph Style]` | design only: no paragraph is set in it; the styles based on it follow it |
| `Section Title` | `[No Paragraph Style]` | design only: no paragraph is set in it; the styles based on it follow it |
| `Number` | `[No Paragraph Style]` | design only: no paragraph is set in it; the styles based on it follow it |
| `TOC Level 1` | `[No Paragraph Style]` | `toc-list`: The ordered list of contents items. (level 1: no marker) |
| `Poetry Line 1` | `[No Paragraph Style]` | `poetry-line-1`: A line of verse. |
| `Poetry Line 2` | `Poetry Line 1` | `poetry-line-2`: An indented line of verse. |
| `Dialogue Speech 1` | `[No Paragraph Style]` | `dialogue-speech-1`: A speech. |
| `List 1` | `[No Paragraph Style]` | `list`: An unordered list with no marker. (level 1: marked `•`) |
| `List 2` | `List 1` | `list`: An unordered list with no marker. (level 2: marked `–`) |
| `List 3` | `List 1` | `list`: An unordered list with no marker. (level 3: marked `▪`) |
| `List Term` | `[No Paragraph Style]` | `list-definition-term`: A term in a definition list. |
| `List Definition` | `[No Paragraph Style]` | `list-definition-definition`: The definition of a term in a definition list. |
| `Table Text` | `[No Paragraph Style]` | `table-text`: A paragraph in a data cell. |
| `Table Head` | `Table Text` | `table-head`: A paragraph in a header cell. |
| `Figure Caption` | `[No Paragraph Style]` | `figure-caption`: The caption of a figure: its paragraphs, the first with the label, the number and, where one is marked, the title. |
| `Figure Alt` | `Figure Caption` | `figure-alt`: The alternative text, as typed in the manuscript; the converter moves it to the image's alt. |
| `Source` | `[No Paragraph Style]` | `source`: A source line. |
| `Bibliography Entry` | `[No Paragraph Style]` | `bibliography-entry`: One work cited. |
| `Index Entry 1` | `[No Paragraph Style]` | `index-list`: A list of index entries at one level. (level 1: no marker) |
| `Subtitle` | `[No Paragraph Style]` | `subtitle`: A section subtitle, inside the section's header. |
| `Head A` | `[No Paragraph Style]` | `head-a`: An interior head of rank A; which rank a section takes is the editor's choice, and its depth is its nesting. |
| `Head B` | `[No Paragraph Style]` | `head-b`: An interior head of rank B; which rank a section takes is the editor's choice, and its depth is its nesting. |
| `Head C` | `[No Paragraph Style]` | `head-c`: An interior head of rank C; which rank a section takes is the editor's choice, and its depth is its nesting. |
| `Head D` | `[No Paragraph Style]` | `head-d`: An interior head of rank D; which rank a section takes is the editor's choice, and its depth is its nesting. |
| `Authors` | `[No Paragraph Style]` | `authors`: One author line of a section or the title page. |
| `Title Page Edition` | `[No Paragraph Style]` | `title-page-edition`: The edition line of the title page. |
| `Title Page Publisher` | `[No Paragraph Style]` | `title-page-publisher`: The publisher line of the title page. |
| `Endorsements Text` | `[No Paragraph Style]` | `endorsement-text`: One endorsement. |
| `Dedication Text` | `[No Paragraph Style]` | `dedication-text`: A paragraph of dedication text. |
| `Signature` | `[No Paragraph Style]` | `signature`: A signature at the end of a section, lines by br. |
| `List Head` | `[No Paragraph Style]` | `list-head`: The head of a list, in a paragraph of its own directly above the list. |
| `Table of Figures` | `[No Paragraph Style]` | `loi-list`: The list's items, one to each figure: its label, its number and its caption's title, as words. An item has no marker of its own.; `lot-list`: The list's items, one to each table: its label, its number and its caption's title, as words. An item has no marker of its own.; `loa-list`: The list's items, one to each recording: its label, its number and its caption's title, as words. An item has no marker of its own.; `lov-list`: The list's items, one to each video: its label, its number and its caption's title, as words. An item has no marker of its own. (level 1: no marker) |

## The other paragraph styles

Set "Based On" as the table says and leave the rest to the style it names until the design gives a style something of its own. A list's level takes its bullet or its numbering in the style, so that no number is typed.

| Style | Based on | What it is for |
|---|---|---|
| `Endorsements Title` | `Title` | `endorsements-title`: The heading that opens endorsements. |
| `Endorsements Credits` | `Source` | `endorsement-credits`: Who gave an endorsement. |
| `Half Title` | `Title` | `half-title-title`: The heading that opens half title: the book's title, alone on its page. |
| `Series Page Title` | `Title` | `series-page-title`: The heading that opens series page. |
| `Title Page Title` | `Title` | `title-page-title`: The heading that opens title page. |
| `Copyright Title` | `Title` | `copyright-title`: The heading that opens copyright. |
| `Copyright Head` | `Copyright Text` | `copyright-head`: A run-in head on the copyright page. |
| `Copyright Break` | `Copyright Text` | `copyright-break`: A copyright paragraph after a space break, full out. |
| `Copyright Notice` | `Copyright Text` | `copyright-notice`: A paragraph of the copyright page's notice. |
| `Copyright CIP` | `Copyright Text` | `copyright-cip`: A paragraph of the copyright page's cataloguing-in-publication data. |
| `Copyright Colophon` | `Copyright Text` | `copyright-colophon`: A paragraph of the copyright page's colophon. |
| `Epigraph Page Text` | `Epigraph Text` | `epigraph-page-text`: A paragraph of the epigraph page. |
| `Epigraph Page Credits` | `Source` | `epigraph-page-credits`: The source of the epigraph page's quotation. |
| `TOC Title` | `Title` | `toc-title`: The heading that opens toc. |
| `TOC Level 2` | `TOC Level 1` | `toc-list`: The ordered list of contents items. (level 2: no marker) |
| `TOC Front` | `TOC Level 1` | `toc-front`: A front-matter item in the contents. |
| `TOC Part` | `TOC Level 1` | `toc-part`: A part in the contents. |
| `TOC Back` | `TOC Level 1` | `toc-back`: A back-matter item in the contents. |
| `LOI Title` | `Title` | `loi-title`: The heading that opens loi. |
| `LOT Title` | `Title` | `lot-title`: The heading that opens lot. |
| `LOA Title` | `Title` | `loa-title`: The heading that opens loa. |
| `LOV Title` | `Title` | `lov-title`: The heading that opens lov. |
| `Foreword Title` | `Title` | `foreword-title`: The heading that opens foreword. |
| `Preface Title` | `Title` | `preface-title`: The heading that opens preface. |
| `Acknowledgements Title` | `Title` | `acknowledgements-title`: The heading that opens acknowledgements. |
| `Introduction Title` | `Title` | `introduction-title`: The heading that opens introduction. |
| `Abbreviations Title` | `Title` | `abbreviations-title`: The heading that opens abbreviations. |
| `Chronology Title` | `Title` | `chronology-title`: The heading that opens chronology. |
| `Front Matter Title` | `Title` | `front-matter-title`: The heading that opens front matter. |
| `Prologue Title` | `Title` | `prologue-title`: The heading that opens prologue. |
| `Part Title` | `Title` | `part-title`: The heading that opens part. |
| `Part Number` | `Number` | `part-number`: The number line of a part opener. |
| `Part TOC Title` | `Section Title` | `part-toc-title`: The heading that opens part toc. |
| `Part TOC Level 1` | `TOC Level 1` | `part-toc-list`: The list of a part's contents. (level 1: no marker) |
| `Chapter Title` | `Title` | `chapter-title`: The heading that opens chapter. |
| `Chapter Number` | `Number` | `chapter-number`: The number line of a chapter opener. |
| `Epigraph Credits` | `Source` | `epigraph-credits`: The source of a chapter epigraph. |
| `Chapter Endnotes Title` | `Section Title` | `chapter-endnotes-title`: The heading that opens chapter endnotes. |
| `Chapter Endnotes Note 1` | `Footnote Text` | `chapter-endnotes-list`: The ordered list of a chapter's notes; each item is an endnote. (level 1: numbered `decimal`, as `%1.`, in the list `Chapter Endnotes List`) |
| `Chapter References Title` | `Section Title` | `chapter-references-title`: The heading that opens chapter references. |
| `Chapter References Entry` | `Bibliography Entry` | `chapter-references-entry`: One work in a chapter's references. |
| `Conclusion Title` | `Title` | `conclusion-title`: The heading that opens conclusion. |
| `Epilogue Title` | `Title` | `epilogue-title`: The heading that opens epilogue. |
| `Afterword Title` | `Title` | `afterword-title`: The heading that opens afterword. |
| `Appendix Title` | `Title` | `appendix-title`: The heading that opens appendix. |
| `Appendix Number` | `Number` | `appendix-number`: The number line of an appendix. |
| `Endnotes Title` | `Title` | `endnotes-title`: The heading that opens endnotes. |
| `Endnotes Note 1` | `Footnote Text` | `endnote-list`: The ordered list of endnotes. (level 1: numbered `decimal`, as `%1.`, in the list `Endnotes List`) |
| `Endnote Text` | `Footnote Text` | `endnote-text`: The text of an endnote. |
| `Glossary Title` | `Title` | `glossary-title`: The heading that opens glossary. |
| `Glossary Term` | `List Term` | `glossary-term`: A glossary term. |
| `Glossary Definition` | `List Definition` | `glossary-definition`: A glossary term's definition. |
| `Bibliography Title` | `Title` | `bibliography-title`: The heading that opens bibliography. |
| `Contributors Title` | `Title` | `contributors-title`: The heading that opens contributors. |
| `Index Title` | `Title` | `index-title`: The heading that opens index. |
| `Index Letter` | `Index Entry 1` | `index-letter`: The heading that opens index group. |
| `Index Entry 2` | `Index Entry 1` | `index-list`: A list of index entries at one level. (level 2: no marker) |
| `Index Entry 3` | `Index Entry 1` | `index-list`: A list of index entries at one level. (level 3: no marker) |
| `Index Entry 4` | `Index Entry 1` | `index-list`: A list of index entries at one level. (level 4: no marker) |
| `About the Author Title` | `Title` | `about-the-author-title`: The heading that opens about the author. |
| `Back Matter Title` | `Title` | `back-matter-title`: The heading that opens back matter. |
| `Box Title` | `Section Title` | `box-title`: The heading that opens box. |
| `Box Text First` | `Box Text` | `box-text-first`: The first paragraph in a box, or after a heading in one. |
| `Box List 1` | `List 1` | `box-list`: A bulleted list in a box. (level 1: marked `•`) |
| `Pull Quote Text` | `Quote Text` | `pullquote-text`: A paragraph of pullquote text. |
| `Text First` | `Text` | `text-first`: The first paragraph after a heading or a block, set full out. |
| `Text Break` | `Text` | `text-break`: A full-out paragraph after a space break. |
| `Block` | `Quote Text` | `block`: An indented block. |
| `Poetry Title` | `Section Title` | `poetry-title`: The title of a poem. |
| `Poetry Line 1 Break` | `Poetry Line 1` | `poetry-line-1-break`: The first line of a stanza. |
| `Poetry Line 2 Break` | `Poetry Line 2` | `poetry-line-2-break`: The first indented line of a stanza. |
| `Poetry Credits` | `Source` | `poetry-credits`: The source of a poem. |
| `Dialogue Title` | `Section Title` | `dialogue-title`: The title of a dialogue. |
| `Dialogue Speech 2` | `Dialogue Speech 1` | `dialogue-speech-2`: An indented speech. |
| `Dialogue Speech Break` | `Dialogue Speech 1` | `dialogue-speech-break`: A speech after a break. |
| `List Number 1` | `List 1` | `list-number`: A numbered list. (level 1: numbered `decimal`, as `%1.`, in the list `List Number`) |
| `List Number 2` | `List 2` | `list-number`: A numbered list. (level 2: numbered `lower-alpha`, as `%2.`, in the list `List Number`) |
| `List Number 3` | `List 3` | `list-number`: A numbered list. (level 3: numbered `lower-roman`, as `%3.`, in the list `List Number`) |
| `List Alpha Upper 1` | `List 1` | `list-alpha-upper`: A list lettered A, B, C. (level 1: numbered `upper-alpha`, as `%1.`, in the list `List Alpha Upper`) |
| `List Alpha Upper 2` | `List 2` | `list-alpha-upper`: A list lettered A, B, C. (level 2: numbered `decimal`, as `%2.`, in the list `List Alpha Upper`) |
| `List Alpha Upper 3` | `List 3` | `list-alpha-upper`: A list lettered A, B, C. (level 3: numbered `lower-roman`, as `%3.`, in the list `List Alpha Upper`) |
| `List Alpha Lower 1` | `List 1` | `list-alpha-lower`: A list lettered a, b, c. (level 1: numbered `lower-alpha`, as `%1.`, in the list `List Alpha Lower`) |
| `List Alpha Lower 2` | `List 2` | `list-alpha-lower`: A list lettered a, b, c. (level 2: numbered `lower-roman`, as `%2.`, in the list `List Alpha Lower`) |
| `List Alpha Lower 3` | `List 3` | `list-alpha-lower`: A list lettered a, b, c. (level 3: numbered `decimal`, as `%3.`, in the list `List Alpha Lower`) |
| `List Roman Upper 1` | `List 1` | `list-roman-upper`: A list numbered I, II, III. (level 1: numbered `upper-roman`, as `%1.`, in the list `List Roman Upper`) |
| `List Roman Upper 2` | `List 2` | `list-roman-upper`: A list numbered I, II, III. (level 2: numbered `upper-alpha`, as `%2.`, in the list `List Roman Upper`) |
| `List Roman Upper 3` | `List 3` | `list-roman-upper`: A list numbered I, II, III. (level 3: numbered `decimal`, as `%3.`, in the list `List Roman Upper`) |
| `List Roman Lower 1` | `List 1` | `list-roman-lower`: A list numbered i, ii, iii. (level 1: numbered `lower-roman`, as `%1.`, in the list `List Roman Lower`) |
| `List Roman Lower 2` | `List 2` | `list-roman-lower`: A list numbered i, ii, iii. (level 2: numbered `lower-alpha`, as `%2.`, in the list `List Roman Lower`) |
| `List Roman Lower 3` | `List 3` | `list-roman-lower`: A list numbered i, ii, iii. (level 3: numbered `decimal`, as `%3.`, in the list `List Roman Lower`) |
| `List Legal 1` | `List 1` | `list-legal`: A list numbered 1, 1.1, 1.1.1. (level 1: numbered `decimal`, as `%1.`, in the list `List Legal`) |
| `List Legal 2` | `List 2` | `list-legal`: A list numbered 1, 1.1, 1.1.1. (level 2: numbered `decimal`, as `%1.%2.`, in the list `List Legal`) |
| `List Legal 3` | `List 3` | `list-legal`: A list numbered 1, 1.1, 1.1.1. (level 3: numbered `decimal`, as `%1.%2.%3.`, in the list `List Legal`) |
| `List Unnumbered 1` | `List 1` | `list-unnumbered`: An ordered list whose numbers are not shown. (level 1: no marker) |
| `List Unnumbered 2` | `List 2` | `list-unnumbered`: An ordered list whose numbers are not shown. (level 2: no marker) |
| `List Unnumbered 3` | `List 3` | `list-unnumbered`: An ordered list whose numbers are not shown. (level 3: no marker) |
| `List Bullet 1` | `List 1` | `list-bullet`: A bulleted list. (level 1: marked `•`) |
| `List Bullet 2` | `List 2` | `list-bullet`: A bulleted list. (level 2: marked `•`) |
| `List Bullet 3` | `List 3` | `list-bullet`: A bulleted list. (level 3: marked `•`) |
| `Figure Media` | `Figure Caption` | `figure-media`: The paragraph that holds the figure's image. |
| `Figure Credits` | `Source` | `figure-credits`: The credit line of a figure. |
| `Figure Note` | `Figure Caption` | `figure-note`: A footnote of the figure's own, on something in the figure, set under it. It is no part of the caption and is not in the list of illustrations. |
| `Long Description Text` | `Figure Alt` | `long-description-text`: A paragraph of a long description. |
| `Table Caption` | `Figure Caption` | `table-caption`: The caption of a table: its paragraphs, the first with the label, the number and, where one is marked, the title. |
| `Table Subhead` | `Table Head` | `table-subhead`: A subheading paragraph in a cell. |
| `Table Credits` | `Source` | `table-credits`: The credit line of a table. |
| `Table Note` | `Figure Caption` | `table-note`: A footnote of the table's own, on something in the table, set under it. It is no part of the caption and is not in the list of tables. |
| `Audio Caption` | `Figure Caption` | `audio-caption`: The caption of a recording: its paragraphs, the first with the label, the number and, where one is marked, the title. |
| `Video Caption` | `Figure Caption` | `video-caption`: The caption of a video: its paragraphs, the first with the label, the number and, where one is marked, the title. |
| `Block Equation` | `Quote Text` | `block-equation`: A display equation: a MathML math element, display block. |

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
| `TOC Authors` | `[None]` | `toc-authors`: A chapter's authors, inside a contents item. |
| `Caption Title` | `[None]` | `title-proper`: A caption's title, marked in the caption after its label and its number, which are generated; a caption need have none. The same element is the title proper beside a numbered title's number, where it is generated and never typed. |
| `Equation Inline` | `[None]` | `equation-inline`: An inline equation: a MathML math element, display inline. |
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
| `Image Left` | `[None]` | `image-left`: An image floated left. |
| `Image Right` | `[None]` | `image-right`: An image floated right. |
| `Equation` | `[None]` | `equation`: An equation in MathML, display block or inline, with alttext; the source of every rendering. |

## Lists

A named list (Type, Bulleted and Numbered Lists, Define Lists), which the numbered paragraph styles above refer to by level.

| Style | Based on | What it is for |
|---|---|---|
| `Chapter Endnotes List` |  | `chapter-endnotes-list`: The ordered list of a chapter's notes; each item is an endnote. |
| `Endnotes List` |  | `endnote-list`: The ordered list of endnotes. |
| `List Number` |  | `list-number`: A numbered list. |
| `List Alpha Upper` |  | `list-alpha-upper`: A list lettered A, B, C. |
| `List Alpha Lower` |  | `list-alpha-lower`: A list lettered a, b, c. |
| `List Roman Upper` |  | `list-roman-upper`: A list numbered I, II, III. |
| `List Roman Lower` |  | `list-roman-lower`: A list numbered i, ii, iii. |
| `List Legal` |  | `list-legal`: A list numbered 1, 1.1, 1.1.1. |
