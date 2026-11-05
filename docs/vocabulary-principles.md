# The principles of the base vocabulary

*The rules the vocabulary of the base profile is built on: what every entry keeps, how a style name is formed, why some entries are shaped as they are, what the base prohibits, and the reference scheme for numerically indexed content. The entries themselves are in `profiles/base/base.yaml`, the authority for every spelling; [`vocabulary-reference.md`](vocabulary-reference.md) and [`schema/`](schema/README.md) are generated from it. The `bps:` extensions are in [`extensions.md`](extensions.md).*

The base vocabulary names the parts of a book, gives each its meaning (`epub:type` and `role`), its structural constraints, and the Word and InDesign style names the base uses. It is designed from the structure of a book and from the public vocabularies (the EPUB Structural Semantics Vocabulary, SSV; DPUB-ARIA 1.1; WAI-ARIA 1.2), not from any house's list; where a house arrived at the same name, that is the domain speaking. A house's own names appear in the base only as examples of what a profile must be able to express.

## 1. Principles

1. **Heading element is outline depth; heading class is visual.** The element (`h1` to `h6`) is the depth of the enclosing `section`, `nav` and `aside` elements; the class names the visual style. A heading at a depth greater than six is a `p` with the heading class and `role="heading"` with `aria-level`.
2. **Ordered-token class patterns.** A composed class is a fixed-order group of tokens (`shade-even top left`), so that one class maps one to one to one Word style and one InDesign style, and the grammar can state it as a pattern.
3. **`header` only when the section head has more than one element.** A lone title stands by itself; `header` wraps title plus subtitle, authors or a part contents list.
4. **`nav` and `aside` are sections** for labelling: each carries an id, a class, and `aria-label` or `aria-labelledby`; headings inside count toward depth.
5. **Spans do not nest.** A styled span contains text and simple inline elements; a link inside a span is text only. This keeps the round trip to Word and InDesign character styles lossless.
6. **Flat chapter hierarchy is a profile option.** Chapters may sit directly under `body` beside parts, with the nav nesting them under parts, or nest inside parts in content.
7. **Boxed-matter labels follow a generator and are unique per document.** The profile names the generator (for example title plus a chapter-scoped sequence).
8. **`lang` and `dir` on inline text** where the language or direction changes; a right-to-left run is followed by a left-to-right mark where needed.
9. **Neutral base names.** Base names are the domain's words or the public vocabulary's terms. House preferences (the kinds of box a house uses, its contents item classes, its visual table classes) are house classes layered by the profile.
10. **A generic reference scheme** for numerically indexed content (§5) is part of the base vocabulary, with the Bible as one scheme.

The principles that are properties of a profile are checked whenever a profile is validated (`profile-format.md` §3.7); those that are properties of a document are assertions in the base (`profile-format.md` §3.6) and run on every document.

## 2. Style names: feature, role and modifier

A style name is three parts held as data in the profile:

| Part | Meaning | Examples |
|---|---|---|
| feature | the apparatus or section kind the paragraph belongs to | Chapter, Box, Figure, Note, Index, Table |
| role | the paragraph's or run's role within the feature | Title, Subtitle, Text, Text First, Caption, Source, Entry 1 |
| modifier | a variation that a pass adds or an editor chooses | First, Break, Sub, Sub Sub, Continued |

The profile generates each carrier's spelling and parses it back:

| Carrier | Spelling | Example |
|---|---|---|
| Word style name | feature, role and modifier separated by spaces | `Box Text First` |
| InDesign style name | identical to the Word name (style groups by the house's choice, encoded by the exporter) | `Box Text First` |
| XHTML class | role and modifier hyphenated, lower case; the feature is the enclosing element's class, not repeated | `aside.box > p.text-first` |
| CSS selector | nesting | `aside.box p.text-first` |
| Section code (where a house uses codes) | the feature as the code name, the role implied by position | `<box Tip>` … `</box>` |

The InDesign name of an inline style is its Word name too, so each entry has one style name; a house whose InDesign template says `Italic` for `Emphasis` patches the style rather than the profile.

**Marking sections.** Two approaches are primary and equal; the profile does not record which a house uses. An entry of kind `section` is marked in a manuscript by either, its opening paragraph's style or a code named by the entry's `name`, and the converter recognises both, and the fallback below, in any document:

- **Composed section styles.** The first paragraph's style opens the section: `Chapter Title`, `Part Title`, `Box Title`, `Preface Title`. Every paragraph style is `{Feature} {Style}` with the identical name in Word and InDesign.
- **Section codes.** A code in its own paragraph, styled `Section`, opens and closes each section and box: `<chapter 1>`, `<part One>`, `<box Case Study>` … `</box>`; figures and tables carry a numbered code at the start of the caption (`<Figure 3.2>`, `<Table 1>`). Unnested sections are not closed; nested ones are; end codes carry no attributes; the words "Part", "Chapter", "Figure" are generated; production notes in `[! !]` survive to the audit.

**The fallback.** Word's own section breaks and outline levels (a paragraph's outline level, set by the heading styles), the only approach that works on an untemplated manuscript. The converter reads all three into the same canonical XML.

The style names, section codes and InDesign names of every entry are in the profile and in the generated [`conversion-spec.md`](conversion-spec.md).

## 3. Why some entries are shaped as they are

- **Generated text is generated.** The label and ordinal of a title or caption, the contents and the lists of figures and tables, the index lists, the skip link before a table and a hand-set legal number are written by the tooling from the content, never typed, so a renumbering or a new edition cannot leave them stale. A list of figures or tables is required once numbered items exist, and is mirrored in the navigation document.
- **The print page marker comes back from print.** A `pagebreak` is produced by the return path from the typeset pages, not typed in a manuscript, because only the typeset book knows where its pages break.
- **The landmarks and page-list navs are the navigation document's.** They are generated into the navigation document and never appear in a content document.
- **Boxed matter is one element.** The base gives boxed matter one element, `aside`, with a kind drawn from the public vocabulary (`tip`, `notice`, `warning`, the pedagogical kinds of the SSV); a house adds its own kinds (a worked example, a checklist) as house classes with their own styles. The `sidebar` and `complementary` pair is set by the profile, and only where current public guidance recommends it for boxed matter, since a reading system announces it.
- **A figure holds one image; a table has a figure of its own.** A table is never inside a figure of class `figure`: its caption, wrapper and data stay together in a `table` figure, so the data table is read as a table and not as an image.
- **A long description follows its figure.** `details` comes immediately after the figure it describes, the figure points at it with `aria-details`, and it never holds a data table.
- **A URL's text is a span inside its link,** so a long URL can break; a URL the house does not link (a host it blocks, an address given for print) is `url-no-link`.
- **Cross-references point at the container,** the section or figure, not the heading inside it, and index locators carry no role.
- **An equation is MathML,** the source of every rendering: MathML in the EPUB, an image with its alternative text where a reading system lacks MathML, an anchored image in InDesign with the MathML kept beside it ([`extensions.md`](extensions.md) §8).
- **Left to house profiles until a house needs them in the base:** the composed table-appearance classes (`shade-even top left`, principle 2) and a chapter epigraph inside a `blockquote`.

## 4. Prohibited in the base

The `style` element and attribute (beyond the documented head exception); the `title` attribute; `h7` and beyond; `hidden` on a nav; named character entities other than the XML five; ligature code points; `table` inside a `figure` of class `figure`; `details` containing a data table; a one-child `header`; nested styled spans.

## 5. The reference scheme for numerically indexed content

Many texts are addressed by a numeric hierarchy that runs across the structural one: Bible verses within chapters within books; Stephanus pages and sections for Plato; Bekker numbers for Aristotle; book and line for epic; chapter and section for legal and patristic texts. The base vocabulary carries one generic mechanism for this, and a vertical profile names its scheme.

| Construct | Meaning | Constraints |
|---|---|---|
| `bps:scheme` (profile data) | a reference scheme: its name, its levels (for example work, book, chapter, verse), the datatype of each level, the separators of its canonical string form, and its alias tables by language and house style | one or more schemes per title; the canonical string form is built from scheme-neutral identifiers, never from a translation's display names |
| `bps:milestone` | an empty element marking where a numbered unit starts (and, where units can end mid-paragraph, where it ends) | the unit's canonical address as `ref`; a `role` of `start`, `end` or `number-only`; may appear anywhere in flow content, because units cross paragraph and line boundaries |
| `bps:unit` | a container form for schemes whose units never cross structure (a numbered section, a Bekker section) | an address as `ref`; equivalent to a start and end milestone pair |
| `bps:ref` with `scheme` | a reference-addressed link: a range or list of addresses in one scheme, resolved per text and edition at build to the milestones it covers | distinct from `ref` by id; whole-token matching of addresses; a parse result with candidates and errors is recorded when the reference came from prose |
| alias tables (profile data) | per language and house style: canonical identifier, titles, abbreviations, recognition patterns | a vendor's own numbering or id scheme is a separate mapping, never the identity |
| versification or numbering data (profile data) | the counts per level per edition (chapters per book, verses per chapter, titles as unit 0) taken from a public source | validation of every address against it; splits per edition recorded |

The generic shape covers Bible references (the double hierarchy of book, chapter and verse against book, section and paragraph), classical paginations and section numbers, and legal or liturgical numbering, with one reference datatype, one parser design and one set of checks: every address resolves to milestones that exist, in a scheme the profile names.
