# The Word style hierarchy of the base

*The design of which paragraph style of `bps-base` is based on which, agreed on 2 December 2026, with what was decided for the standard along the way. The base profile carries the hierarchy since that day (`docs/profile-format.md` §5.1 says how a profile states it), and `templates/word/styles.md`, generated from the profile, is the record of it as the templates have it; a check holds the tree below and the generated manifest to each other. This file stays as the account of why. What was decided below is in the profile too: `Half Title` is the half-title page's heading, and a caption's title is marked by the character style `Caption Title`. A list of a generated manuscript is the template's own list begun again, so it has the indents that list is designed with in Word (`templates/word/README.md`, "Lists").*

## What the hierarchy is for

A style takes everything from the style it is based on and adds only what is set on it. The hierarchy is about appearance: it is arranged so that a change to the design of the template touches as few styles as it can. A style sits under the style it most looks like, which is often not the style it is most like in meaning.

## The rules

1. **`Normal` is the base of most styles.** `Text` is the base only of the body paragraph's variants and of the styles named for a kind of text.
2. **A style named for a kind of text stays under `Text`:** `Copyright Text`, `Epigraph Text`, `Quote Text`, `Box Text`, `Footnote Text`. Three are settled exceptions, on `Normal`: `Endorsements Text`, `Dedication Text` and `Table Text`.
3. **Each group of styles follows one base style of its own**, which is one of the group's own styles and not a hidden one: the copyright page on `Copyright Text`, figures, tables, audio and video on `Figure Caption`, credit lines on `Source`, notes on `Footnote Text`, and so on.
4. **Titles divide in two.** `Title` is the hidden base of the title of a section of the book, where a page break before belongs. `Section Title` is the hidden base of a title inside a section, where it does not.
5. **The list levels follow `List 1`.** `List 2` and `List 3` are each based on `List 1`, and every kind of list at a level is based on that level.
6. **A level of a list with no marker names no list, and no style of the base has its numbering cut** (`profile-format.md` §5.1). A contents line, an index entry, an entry of a list of illustrations or of tables, and an item of the plain list or of the unnumbered list have no marker, so in Word they are plain paragraphs: `TOC 1` and `TOC 2`, `Part TOC Level 1`, `Table of Figures`, `Index 1` to `Index 4`, `List 1` to `List 3` and `List Unnumbered 1` to `List Unnumbered 3` name no list, the templates hold no list definition for them, and each stands where its own style puts it. So `TOC Front`, `TOC Part` and `TOC Back` under `TOC 1`, and `Index Heading` under `Index 1`, are plain styles on plain bases, and nothing has to be taken off them. As first built, on 2 December 2026, those levels were Word lists with an empty marker, and the four styles under them had their numbering cut; Word showed an empty number and the list's indent before each entry, and the cut was a style that removes something from its base, which is a mistake in a base. The cut remains the rule for a style that is no level and is based on a level that does have a marker, which a house may write: left alone it would take the level's place in the list, and so its marker and the list's indent; with the numbering cut it takes the level's look and nothing of the list. Generation writes the cut, and refuses nothing for it. The plain list has no marker at any level, as its description says and as the stylesheet draws it (3 December 2026: its three levels stated bullets until then, and Word showed them). So `List 1`, `List 2` and `List 3` name no list, and the unnumbered list, whose levels are under them (rule 5), has no marker under it to hold off and names none either; until then it kept a list of its own in Word, with no marker and nothing after it, which was what kept the bullet off. A level of the unnumbered list stands where the level of the plain list under it does: it has that level's indent with the rest of its paragraph format, and none of its own. The lists under `List 1` to `List 3` that have a marker (the numbered, lettered, roman, legal and bulleted lists, and the list in a box) each name a list of their own, and each of their levels states its own level of it and takes its marker and its indent from it. A list with no marker keeps a list of its own in Word only where a house bases a level of it on a level that has a marker. `List Head`, `List Term` and `List Definition` look like no level, and are on `Normal`.
7. **A hidden base style with nothing under it is dropped.** `Entry`, `Term`, `Definition`, `Caption`, `Credits` and `Note` go; `Title`, `Section Title` and `Number` remain.
8. **No chain runs deeper than three steps below `Normal`.**
9. **Where Word has a style of its own for what a style is, the style is Word's.** The index wears Word's index styles, `Index 1` to `Index 4` for an entry at each level and `Index Heading` for a letter, and the two levels of the contents are Word's `TOC 1` and `TOC 2`. They are the styles an index or a contents that Word generates wears, so the one a manuscript shows and the one Word makes for a draft are designed once. Each is Word's own style, by Word's name and Word's id, and no custom style beside it. The names are Word's alone: the profile composes `Index Entry 1` to `4`, `Index Letter`, `TOC Level 1` and `TOC Level 2` as before, which are the styles' names in InDesign and the names its base styles go by (`profile-format.md` §5.1). `TOC Front`, `TOC Part` and `TOC Back` keep their names in both, since a contents Word generates cannot tell the front matter and the back matter from the body, and neither can it tell a part; `Part TOC Level 1` is as it was. An entry of a list of illustrations, of tables, of audio or of video is in Word's `Table of Figures`, the style a list of figures or of tables that Word generates wears, whichever of the four lists it is in; it has that name in InDesign too, stands alone on `Normal`, and has no marker and names no list (rule 6). The four lists' entries are alike, each its object's label, its number and its caption's title as words, so one style serves the four; which list a paragraph in it is an entry of is said by the list it stands in. Decided on 2 December 2026.

## The tree

Every paragraph style, under the style it is based on: 149 styles under `Normal`, 29 of them directly on it. A style in bold has styles under it. *Hidden* styles are for design only and are not in a writer's list of styles. *New* marks a style the base does not have yet.

- **Normal** (149 under it)
  - **Text** (20 under it)
    - Text First
    - Text Break
    - **Copyright Text** (5 under it)
      - Copyright Head
      - Copyright Break
      - Copyright Notice
      - Copyright CIP
      - Copyright Colophon
    - **Epigraph Text** (1 under it)
      - Epigraph Page Text
    - **Quote Text** (3 under it)
      - Block
      - Block Equation
      - Pull Quote Text
    - **Box Text** (1 under it)
      - Box Text First
    - **Footnote Text** (3 under it)
      - Endnote Text
      - Chapter Endnotes Note 1
      - Endnotes Note 1
  - **Title** (31 under it, hidden)
    - Half Title (renamed from Half Title Text)
    - Endorsements Title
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
  - **Section Title** (6 under it, hidden, new)
    - Part TOC Title
    - Chapter Endnotes Title
    - Chapter References Title
    - Box Title
    - Poetry Title
    - Dialogue Title
  - Subtitle
  - **Number** (3 under it, hidden)
    - Part Number
    - Chapter Number
    - Appendix Number
  - Head A
  - Head B
  - Head C
  - Head D
  - Section
  - Authors
  - Title Page Edition
  - Title Page Publisher
  - Endorsements Text
  - Dedication Text
  - **TOC 1** (5 under it; `TOC Level 1` in InDesign)
    - TOC 2 (`TOC Level 2` in InDesign)
    - TOC Front
    - TOC Part
    - TOC Back
    - Part TOC Level 1
  - Table of Figures (new)
  - Signature
  - **Poetry Line 1** (3 under it)
    - Poetry Line 1 Break
    - **Poetry Line 2** (1 under it)
      - Poetry Line 2 Break
  - **Dialogue Speech 1** (2 under it)
    - Dialogue Speech 2
    - Dialogue Speech Break
  - **List 1** (27 under it)
    - List Number 1
    - List Alpha Upper 1
    - List Alpha Lower 1
    - List Roman Upper 1
    - List Roman Lower 1
    - List Legal 1
    - List Unnumbered 1
    - List Bullet 1
    - Box List 1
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
  - List Head
  - **List Term** (1 under it)
    - Glossary Term
  - **List Definition** (1 under it)
    - Glossary Definition
  - **Table Text** (2 under it)
    - **Table Head** (1 under it)
      - Table Subhead
  - **Figure Caption** (8 under it)
    - Audio Caption
    - Figure Media
    - **Figure Alt** (1 under it)
      - Long Description Text
    - Table Caption
    - Figure Note
    - Table Note
    - Video Caption
  - **Source** (6 under it)
    - Endorsements Credits
    - Poetry Credits
    - Figure Credits
    - Table Credits
    - Epigraph Credits
    - Epigraph Page Credits
  - **Bibliography Entry** (1 under it)
    - Chapter References Entry
  - **Index 1** (4 under it; `Index Entry 1` in InDesign)
    - Index 2 (`Index Entry 2` in InDesign)
    - Index 3 (`Index Entry 3` in InDesign)
    - Index 4 (`Index Entry 4` in InDesign)
    - Index Heading (`Index Letter` in InDesign)

## What changes from 0.4.0 as it is generated

A style not named here stays on the style it is based on now.

| Styles | Based on now | To be based on |
|---|---|---|
| Copyright Head, Copyright Break, Copyright Notice, Copyright CIP, Copyright Colophon | Text | Copyright Text |
| Epigraph Page Text | Text | Epigraph Text |
| Block, Block Equation, Pull Quote Text | Text | Quote Text |
| Box Text First | Text First | Box Text |
| Endnote Text | Text | Footnote Text |
| Chapter Endnotes Note 1, Endnotes Note 1 | Note | Footnote Text |
| Half Title, renamed from Half Title Text | Text | Title |
| Part TOC Title, Chapter Endnotes Title, Chapter References Title, Box Title, Poetry Title, Dialogue Title | Title | Section Title, which is new, hidden and on Normal |
| Authors, Title Page Edition, Title Page Publisher, Endorsements Text, Dedication Text, TOC 1 (in Word; it was TOC Level 1), Signature, Poetry Line 1, Dialogue Speech 1, List Head, Source | Text | Normal |
| TOC 2 (in Word; it was TOC Level 2), TOC Front, TOC Part, TOC Back, Part TOC Level 1 | Text | TOC 1 |
| Poetry Line 1 Break, Poetry Line 2 | Text | Poetry Line 1 |
| Poetry Line 2 Break | Text | Poetry Line 2 |
| Dialogue Speech 2, Dialogue Speech Break | Text | Dialogue Speech 1 |
| List 2, List 3 | Normal | List 1 |
| List Term, List Definition | Term, Definition | Normal |
| Glossary Term, Glossary Definition | Term, Definition | List Term, List Definition |
| Figure Caption | Caption | Normal |
| Table Caption, Audio Caption, Video Caption | Caption | Figure Caption |
| Figure Media, Figure Alt | Text | Figure Caption |
| Figure Note, Table Note | Note | Figure Caption |
| Long Description Text | Text | Figure Alt |
| Endorsements Credits, Poetry Credits, Figure Credits, Table Credits, Epigraph Credits, Epigraph Page Credits | Credits | Source |
| Bibliography Entry | Entry | Normal |
| Chapter References Entry | Entry | Bibliography Entry |
| Index 1 (in Word; it was Index Entry 1) | Entry | Normal |
| Index 2, Index 3, Index 4 (in Word; they were Index Entry 2, 3 and 4) | Entry | Index 1 |
| Index Heading (in Word; it was Index Letter) | Text | Index 1 |
| Table of Figures, which is new: an entry of a list of illustrations, tables, audio or video was an item of the unnumbered list | List Unnumbered 1 | Normal |

## Decided for the standard

These came out of the work on the tree and reach beyond Word.

- **Half Title.** `Half Title Text` is renamed `Half Title` and becomes the half-title page's heading, where it was a plain paragraph. The page's one line is the book's title, and is designed with the titles.
- **Section Title.** A new hidden base style for a title inside a section, beside `Title` for a section of the book.
- **Captions.** The four Caption styles keep their names, and each is the caption's paragraph: the text under a figure. A caption's title is marked inside it by a new character style, `Caption Title`, shared by figures, tables, audio and video; it stands at the head of the caption's first paragraph, after the label and the number, and a caption need have none. The lists of illustrations, tables, audio and video take the label, the number and the marked title; a caption with no title marked is listed whole. A house that sets the title on a line of its own does so in its stylesheet or at typesetting, from the same manuscript and the same markup.
- **The caption in the EPUB.** The `figcaption` holds the caption as paragraphs, so a caption may run to more than one. The title is a span inside the first.
- **Figure Note and Table Note** are the figure's or table's own footnotes, not the body of its caption. They are no part of the caption and are not in the lists.
- **Credits.** `Source` is the base credit paragraph and every credit line follows it.
- **Notes.** `Footnote Text` is the base of the note styles: `Endnote Text` and the two endnote list levels follow it.
- **Glossary.** `Glossary Term` follows `List Term` and `Glossary Definition` follows `List Definition`, a glossary being a definition list in a section of its own.
- **Lists at the left margin.** A list's marker stands at the margin. The lists in a generated manuscript take their indent from the list as it is designed in Word, where the generator wrote a fixed half inch a level whatever the design. Where the design says nothing, a level's marker is at the indent of the text of the level above, and the first level's at the margin.
- **Box styles carry no border.** Word joins the borders of consecutive paragraphs only while their edges agree, which a list inside the box breaks. The box is drawn in the typeset pages and the EPUB; in a manuscript the box styles and the box's codes mark it.

## Lists and their level styles

A list level depends on its parent in the tree and also on its list. Where the list has a marker, the list sets the marker and the indent of each level, and the level's paragraph style sets everything else: a marker or an indent is changed on the list, not on the paragraph. Where the list has no marker (rule 6), the level names no list in Word and its indent is its style's own, set on the style like anything else of it; the table below still gives those lists, since each is a list in the book. The plain list and the unnumbered list are two of them: an item of either is a plain paragraph in its level's style, and its style alone says which of the two it is an item of. A style under a level that is no level itself is in no list: it has what the level's paragraph style sets, and its own indent is set on the style.

| List | Level 1 | Level 2 | Level 3 | Level 4 |
|---|---|---|---|---|
| TOC List | TOC 1 (no marker, no list in Word) | TOC 2 (no marker, no list in Word) | | |
| Part TOC List | Part TOC Level 1 (no marker, no list in Word) | | | |
| LOI List, LOT List, LOA List, LOV List | Table of Figures (no marker, no list in Word; the one style of the four lists) | | | |
| Chapter Endnotes List | Chapter Endnotes Note 1 (1, 2, 3) | | | |
| Endnotes List | Endnotes Note 1 (1, 2, 3) | | | |
| Index List | Index 1 (no marker, no list in Word) | Index 2 (no marker, no list in Word) | Index 3 (no marker, no list in Word) | Index 4 (no marker, no list in Word) |
| Box List | Box List 1 (•) | | | |
| List Number | List Number 1 (1, 2, 3) | List Number 2 (a, b, c) | List Number 3 (i, ii, iii) | |
| List Alpha Upper | List Alpha Upper 1 (A, B, C) | List Alpha Upper 2 (1, 2, 3) | List Alpha Upper 3 (i, ii, iii) | |
| List Alpha Lower | List Alpha Lower 1 (a, b, c) | List Alpha Lower 2 (i, ii, iii) | List Alpha Lower 3 (1, 2, 3) | |
| List Roman Upper | List Roman Upper 1 (I, II, III) | List Roman Upper 2 (A, B, C) | List Roman Upper 3 (1, 2, 3) | |
| List Roman Lower | List Roman Lower 1 (i, ii, iii) | List Roman Lower 2 (a, b, c) | List Roman Lower 3 (1, 2, 3) | |
| List Legal | List Legal 1 (1.) | List Legal 2 (1.1.) | List Legal 3 (1.1.1.) | |
| List Unnumbered | List Unnumbered 1 (no marker, no list in Word) | List Unnumbered 2 (no marker, no list in Word) | List Unnumbered 3 (no marker, no list in Word) | |
| List | List 1 (no marker, no list in Word) | List 2 (no marker, no list in Word) | List 3 (no marker, no list in Word) | |
| List Bullet | List Bullet 1 (•) | List Bullet 2 (•) | List Bullet 3 (•) | |

## Styles outside the chain

| Kind | Styles | Based on |
|---|---|---|
| Paragraph, for section codes | Section | Normal. It is no base style and nothing follows it |
| Character (11) | Emphasis, Strong, Small Caps, Superscript, Subscript, Citation, URL, Note Reference, TOC Authors, Equation Inline, Caption Title | Default Paragraph Font. Each stands alone |
| Table (1) | Table | Normal Table |

## The order to design in

Work from the parent down, and give a child only what it has of its own.

1. **Normal.** The typeface, size and line spacing of everything. It is the direct parent of 29 styles.
2. **Text, then the styles under it.** Text First and Text Break, then the five styles named for a kind of text, 20 styles in all. Indent, alignment and spacing set on Text reach every one of them.
3. **Title, Section Title, Subtitle and Number.**
4. **Head A to Head D.** Each stands alone on Normal.
5. **The base style of each group.** Figure Caption (8 follow it), Source (6), Copyright Text (5), TOC 1 (5), Index 1 (4), Footnote Text (3), Quote Text (3), Poetry Line 1 (3), Dialogue Speech 1 (2), Table Text (2), Bibliography Entry (1), Box Text (1), Epigraph Text (1), List Term (1), List Definition (1), Figure Alt (1).
6. **List 1, then List 2 and List 3.**
7. **The 14 styles that stand alone on Normal.**
