<!-- Generated from book-production-press 0.2.0; the profile is the source, and the next release regenerates this file. -->

# The schema of book-production-press 0.2.0

One page per entry of the vocabulary: its selector and attributes, how each tool spells its style, what it must contain, the rules that check it, its CSS and its content model. The profile's content address is `b1c796658f42550e0e8d1e226d1a287d27b0f64146ac26ddd03c9bd634415dd9`.

A print page marker (`pagebreak`) stands at the beginning of the page it names, before the first of that page's content: so a section opens with its heading once any page marker before the heading is passed over, and a section takes a page marker wherever a page begins in it, whether or not it is among what the section holds (DAISY Knowledge Base, navigation/pagebreaks: a marker is placed at the start of its page's content, and before a heading, never inside it).

## Cover

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [cover](cover.md) | `section.cover` | section |  |
| [cover-image](cover-image.md) | `img.cover` | object |  |

## Title page

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [title-page](title-page.md) | `section.title-page` | section |  |
| [title-page-title](title-page-title.md) | `section.title-page h*.title` | heading | `Title Page Title` |
| [title-page-edition](title-page-edition.md) | `section.title-page p.edition` | paragraph | `Title Page Edition` |
| [title-page-publisher](title-page-publisher.md) | `section.title-page p.publisher` | paragraph | `Title Page Publisher` |

## Copyright page

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [copyright](copyright.md) | `section.copyright` | section |  |
| [copyright-title](copyright-title.md) | `section.copyright h*.title` | heading | `Copyright Title` |
| [copyright-text](copyright-text.md) | `section.copyright p.text` | paragraph | `Copyright Text` |

## Contents page

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [toc](toc.md) | `nav.toc` | section |  |
| [toc-title](toc-title.md) | `nav.toc h*.title` | heading | `TOC Title` |
| [toc-list](toc-list.md) | `nav.toc ol.list` | list | `TOC List` |

## Introduction

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [introduction](introduction.md) | `section.introduction` | section |  |
| [introduction-title](introduction-title.md) | `section.introduction h*.title` | heading | `Introduction Title` |

## Chapter

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [chapter](chapter.md) | `section.chapter` | section |  |
| [chapter-title](chapter-title.md) | `section.chapter h*.title` | heading | `Chapter Title` |
| [chapter-number](chapter-number.md) | `section.chapter p.number` | paragraph | `Chapter Number` |

## Bibliography

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [bibliography](bibliography.md) | `section.bibliography` | section |  |
| [bibliography-title](bibliography-title.md) | `section.bibliography h*.title` | heading | `Bibliography Title` |
| [bibliography-entry](bibliography-entry.md) | `section.bibliography p.entry` | paragraph | `Bibliography Entry` |

## About the Author

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [about-the-author](about-the-author.md) | `section.about-the-author` | section |  |
| [about-the-author-title](about-the-author-title.md) | `section.about-the-author h*.title` | heading | `About the Author Title` |

## Sections and headings

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [section](section.md) | `section.section` | section |  |
| [head-a](head-a.md) | `h*.head-a` | heading | `Head A` |
| [head-b](head-b.md) | `h*.head-b` | heading | `Head B` |

## Title parts

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [number](number.md) | `span.number` | character |  |
| [label](label.md) | `span.label` | character |  |
| [ordinal](ordinal.md) | `span.ordinal` | character |  |
| [title-proper](title-proper.md) | `span.title` | character | `Caption Title` |
| [subtitle](subtitle.md) | `p.subtitle` | paragraph | `Subtitle` |
| [authors](authors.md) | `p.authors` | paragraph | `Authors` |

## Boxed matter

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [box](box.md) | `aside.box` | section |  |
| [box-title](box-title.md) | `aside.box h*.title` | heading | `Box Title` |
| [box-text-first](box-text-first.md) | `aside.box p.text-first` | paragraph | `Box Text First` |
| [box-text](box-text.md) | `aside.box p.text` | paragraph | `Box Text` |
| [box-list](box-list.md) | `aside.box ul.list` | list | `Box List` |

## Footnotes

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [footnote](footnote.md) | `aside.footnote` | section |  |
| [footnote-text](footnote-text.md) | `aside.footnote p.text` | paragraph | `Footnote Text` |

## Paragraphs

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [text-first](text-first.md) | `p.text-first` | paragraph | `Text First` |
| [text](text.md) | `p.text` | paragraph | `Text` |
| [text-break](text-break.md) | `p.text-break` | paragraph | `Text Break` |

## Quotes

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [quote](quote.md) | `blockquote` | group |  |
| [quote-text](quote-text.md) | `blockquote p.text` | paragraph | `Quote Text` |

## Lists

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [list-head](list-head.md) | `p.list-head` | paragraph | `List Head` |
| [list-number](list-number.md) | `ol.list-number` | list | `List Number` |
| [list](list.md) | `ul.list` | list | `List` |
| [list-bullet](list-bullet.md) | `ul.list-bullet` | list | `List Bullet` |

## Figures

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [figure](figure.md) | `figure.figure` | object |  |
| [figure-caption](figure-caption.md) | `figure.figure figcaption.caption` | paragraph | `Figure Caption` |
| [figure-media](figure-media.md) | `figure.figure p.media` | paragraph | `Figure Media` |
| [figure-alt](figure-alt.md) | `figure.figure p.alt` | paragraph | `Figure Alt` |
| [figure-credits](figure-credits.md) | `figure.figure p.credits` | paragraph | `Figure Credits` |

## Images

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [image](image.md) | `img` | object |  |
| [image-inline](image-inline.md) | `img.image-inline` | object |  |

## Tables

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [table-skip](table-skip.md) | `p.table-skip` | paragraph |  |
| [table-figure](table-figure.md) | `figure.table` | object |  |
| [table-caption](table-caption.md) | `figure.table figcaption.caption` | paragraph | `Table Caption` |
| [table-wrapper](table-wrapper.md) | `figure.table div.table` | group |  |
| [table](table.md) | `table` | table | `Table` |
| [header-cell](header-cell.md) | `th` | cell |  |
| [data-cell](data-cell.md) | `td` | cell |  |
| [table-head](table-head.md) | `figure.table p.head` | paragraph | `Table Head` |
| [table-text](table-text.md) | `figure.table p.text` | paragraph | `Table Text` |
| [table-note](table-note.md) | `figure.table p.note` | paragraph | `Table Note` |

## Inline styles

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [emphasis](emphasis.md) | `i` | character | `Emphasis` |
| [strong](strong.md) | `b` | character | `Strong` |
| [superscript](superscript.md) | `sup` | character | `Superscript` |
| [subscript](subscript.md) | `sub` | character | `Subscript` |
| [small-caps](small-caps.md) | `span.small-caps` | character | `Small Caps` |
| [citation](citation.md) | `cite` | character | `Citation` |
| [language](language.md) | `span.lang` | character |  |

## Links and references

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [link](link.md) | `a` | character |  |
| [url](url.md) | `span.url` | character | `URL` |
| [note-ref](note-ref.md) | `span.note-reference` | character | `Note Reference` |

## Markers

| Entry | Selector | Kind | Style |
|---|---|---|---|
| [anchor](anchor.md) | `span.anchor` | character |  |
| [pagebreak](pagebreak.md) | `span.pagebreak` | character |  |

