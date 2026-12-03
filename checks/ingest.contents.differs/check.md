# ingest.contents.differs

A contents typed in the manuscript agrees with the one made from the book.

## What is examined

The entries typed under the heading of a contents, of a part's contents and of a list of illustrations, tables, audio or video, against the entries a converter makes there from the book's headings and captions. A typed entry is matched to what it lists by its link, where it has one: the bookmark on a heading means the heading's section, and the bookmark round an object, or in it, the object. An entry with no link, or whose link names nothing in the manuscript, is matched by its words, first to an entry of the made section and then to any heading of the book (for a list, any caption). Words are compared without regard to case, to spacing and to punctuation, and an entry has its heading's words when it has the made entry's, the heading's title alone, or the title after its number with or without its label. A page reference (a `PAGEREF` field), and a tab and a page number at an entry's end, are not its words. An entry's level is its style's: a level of the section's list, or an entry of the section's own (a front-matter item's). The result of a field that Word generated (`TOC`) is not examined: it is not typed, and it is dropped (`ingest.word.ignored-part`). A section under whose heading nothing is typed is not examined either.

## Parameters

None.

## The finding

One finding for each difference: an entry typed for what the made section leaves out; an entry of the made section that was not typed; an entry in other words than the book's; an entry at another level than the made one has it; an entry that stands on the other side of another than it does in the book, said once for an entry that was moved; and an entry that names nothing in the book. After twelve in one section, one finding counts the rest. A finding names an entry by its number among those typed and what it lists by its `id`; the entry's words and the book's are kept beside the finding as an excerpt and are not in its message. The typed entries are set aside whatever is found: the book has the made section.

## Citation

Book Production Schema, `docs/conversion-spec.md` §8 (what is generated is never typed; a typed contents is compared with the made one). EPUB 3.3 §7.4.2, The `toc nav` element: "EPUB creators SHOULD order the references in the toc nav element such that they reflect both: the order of the referenced EPUB content documents in the spine; and the order of the targeted elements within their respective EPUB content documents." DAISY Knowledge Base, navigation/toc, of nested entries: "Ordered lists are nested to reproduce the hierarchy of the publication."

## Severity

`notice`, and no more under any profile, which may disable it: the contents of the book is always the one made from the book, so a difference changes nothing in the package and never what is determined of it. It says what an editor expected the contents to be, and so what rules a house's editors apply.

## Repair

None is needed for the book to be made. Where the typed entry is what is meant, change the heading or the caption it lists, or state the rule in the house's profile (`generated.contents`: how deep the contents goes, and which sections are its body and close it); the made section then agrees with the typed one. Where the made one is what is meant, the typed entries may go, or be typed again from it.

## Fixtures

Generated from the base specimen's manuscript, never edited by hand; the next release regenerates them.

- `failing/manuscript.docx`: the base specimen's manuscript, in which the first entry typed under the contents' heading has a word more than the heading it links to.
- The passing fixture is the base specimen's manuscript itself, `exemplar/base/manuscript/`, whose typed contents, parts' contents and lists are the made ones, and which raises none of this rule.
