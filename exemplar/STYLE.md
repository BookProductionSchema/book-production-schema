# The exemplar's style

The exemplar is the documentation of the Book Production Schema, produced as a book to the standard it documents, under the Book Production Press house profile. This file is its style sheet: the voice, the reader, the devices, and the markup conventions every chapter keeps. It is the first thing written and the thing a new chapter is checked against.

**Review.** The voice is Sean's to settle on the sample, the opening of chapter 1 (`package/text/ch01.xhtml`, its first section). Until he has, the rest of the book is written to this file and revised to whatever he settles.

## The voice

A conversational technical manual, in the manner of Knuth's *The TeXbook*, Lamport's *LaTeX: A Document Preparation System*, Peter Seibel's *Practical Common Lisp*, Paul Graham's *On Lisp*, Matthew Flatt's Scribble documentation and Matthew Butterick's *Practical Typography*: personable, easy-going, now and then funny, and exact underneath.

- **The reader** works in book production: among the most technical people in publishing, but not usually a programmer. An editor, a production manager, a typesetter, a conversion vendor's engineer. They know what a running head is and why a widow matters; they may never have written XPath.
- **First and second person.** "We" is the author and the reader working together; "you" is the reader doing something. The standard is "the standard", not "we".
- **Plain words, short paragraphs**, a paragraph making one point. An example before the rule it illustrates. A term is defined the first time it is used, with `dfn`, and is in the glossary.
- **Each XML or programming idea is explained the first time it appears**, in publishing's terms first and then exactly: "a class is the style name the file carries with it", then what `class` is in XHTML.
- **Jokes are welcome where they help the point**: a dry aside, an understatement, the occasional absurd example. Never at the expense of the reader, a vendor, a house or a person. No jokes in conformance statements, specification excerpts or the reference part's definitions.
- **Exact underneath.** Every claim about the standard comes from its documents, which each content document names in its head (below). The explanations, examples, asides and jokes, the poem, the dialogue and the cast's voices are the book's own, and claim nothing about the standard that the documents do not.
- **The book names no implementation.** It teaches the standard with the standard's own files and with public tools: `sha256sum` (or `shasum -a 256`) for hashes; Jing, Saxon-HE and SchXslt2 for the grammar and the Schematron, through the open skill's `scripts/validate.sh` or one at a time; a Sass compiler for the stylesheets; a JSON Schema validator over `profiles/profile.schema.json` for a profile's shape; EPUBCheck and Ace for an EPUB. Where a step has no public tool, packing a package into an EPUB or the audit's own checks, the book says what a tool that follows `docs/package.md` or the check catalogue does, in prose. Every listing is correct for the tool it names, and shows that tool's output in its real form or describes it. No program, command, path or plan of any implementation is named, with one exception: the about-the-author page names, as a fact about the author, the software he also wrote. The maintainer is named otherwise only as the standard's maintainer and copyright holder.
- British spelling, as the standard's documents use it. Numbers under ten in words, except in technical values. Dates as "3 November 2026".

## The devices

- **The worked example.** Part I builds one small package, *A Small Book of Bridges*, from its first chapter to its last: chapter 2 lays it out, hashes it and validates it, chapter 3 writes its profile patch, chapter 4 packs and audits it, chapter 5 validates it, chapter 6 styles it, chapter 7 writes its manuscript, chapter 8 converts it. Each chapter adds what it has just explained, and ends with the package in a state the reader can validate. Its files appear as listings.
- **Exercises with answers at the back.** Each Part I chapter ends with `questions` for review; the `answers` in the back matter answer each, linked both ways, as *The TeXbook*'s exercises are answered in its appendix. A chapter's `practice` box is a longer exercise on the worked example.
- **Passages a first reading may skip** are the house's `advanced` asides, with the house's own mark and a label beginning "On a second reading". Not Knuth's dangerous-bend sign, which is his.
- **The cast**, the characters of cryptography's examples, here the parties to a book:
  - **Alice**, an editor at Book Production Press. Careful, quick, impatient with tools that make her say things twice.
  - **Bob**, a conversion vendor. Has seen every way a Word file can go wrong; enjoys telling you about it.
  - **Charlie**, the press's production manager. Wants one answer to "is this book ready?" and a record of why.
  - **Eve**, who reads every file: the audit. Not malicious, merely thorough.

  They speak in the prologue, the epilogue, the case study and the dialogue in chapter 4; Charlie signs the foreword; their endorsements are in character, credited to them as the characters they are. The notes on the contributors introduce them as characters, from Rivest, Shamir and Adleman's 1978 paper where Alice and Bob first appeared. No real person is quoted, endorses the book or speaks in it.
- **The poem**, about publication schemas, in chapter 5 (`package/text/ch05.xhtml`), with Sean's reading of it in the list of audio. A stanza of it is the book's epigraph.
- Nothing is quoted from any of the books named above beyond what the bibliography cites, and none of their signs or names is imitated.

## The markup

Every content document is XHTML in the Book Production Press vocabulary: the base's entries and the house's. The open skill's `references/vocabulary.md` (`skills/book-production-schema/`) and the schema pages (`docs/schema/`) show every base entry's markup; the house's README shows the house's. A chapter validates with the house skill's `scripts/validate.sh` (`skills/book-production-press/`), which runs Jing, Saxon-HE and SchXslt2.

- **One content document per top-level section**, named for it: `ch01.xhtml` for chapter 1, `foreword.xhtml`, `index.xhtml`. A part's document holds its opener and its contents; its chapters stand beside it in the spine, as the base's parts and chapters do, so every document stays small enough for a reading system and an accessibility checker to read quickly.
- **Sources in the head.** Each document's head names the standard's documents it presents, with each one's SHA-256: `<meta name="bps:source" content="ch02 docs/package.md sha256:…"/>`, one per source, the first word the id of the section that presents it. A document whose source's `sha256sum` is no longer the recorded hash was written against an older text, and is read again and revised.
- **Ids** are stable and prefixed by the document: `ch02-pack`, `ch02-l1` (listing 2.1), `ch02-f1` (figure 2.1), `ch02-t1` (table 2.1), `ch02-n1` (note 1), `ch02-q1` (question 1), `ix-…` (index locators). An `aria-labelledby` points at the heading's id, which is the section's id plus `-t`.
- **Headings**: a chapter's `h1` holds the number group and the title proper, as the base exemplar shows; interior heads are `h2` to `h5` by depth, `head-a` to `head-d`. Labels and ordinals (`Chapter`, `2`, `Figure`, `2.1`) are written in their spans, as generated text in a manuscript would be.
- **Code**: a listing is `figure.listing` holding `pre.code-listing` with `data-language`, and a caption whose label is "Listing". Names in the text are `code.code-name`, paths `code.code-path`, values `code`.
- **Specification excerpts** quote exactly, with `cite` the specification's URL and a final `p.source` naming it, its version and section.
- **Conformance statements** are `aside.conformance`, each statement a `bps:unit` of the scheme `bps-conformance`, addressed chapter and statement (`ref="3.4"`). Elsewhere a statement is cited with `bps:ref`.
- **Notes**: Part I's notes are footnotes in the text (`aside.footnote` after the paragraph); chapter 11 keeps its own `chapter-endnotes`; the conclusion's and the afterword's notes are collected in the back matter's `endnotes`.
- **The index**: each index locator is an `id` on the element it indexes (a `span.anchor` where it marks no element), named `ix-<term>`; the index is written last, from them.
- **No inline style, no `title` attribute, no `style` element.** The look is `house.css`.
- **Conditional content**: `bps:cond="print"`, `"digital"`, `"edition-1"`, as whole tokens.
