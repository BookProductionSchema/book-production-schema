<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# Editorial guide

*The guide of `book-production-press 0.2.0`. The house's own text is written by hand in `editorial-guide/` beside its profile; everything else follows from the profile and regenerates with it.*

## 1. How a manuscript is styled

Every paragraph has a style from the template, and every run of text that is not plain has a character style. Nothing is formatted by hand: no bold or italic that is not a style, no spaces or tabs for indents, no typed numbers for lists or headings.

A section (a chapter, a box) opens with the style of its heading, `Chapter Title` or `Box Title`, or with its code in a paragraph of the `Section` style, `<chapter 1>` to `</chapter>`; the heads inside it, `Head A` to `Head D`, open its subsections, and nest by their outline levels: a head of a lower rank opens a subsection, and a head of a higher rank closes the subsections back to its own. A feature with no heading, a figure or a block of a copyright page, opens with its first paragraph in the styles spelled under its name and closes at the first paragraph not in them, or is marked with its code. A list is its level styles, one per depth, `List Number 1` inside `List Number 2`.

### How this house marks sections

A section opens with its title in the section's title style: `Chapter Title`, `Head A`, `Box Title`, `Conformance Title`. The title style is the mark, so a chapter needs nothing else, and a box whose every paragraph is in the box's own styles (`Box Text`, `Box List`) ends at the first paragraph that is not.

Where that is not enough, a code says where the section starts and ends. A code is typed in a paragraph of its own, styled `Section`: the section's name in angle brackets opens it, and the same name after a slash closes it.

- `<conformance Conformance 2.1>` … `</conformance>`: a section with no title, its label after the name.
- `<box>`, then the box's title in `Box Title`, then a figure or a code listing, then `</box>`: a box that holds something in another feature's styles. The title after the code is the box's title, not a second box.
- A closing code has nothing after the name: `</box>`, never `</box Box 1>`.

Codes nest, and each closes in the order it opened.

### How this house marks conditional content

Some text belongs in one edition or one medium only: a page reference only in print, a link only in the digital edition, the first edition's statement only in the first edition. Word has no feature that marks text for any condition you name, so the house marks it with a condition code, in the same form as a section code.

- `<cond print>` opens and `</cond>` closes. The name is one or more of the house's conditions: the media `print` and `digital`, the edition `edition-1`, and the targets `kindle`, `adobe`, `nook`, `kobo` and `app`. `<cond digital kindle>` is digital and only for Kindle.
- **Around paragraphs**, each code goes in a paragraph of its own, styled `Section`:

  `<cond print>`
  This printed edition is the source of the page numbers in the digital edition's page list.
  `</cond>`

  A condition may hold a whole section, and a section may hold a condition; close the inner one first.
- **Within a paragraph**, type the codes around the words they condition, in the paragraph's own style: `as shown <cond print>on page 12</cond><cond digital>in the figure</cond>`.
- Do not hide conditional text with Word's hidden-text formatting, and do not use `IF` fields or content controls for it: each is lost or misread when the manuscript is converted.


## 2. Which style for what

### Cover

| Use | For |
|---|---|
| the code `<cover>`, or a break | The cover document, first in the spine and not linear; one image. |

### Endorsements page

| Use | For |
|---|---|
| `Endorsements Title`, or the code `<endorsements>` | The praise page. |
| `Endorsements Text` | One endorsement. |
| `Endorsements Credits` | Who gave an endorsement. |

### Half-title page

| Use | For |
|---|---|
| the code `<half-title>`, or a break | The half-title page. |
| `Half Title Text` | A paragraph of half title text. |

### Series page

| Use | For |
|---|---|
| `Series Page Title`, or the code `<series-page>` | The list of the series the book belongs to; precedes the title page. |

### Title page

| Use | For |
|---|---|
| `Title Page Title`, or the code `<title-page>` | The title page: title, subtitle, edition, authors, publisher. |
| `Title Page Edition` | The edition line of the title page. |
| `Title Page Publisher` | The publisher line of the title page. |

### Copyright page

| Use | For |
|---|---|
| `Copyright Title`, or the code `<copyright>` | The copyright page; front or back by the house's choice. |
| `Copyright Text` | A paragraph of the copyright page. |
| `Copyright Head` | A run-in head on the copyright page. |
| `Copyright Break` | A copyright paragraph after a space break, full out. |
| the code `<notice>`, or a break | The publisher's notice, within the copyright page. |
| `Copyright Notice` | A paragraph of the copyright page's notice. |
| the code `<cip>`, or a break | The cataloguing-in-publication data, within the copyright page. |
| `Copyright CIP` | A paragraph of the copyright page's cataloguing-in-publication data. |
| the code `<colophon>`, or a break | The colophon, within the copyright page. |
| `Copyright Colophon` | A paragraph of the copyright page's colophon. |

### Dedication page

| Use | For |
|---|---|
| the code `<dedication>`, or a break | The dedication; follows the title page. |
| `Dedication Text` | A paragraph of dedication text. |

### Epigraph page

| Use | For |
|---|---|
| the code `<epigraph-page>`, or a break | The book's epigraph, on a page of its own in the front matter. |
| `Epigraph Page Text` | A paragraph of the epigraph page. |
| `Epigraph Page Credits` | The source of the epigraph page's quotation. |

### Contents page

| Use | For |
|---|---|
| `TOC Title`, or the code `<toc>` | The contents. |
| `TOC Level 1`, `TOC Level 2` (the list style `TOC List`) | The ordered list of contents items. |
| `TOC Front` | A front-matter item in the contents. |
| `TOC Part` | A part in the contents. |
| `TOC Authors` | A chapter's authors, inside a contents item. |
| `TOC Back` | A back-matter item in the contents. |

### Lists of illustrations, tables, audio, video

| Use | For |
|---|---|
| `LOI Title`, or the code `<loi>` | The list of illustrations, required when numbered figures exist. |
| `LOT Title`, or the code `<lot>` | The list of tables, required when numbered tables exist. |
| `LOA Title`, or the code `<loa>` | The list of audio. |
| `LOV Title`, or the code `<lov>` | The list of video. |

### Foreword

| Use | For |
|---|---|
| `Foreword Title`, or the code `<foreword>` | A foreword. |

### Preface

| Use | For |
|---|---|
| `Preface Title`, or the code `<preface>` | A preface. |

### Acknowledgements

| Use | For |
|---|---|
| `Acknowledgements Title`, or the code `<acknowledgements>` | The acknowledgements. |

### Introduction

| Use | For |
|---|---|
| `Introduction Title`, or the code `<introduction>` | An introduction. |

### Abbreviations

| Use | For |
|---|---|
| `Abbreviations Title`, or the code `<abbreviations>` | A list of abbreviations as a term list. |

### Chronology

| Use | For |
|---|---|
| `Chronology Title`, or the code `<chronology>` | A chronology. |

### Other Front Matter

| Use | For |
|---|---|
| `Front Matter Title`, or the code `<front-matter>` | Any other front matter. |

### Prologue

| Use | For |
|---|---|
| `Prologue Title`, or the code `<prologue>` | A prologue. |

### Part

| Use | For |
|---|---|
| `Part Title`, or the code `<part>` | A part. In the base, parts and chapters stand side by side at the top level and the nav nests chapters under parts (flat hierarchy). |
| `Part Number` | The number line of a part opener. |
| `Part TOC Title`, or the code `<part-toc>` | A part's own contents list, inside its header. |
| `Part TOC Level 1` (the list style `Part TOC List`) | The list of a part's contents. |

### Chapter

| Use | For |
|---|---|
| `Chapter Title`, or the code `<chapter>` | A chapter; a numbered chapter's title carries the number group. |
| `Chapter Number` | The number line of a chapter opener. |

### Chapter Epigraph

| Use | For |
|---|---|
| the code `<epigraph>`, or the styles spelled `Epigraph …` | A chapter epigraph, under the chapter title; a quotation of one or more paragraphs and its source. |
| `Epigraph Text` | A paragraph of a chapter epigraph. |
| `Epigraph Credits` | The source of a chapter epigraph. |

### Chapter Endnotes

| Use | For |
|---|---|
| `Chapter Endnotes Title`, or the code `<chapter-endnotes>` | A chapter's own notes, at its end. |
| `Chapter Endnotes Note 1` (the list style `Chapter Endnotes List`) | The ordered list of a chapter's notes; each item is an endnote. |

### Chapter References

| Use | For |
|---|---|
| `Chapter References Title`, or the code `<chapter-references>` | A chapter's references. |
| `Chapter References Entry` | One work in a chapter's references. |

### Conclusion

| Use | For |
|---|---|
| `Conclusion Title`, or the code `<conclusion>` | A conclusion. |

### Epilogue

| Use | For |
|---|---|
| `Epilogue Title`, or the code `<epilogue>` | An epilogue. |

### Afterword

| Use | For |
|---|---|
| `Afterword Title`, or the code `<afterword>` | An afterword. |

### Appendix

| Use | For |
|---|---|
| `Appendix Title`, or the code `<appendix>` | An appendix. |
| `Appendix Number` | The number line of an appendix. |

### Endnotes

| Use | For |
|---|---|
| `Endnotes Title`, or the code `<endnotes>` | The collected notes. |
| `Endnotes Note 1` (the list style `Endnotes List`) | The ordered list of endnotes. |
| the code `<endnote>`, or the styles spelled `Endnote …` | One endnote, generated from a Word endnote, in the collected notes or a chapter's own; its first link is a backlink. No role: DPUB-ARIA 1.1 deprecates doc-endnote, and the list's section carries doc-endnotes. |
| `Endnote Text` | The text of an endnote. |

### Glossary

| Use | For |
|---|---|
| `Glossary Title`, or the code `<glossary>` | The glossary. |
| `Glossary Term` | A glossary term. |
| `Glossary Definition` | A glossary term's definition. |

### Bibliography

| Use | For |
|---|---|
| `Bibliography Title`, or the code `<bibliography>` | Works cited. |
| `Bibliography Entry` | One work cited. |

### Contributors

| Use | For |
|---|---|
| `Contributors Title`, or the code `<contributors>` | Notes on the contributors. |

### Index

| Use | For |
|---|---|
| `Index Title`, or the code `<index>` | The index. |
| `Index Letter`, or the code `<index-group>` | One letter of the index, labelled. |
| `Index Entry 1`, `Index Entry 2`, `Index Entry 3`, `Index Entry 4` (the list style `Index List`) | A list of index entries at one level. |

### About the Author

| Use | For |
|---|---|
| `About the Author Title`, or the code `<about-the-author>` | About the author. |

### Other Back Matter

| Use | For |
|---|---|
| `Back Matter Title`, or the code `<back-matter>` | Any other back matter. |

### Sections and headings

| Use | For |
|---|---|
| `Head A`, `Head B`, `Head C` or `Head D`, or the code `<section>` | An interior section below a chapter, at any depth; its heading is one of the heads, by the editor's choice. |

### Title parts

| Use | For |
|---|---|
| `Subtitle` | A section subtitle, inside the section's header. |
| `Authors` | One author line of a section or the title page. |

### Boxed matter

| Use | For |
|---|---|
| `Box Title`, or the code `<box>` | Boxed matter set apart from the running text; labelled uniquely by the generator; heading levels inside continue by default. |
| `Box Text First` | The first paragraph in a box, or after a heading in one. |
| `Box Text` | A paragraph in a box. |
| `Box List 1` (the list style `Box List`) | A bulleted list in a box. |
| `Conformance Title`, or the code `<conformance>` | What conformance to the standard requires, as numbered statements. |
| `Conformance Text` | A paragraph of a conformance statement. |
| `Advanced Title`, or the code `<advanced>` | A passage a first reading may skip, marked in the margin in print and by its label in the EPUB. |
| `Advanced Text` | A paragraph of a passage a first reading may skip. |
| `Specimen Title`, or the code `<specimen>` | A vocabulary entry shown in use, in the reference part; it holds whatever flow the entry it shows may sit in. |

### Pull Quotes

| Use | For |
|---|---|
| the code `<pullquote>`, or a break | A pull quote, repeating text from the page. |
| `Pull Quote Text` | A paragraph of pullquote text. |

### Footnotes

| Use | For |
|---|---|
| the code `<footnote>`, or a break | A note placed at the foot of the page in print and at the end of the section in EPUB. |
| `Footnote Text` | A paragraph of footnote text. |

### Paragraphs

| Use | For |
|---|---|
| `Text First` | The first paragraph after a heading or a block, set full out. |
| `Text` | An indented body paragraph. |
| `Text Break` | A full-out paragraph after a space break. |
| `Block` | An indented block. |
| `Signature` | A signature at the end of a section, lines by br. |
| `Source` | A source line. |
| the code `<columns>` | A multi-column block, such as addresses on a copyright page. |

### Quotes

| Use | For |
|---|---|
| the code `<quote>`, or the styles spelled `Quote …` | A block quotation of one or more paragraphs. |
| `Quote Text` | A paragraph of a block quotation. |

### Poetry

| Use | For |
|---|---|
| the code `<poetry>`, or the styles spelled `Poetry …` | A poem or a passage of verse, a paragraph to the line; a break line opens a stanza. |
| `Poetry Title` | The title of a poem. |
| `Poetry Line 1` | A line of verse. |
| `Poetry Line 1 Break` | The first line of a stanza. |
| `Poetry Line 2` | An indented line of verse. |
| `Poetry Line 2 Break` | The first indented line of a stanza. |
| `Poetry Credits` | The source of a poem. |

### Dialogue

| Use | For |
|---|---|
| the code `<dialogue>`, or the styles spelled `Dialogue …` | A dialogue, a paragraph to the speech. |
| `Dialogue Title` | The title of a dialogue. |
| `Dialogue Speech 1` | A speech. |
| `Dialogue Speech 2` | An indented speech. |
| `Dialogue Speech Break` | A speech after a break. |

### Lists

| Use | For |
|---|---|
| `List Number 1`, `List Number 2`, `List Number 3` (the list style `List Number`) | A numbered list. |
| `List Alpha Upper 1`, `List Alpha Upper 2`, `List Alpha Upper 3` (the list style `List Alpha Upper`) | A list lettered A, B, C. |
| `List Alpha Lower 1`, `List Alpha Lower 2`, `List Alpha Lower 3` (the list style `List Alpha Lower`) | A list lettered a, b, c. |
| `List Roman Upper 1`, `List Roman Upper 2`, `List Roman Upper 3` (the list style `List Roman Upper`) | A list numbered I, II, III. |
| `List Roman Lower 1`, `List Roman Lower 2`, `List Roman Lower 3` (the list style `List Roman Lower`) | A list numbered i, ii, iii. |
| `List Legal 1`, `List Legal 2`, `List Legal 3` (the list style `List Legal`) | A list numbered 1, 1.1, 1.1.1. |
| `List Unnumbered 1`, `List Unnumbered 2`, `List Unnumbered 3` (the list style `List Unnumbered`) | An ordered list whose numbers are not shown. |
| `List 1`, `List 2`, `List 3` (the list style `List`) | An unordered list with no marker. |
| `List Bullet 1`, `List Bullet 2`, `List Bullet 3` (the list style `List Bullet`) | A bulleted list. |
| `List Definition` | A stacked term list. |
| `List Term` | A two-column term list. |

### Figures

| Use | For |
|---|---|
| the code `<figure>`, or the styles spelled `Figure …` | A figure: one image and its caption; never a table. |
| `Figure Caption` | The caption of a figure, with its label and number. |
| `Figure Media` | The paragraph that holds the figure's image. |
| `Figure Alt` | The alternative text, as typed in the manuscript; the converter moves it to the image's alt. |
| `Figure Credits` | The credit line of a figure. |
| `Figure Note` | A note under a figure. |
| the code `<long-description>`, or the styles spelled `Long Description …` | A figure's long description, immediately after the figure, which points at it with aria-details. |
| `Long Description Text` | A paragraph of a long description. |

### Tables

| Use | For |
|---|---|
| the code `<table-figure>`, or the styles spelled `Table …` | A table with its caption. |
| `Table Caption` | The caption of a table, with its label and number. |
| `Table` | A data table, in its wrapper; thead and tbody as row groups; header cells scoped. |
| `Table Head` | A paragraph in a header cell. |
| `Table Subhead` | A subheading paragraph in a cell. |
| `Table Text` | A paragraph in a data cell. |
| `Table Credits` | The credit line of a table. |
| `Table Note` | A note under a table. |

### Audio and Video

| Use | For |
|---|---|
| the code `<audio-figure>`, or the styles spelled `Audio …` | A sound recording with its caption, listed in the list of audio; the recording's transcript follows it inside the figure. |
| `Audio Caption` | The caption of a recording, with its label and number. |
| the code `<video-figure>`, or the styles spelled `Video …` | A video with its caption, listed in the list of video; the video's transcript follows it inside the figure. |
| `Video Caption` | The caption of a video, with its label and number. |

### Equations

| Use | For |
|---|---|
| `Block Equation` | A display equation: a MathML math element, display block. |
| `Equation Inline` | An inline equation: a MathML math element, display inline. |

### Inline styles

| Use | For |
|---|---|
| `Emphasis` | Emphasis (italic). |
| `Strong` | Strong (bold). |
| `Superscript` | Superscript. |
| `Subscript` | Subscript. |
| `Small Caps` | Small capitals. |
| `Citation` | The title of a cited work. |

### Links and references

| Use | For |
|---|---|
| `URL` | An external URL's text, inside its link, so a long URL can break. |
| `Note Reference` | The in-text note reference, holding the link to the note. |

### Code

| Use | For |
|---|---|
| `Code Listing` | Program text or markup, set as it is written, line for line; its language in data-language. |
| the code `<listing>`, or the styles spelled `Listing …` | A numbered, captioned code listing: one code listing and its caption, listed with the figures. |
| `Listing Caption` | The caption of a listing, with its label and number. |
| `Code` | Code in the running text: a value, an expression, a command. |
| `Code Name` | The name of an element, attribute, class, field, check or style, in the running text. |
| `Code Path` | A file or directory path, in the running text. |

### Terms and excerpts

| Use | For |
|---|---|
| `Term` | The defining instance of a term, linked to its glossary entry where the glossary has one. |
| the code `<specification-excerpt>`, or the styles spelled `Specification …` | Words quoted from a public specification, with its address in cite and a closing source paragraph naming it. |
| `Specification Text` | A paragraph of a specification excerpt. |

## 3. Word's own features

Use Word's footnotes and endnotes, bookmarks for anything a cross-reference points at, its cross-reference fields, hyperlinks, index entry fields, equations, comments and tracked changes, as you already do. Each is carried into the book; comments and tracked changes are counted and reported when the manuscript is converted, never refused.

### Notes

A note is a note in Word, never a superscript number typed into the text. Where the book prints it is the house's choice, made once per part of the book, and Word's two kinds of note say which:

- **In the chapters, a footnote.** Use Insert Footnote at the word the note belongs to. The book sets the note after the paragraph that calls it, so a reader meets it where it is called, on the page or the screen.
- **Where a chapter keeps its notes at its end, an endnote** inside that chapter. In this house only the reference chapter on the checks does: its notes are many and short, and read better together.
- **In the conclusion and the afterword, an endnote** too. Their notes are collected in the back matter's Notes, under the heading of the section they come from.

Never type the note's number, and never write a note's text as an ordinary paragraph at the end of a chapter: Word numbers notes, and the book numbers them again, per chapter.

A note is a sentence or two, with its source. A note that runs to several paragraphs is a sign that it wants to be an `advanced` aside instead.

### Queries to the author

A query is a Word comment on the words it concerns, never text typed into the manuscript. Ask one question per comment, as a question: "Should this say which manifest: the base's or the house's?" The author answers in a reply to the comment and changes the text with Track Changes on. The comments and the changes are counted when the manuscript is converted, and none of them reaches the book.

## 4. What not to type

- Chapter, figure and table numbers, and the words "Part", "Chapter", "Figure", "Table" before them: they are generated.
- Page numbers, and "see page": a cross-reference field does it.
- List numbers and bullets: a list style does it.
- Blank paragraphs for space: a style's spacing, or `Text Break` after a space break.

In this house, also:

- Listing numbers, and the word "Listing" before them: a listing's caption is numbered as a figure's is.
- Line numbers in a code listing, or spaces to line code up that a tab in the program did not: a listing is the program's text exactly as it is.
- Curly quotation marks, dashes or ellipses inside code: Word's AutoFormat makes them as you type, and a reader who copies the code gets something the program will not read. Turn AutoFormat's "straight quotes with smart quotes" off for a code paragraph, or undo the change at once with Ctrl+Z.

## 5. Index entries

The index is made from entries marked in the text, never typed as a list. Mark an entry with Word's Mark Entry (Alt+Shift+X), at the place the reader should be sent, so that each entry is an `XE` field where it is used and the index itself is an `INDEX` field the book regenerates.

- **The heading** is a noun or a noun phrase, in the singular, as a reader would look it up: "profile", "conformance statement", "Word template". An element, a class or a check is indexed by its name exactly, in code: `figure.listing`, `cover.alt`.
- **A subentry** narrows its heading, joined by a colon in Mark Entry's field: `profile:patches`. The house goes to four levels, and seldom needs more than two.
- **Mark the place, not the page.** Put the entry on the paragraph, list item or heading that treats the subject, not on a passing mention. A subject treated over several paragraphs is marked once, at its start.
- **See and see also** are cross-references, chosen in Mark Entry: "Cross-reference: see conformance statement". Use "see" when the heading has no locators of its own and "see also" when it has.
- **A term defined in the book** is indexed where it is defined, in its `Term` style, as well as wherever else it is treated.

Never type an index, page numbers or "passim": the book generates them, and a digital edition has no pages.

## 6. Code, terms and quoted specifications

This house's books are about schemas and programs, and show a good deal of both. The house's rules are in its style guide (`README.md`, "The house's rules"); this is how an editor carries them out in Word.

### Code listings

- A **listing** is the code in one `Code Listing` paragraph, each line of the program ended by a line break (Shift+Enter), never by a new paragraph. A **numbered listing** is that paragraph followed by its caption in `Listing Caption`, which says what the listing shows; the caption makes it a listing, and its number is generated. A line or two of code in the flow of the text, which needs no number, is the `Code Listing` paragraph alone.
- **Name the language.** Word has nowhere to carry it, so add a comment on the listing saying which: `xml`, `yaml`, `css`, `rnc`, `shell`, `json`, or `text` for output that is in no language. The conversion vendor records it; a listing with no language is a finding.
- **Paste code as plain text** (Paste Special, Unformatted Text, or Keep Text Only) and style it afterwards, so that no colour, font or highlighting comes with it.
- **Never a picture of code.** A screenshot of a program is a figure of the screen, and its code, if the reader needs it, is a listing beside it.
- **Keep a listing exact.** Do not shorten its lines, reflow it or correct its spelling. If a line is too long for the page, the book wraps it; if a listing is too long for the chapter, show a part of it and say so in the caption ("its list of classes shortened").

### Code in the running text

Three character styles, by what the words are, not how they look:

- `Code Name` for the name of an element, an attribute, a class, a field, a check or a style: `figure`, `data-language`, `cover.alt`, `Listing Caption`.
- `Code Path` for a file or a directory: `profiles/base/base.yaml`, `css/fonts/`.
- `Code` for anything else typed exactly: a value, an expression, a command, `sha256sum package.xml`.

A name keeps its exact spelling and case, even at the start of a sentence; rewrite the sentence rather than capitalise it.

### Terms

- A term is styled `Term` once, where it is defined: the sentence that says what it means. Every later use is plain text.
- Every term styled `Term` is in the glossary, with the same definition in fewer words, and is indexed where it is defined.
- A term is defined before it is used, or in the sentence that first uses it.

### Specification excerpts

Words quoted from a public specification stand between the codes `<specification-excerpt …>` and `</specification-excerpt>`, the opening code's label saying what is quoted: `<specification-excerpt Excerpt from EPUB 3.3, section 4.1>`. The quoted paragraphs are `Specification Text`, exactly as the specification has them, and the last paragraph is a `Source` naming the specification, its version, its section and its address. A paraphrase is the book's own text, in ordinary paragraphs, with the specification cited.

### Conformance statements

A box of what conformance requires opens with `<conformance>` and its title in `Conformance Title`, and closes with `</conformance>`. Each statement inside it is a `Conformance Text` paragraph beginning with its number, between the codes `<reference-unit bps-conformance 2.1>` and `</reference-unit>`, so that the rest of the book can cite it by that number. A statement is one requirement; two are two statements.
