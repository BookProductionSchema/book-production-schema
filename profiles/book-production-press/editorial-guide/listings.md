<!-- The house's own text for the editorial guide's section on code listings and terms, written
     by hand (M3-S05). `pubstandard docs editorial` places it as a section of its own in the
     house's editorial guide; this file is the source, not the output. -->

## Code, terms and quoted specifications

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
- `Code` for anything else typed exactly: a value, an expression, a command, `just standard`.

A name keeps its exact spelling and case, even at the start of a sentence; rewrite the sentence rather than capitalise it.

### Terms

- A term is styled `Term` once, where it is defined: the sentence that says what it means. Every later use is plain text.
- Every term styled `Term` is in the glossary, with the same definition in fewer words, and is indexed where it is defined.
- A term is defined before it is used, or in the sentence that first uses it.

### Specification excerpts

Words quoted from a public specification stand between the codes `<specification-excerpt …>` and `</specification-excerpt>`, the opening code's label saying what is quoted: `<specification-excerpt Excerpt from EPUB 3.3, section 4.1>`. The quoted paragraphs are `Specification Text`, exactly as the specification has them, and the last paragraph is a `Source` naming the specification, its version, its section and its address. A paraphrase is the book's own text, in ordinary paragraphs, with the specification cited.

### Conformance statements

A box of what conformance requires opens with `<conformance>` and its title in `Conformance Title`, and closes with `</conformance>`. Each statement inside it is a `Conformance Text` paragraph beginning with its number, between the codes `<reference-unit bps-conformance 2.1>` and `</reference-unit>`, so that the rest of the book can cite it by that number. A statement is one requirement; two are two statements.
