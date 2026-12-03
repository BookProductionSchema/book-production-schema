# exemplar

The specimens of the standard's profiles: for the base and for each house, a complete book generated from the resolved profile, using every active entry of its vocabulary at least once. A specimen is the thing a vendor is handed as "produce this", the design sample under the profile's stylesheet and Word template, and the proof that the vocabulary fits together. Because it is generated from the profile it never drifts from it: an entry added to the profile appears in the next specimen, and one removed disappears.

The book is fiction throughout. Its title, *The Whole Art of Printing*, and its author are invented; its text is Joseph Moxon's *Mechanick Exercises on the Whole Art of Printing* (1683), in the public domain (`corpus/`).

A specimen takes one of two forms, which its profile states (`specimen.form`, `docs/profile-format.md` §6.2). The base's is the **full** form: every entry in every arrangement, with parts, conditional paragraphs and section codes in its manuscript wherever a style alone cannot mark a feature; where a style would be indistinguishable on the page, a paragraph opens with the style's name as a run-in label (`Text First.`), once per style, and headings name their style the same way (`Head A: Of Cases`). Book Production Press's is the **plain** form, and is the standard's demonstration title: a plain nonfiction book as an author writes one, with a title page, a copyright page, the contents, an introduction, three chapters, a bibliography and a page about the author, no run-in labels and no parts, and a manuscript with no section code in it. Its cover is in its package and its EPUB, and stands beside its manuscript, not in it. Its copyright page names, where a printed book carries its printing lines, the commit of this repository it was built from and the hash of the profile it is a specimen of. Nothing in it is documentation: the standard's documents are in `docs/`, and a house's in its profile directory.

| Path | What it is |
|---|---|
| `base/` | the base profile's specimen: `package/` (the canonical XML package, `package.xml` and its `text/`, `css/`, `images/` and `media/`), `epub/base.epub` packed from it, `manuscript/base.docx` written from it in the base's Word template |
| `book-production-press/` | the house's specimen, the demonstration title, in the plain form: the same three, under the house's stylesheet and template, with the entries the house keeps and none it has switched off, and in `manuscript/`, beside the manuscript, the cover a submission hands over with it, `cover.png` and its description `cover.txt`; it carries the test ISBN 9780000000019 |
| `corpus/` | the filler: Moxon's text, with its provenance |
| `assets/media/` | the recording, the video and its captions the specimens embed |

**A manuscript is where a template is designed**, so a specimen's manuscript shows every style it can, and no more of one style than shows it. In a full specimen no more than five paragraphs of running text (`Text First` and `Text` together) stand in a row: a longer run is cut, not padded with other matter. A plain specimen is a book, and its text runs as a book's does. And in every specimen's manuscript the sections that are made from the book show what was made for this book, each entry a paragraph in the style of its level or its kind: the contents, a part's contents, the lists of figures and of tables, the index under its letters, and the notes a section collects. An entry has no page number, since a manuscript has no pages. A contents, a part's contents and a list of figures or of tables are typed and linked, as a house makes one in Word: each entry is a hyperlink to a bookmark on the heading it lists, or round the figure or the table it lists, and no `TOC` field stands there. The index is the result of its `INDEX` field, so that updating the field in Word puts Word's own index in the entries' place; an index entry is located as the package locates it until the book has pages, by the label of the section its term is in (`Chapter 1`). The notes are plain words. These entries are for the eye, and being the made ones they differ in nothing from what a conversion makes, so it says nothing of them (`ingest.contents.differs`). A conversion sets them aside and makes each section again from the book (`docs/conversion-spec.md` §8), so the manuscript with them and without them is the same book. What a manuscript cannot show is what it cannot carry: a recording and a video, their captions, and the lists of them.

Every file under `base/` and `book-production-press/` is generated; none is edited by hand, and the next generation replaces it. A manuscript saved once in Word is kept as `<name>.docx` beside the generated `<name>.generated.docx`.

## Checking a specimen

Everything here can be checked with public tools, from the root of this repository. The skills (`skills/`) have scripts for the first three; each names the tools it needs and the variables that point at them.

1. **The grammar.** `skills/book-production-press/scripts/validate.sh exemplar/book-production-press/package` (or the open skill's over `exemplar/base/package`), with Jing and Saxon-HE on the path and `SCHXSLT2` naming the SchXslt2 directory, validates every content document against the profile's grammar and Schematron and `package.xml` against `grammar/package.rnc`. It prints `validate.sh: no findings`.
2. **The EPUB.** `java -jar epubcheck.jar exemplar/book-production-press/epub/book-production-press.epub` (or `scripts/epubcheck.sh`) finds no errors and no warnings.
3. **Accessibility.** `ace -o ace-report exemplar/book-production-press/epub/book-production-press.epub` (or `scripts/ace.sh`) writes Ace's report. It has one warning, and it is the base's by design: a notice box's role is `note`, since ARIA in HTML allows no `doc-notice` on an aside.
4. **The package's hashes.** Each manifest item's `sha256` in `package.xml` is the `sha256sum` (or `shasum -a 256`) of its file under `package/`.

The rest of the audit, the checks of the catalogue (`checks/`) under the profile and the determination the profile's audit section makes (`docs/profile-format.md` §9), is for any audit that implements the catalogue; under its profile each specimen is `clean`.

## What is still a placeholder

- **The cover** is a plain field of colour with the book's name as its text alternative; a designed cover may replace it.
- **The media** are a one-second tone and a one-second plain frame with captions, enough to carry the audio, video, track and transcript entries.
- **The images** are generated: a figure of fixed size and a small mark for the inline, left and right images.
