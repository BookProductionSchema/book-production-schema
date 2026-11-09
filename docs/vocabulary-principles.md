# The principles of the base vocabulary

*The rules the vocabulary of the base profile is built on: what every entry keeps, how a style name is formed, why some entries are shaped as they are, what the base prohibits, and the reference scheme for numerically indexed content. The entries themselves are in `profiles/base/base.yaml`, the authority for every spelling; [`vocabulary-reference.md`](vocabulary-reference.md) and [`schema/`](schema/README.md) are generated from it. The `bps:` extensions are in [`extensions.md`](extensions.md).*

The base vocabulary names the parts of a book, gives each its meaning (`epub:type` and `role`), its structural constraints, and the Word and InDesign style names the base uses. It is designed from the structure of a book and from the public vocabularies (the EPUB Structural Semantics Vocabulary, SSV; DPUB-ARIA 1.1; WAI-ARIA 1.2), not from any house's list; where a house arrived at the same name, that is the domain speaking. A house's own names appear in the base only as examples of what a profile must be able to express.

## 1. Principles

1. **Heading element is outline depth; heading class is the editor's choice.** The element (`h1` to `h6`) is the depth of the enclosing `section`, `nav` and `aside` elements, never stated; the class is the `heading` entry the editor chose (`title`, or one of `head-a` to `head-d`), which a section admits through its `structure.heading`. A heading at a depth greater than six is a `p` with the heading class and `role="heading"` with `aria-level`.
2. **Ordered-token class patterns.** A composed class is a fixed-order group of tokens (`shade-even top left`), so that one class maps one to one to one Word style and one InDesign style, and the grammar can state it as a pattern.
3. **`header` only when the section head has more than one element.** A lone title stands by itself; `header` wraps title plus subtitle, authors or a part contents list.
4. **`nav` and `aside` are sections** for labelling: each carries an id, a class, and `aria-label` or `aria-labelledby`; headings inside count toward depth.
5. **Character styles do not nest.** An element that carries a character style holds no other element that carries one, whether it is a classed `span` or a native element (`i`, `b`, `sup`, `sub`, `cite`); a combination a house needs, bold italic or bold small capitals, is a character style of its own. Spans that carry no style may group: a title's `number` holds its `label` and `ordinal`. A link carries no style and may hold styled text. This keeps the round trip to Word and InDesign character styles lossless.
6. **Flat chapter hierarchy is a profile option.** Chapters may sit directly under `body` beside parts, with the nav nesting them under parts, or nest inside parts in content.
7. **Boxed-matter labels follow a generator and are unique per document.** The profile names the generator (for example title plus a chapter-scoped sequence).
8. **`lang` and `dir` on inline text** where the language or direction changes; a right-to-left run is followed by a left-to-right mark where needed. They are attributes of the run, stated on whichever element holds it (`<i lang="fr">`), and never character styles of their own, so that no style is duplicated for a language or a direction; a run with no character style takes a plain `span`.
9. **Neutral base names.** Base names are the domain's words or the public vocabulary's terms. House preferences (the kinds of box a house uses, its contents item classes, its visual table classes) are house classes layered by the profile.
10. **A generic reference scheme** for numerically indexed content (§5) is part of the base vocabulary, with the Bible as one scheme.

The principles that are properties of a profile are checked whenever a profile is validated (`profile-format.md` §3.8); those that are properties of a document are assertions in the base (`profile-format.md` §3.7) and run on every document.

## 2. Style names: feature, role and modifier

A style name is three parts held as data in the profile, and the three are not stated in one place (`profile-format.md` §3.1):

| Part | Where it is stated | Meaning | Examples |
|---|---|---|---|
| feature | on the container entry, as `style.feature` | the apparatus or section kind the paragraph belongs to | Chapter, Box, Figure, Index, Table |
| role | on the member entry, as `style.role` | the paragraph's or run's role within the feature | Title, Subtitle, Text, Caption, Source, Entry |
| modifier | on the member entry, as `style.modifier` | a variation that a pass adds or an editor chooses | First, Break, Continued, `'2'` for a list's second level |

A member names its container by `within`, and each carrier's spelling is composed from the parts:

| Carrier | Spelling | Example |
|---|---|---|
| Word style name | the container's feature, then the member's role and modifier, separated by spaces | `Box Text First` |
| InDesign style name | the same, unless the member's style states `indesign` as a whole name of its own (as `word` does for Word) | `Box Text First` |
| XHTML class | role and modifier hyphenated, lower case; the feature is the container element itself, not repeated | `p.text-first` within `aside.box` |
| CSS selector | the container's selector, then the member's | `aside.box p.text-first` |
| Section code (where a house uses codes) | the container entry's name as the code name, the role implied by position | `<box Tip>` … `</box>` |

A container (a `section`, a `group` or an `object`) has no style of its own: a section is opened by its heading entry's style, its code or a break, and a caption is a paragraph entry within its object. Headings are `heading` entries with a paragraph style and an outline level; lists state a paragraph style per level in `levels`.

**Marking a feature in a manuscript.** Two ways are primary and equal, and the profile does not record which a house uses (`profile-format.md` §3.2): by composed style names, where a feature opens with its first member's style and closes at the first paragraph not in its styles, or by codes around the feature in paragraphs of the `Section` style (`<chapter 1>`, `<box Case Study>` … `</box>`) with generic member styles inside. Figures and tables carry a numbered code at the start of the caption (`<Figure 3.2>`, `<Table 1>`); the words "Part", "Chapter", "Figure" are generated. Behind both is Word's own structure, section breaks and the outline levels of headings, the only way an untemplated manuscript is read; a code takes precedence over a composed style, and a composed style over a break. Sections nest by the outline levels of their headings in sequence (`profile-format.md` §3.1), and lists by their list levels, which are a system of their own.

The style names, section codes and InDesign names of every entry are in the profile and in the generated [`conversion-spec.md`](conversion-spec.md).

## 3. Why some entries are shaped as they are

- **Generated text is generated.** The label and ordinal of a title or caption, the contents and the lists of figures and tables, the index lists, the skip link before a table and a hand-set legal number are written by the tooling from the content, never typed, so a renumbering or a new edition cannot leave them stale. A list of figures or tables is required once numbered items exist, and is mirrored in the navigation document.
- **The print page marker comes back from print.** A `pagebreak` is produced by the return path from the typeset pages, not typed in a manuscript, because only the typeset book knows where its pages break.
- **The landmarks and page-list navs are the navigation document's.** They are generated into the navigation document and never appear in a content document.
- **Boxed matter is one element.** The base gives boxed matter one element, `aside`, and one entry, `aside.box`. Every kind of box is a house's entry, with its own class and styles: the kinds the public vocabulary names (`tip`, `notice`, `warning`, the pedagogical kinds of the SSV), with the `epub:type` it gives them, and a house's own (a worked example, a checklist). The `sidebar` and `complementary` pair is set by the profile, and only where current public guidance recommends it for boxed matter, since a reading system announces it.
- **A figure holds one image; a table has a figure of its own.** A table is never inside a figure of class `figure`: its caption, wrapper and data stay together in a `table` figure, so the data table is read as a table and not as an image.
- **A long description follows its figure.** `details` comes immediately after the figure it describes, the figure points at it with `aria-details`, and it never holds a data table.
- **A URL's text is a span inside its link,** so a long URL can break; a URL a house does not link (a host it blocks, an address given for print) is an entry of the house's own.
- **Cross-references point at the container,** the section or figure, not the heading inside it, and index locators carry no role.
- **An equation is MathML,** the source of every rendering: MathML in the EPUB, an image with its alternative text where a reading system lacks MathML, an anchored image in InDesign with the MathML kept beside it ([`extensions.md`](extensions.md) §8).
- **Two epigraphs, two entries.** The book's epigraph is a page of the front matter, `epigraph-page`, a section; a chapter's epigraph is `epigraph`, a `blockquote` under the chapter title, inferred from the run of its members' styles as every group is. Both carry `epub:type="epigraph"` and `role="doc-epigraph"`; they are two entries because they are set differently and marked differently, and one style name means one thing.
- **Left to house profiles until a house needs them in the base:** the composed table-appearance classes (`shade-even top left`, principle 2).

## 4. Prohibited in the base

The `style` element and attribute (beyond the documented head exception); the `title` attribute; `h7` and beyond; `hidden` on a nav; named character entities other than the XML five; ligature code points; `table` inside a `figure` of class `figure`; `details` containing a data table; a one-child `header`; nested styled spans.

## 5. The reference scheme for numerically indexed content

Many texts are addressed by a numeric hierarchy that runs across the structural one: Bible verses within chapters within books; Stephanus pages and sections for Plato; Bekker numbers for Aristotle; book and line for epic; chapter and section for legal and patristic texts. The base vocabulary carries one generic mechanism for this, and a vertical profile names its scheme.

| Construct | Meaning | Constraints |
|---|---|---|
| `bps:scheme` (profile data) | a reference scheme: its name, its levels (for example work, book, chapter, verse), the datatype of each level, the separators of its canonical string form, and its alias tables by language and house style | one or more schemes per title; the canonical string form is built from scheme-neutral identifiers, never from a translation's display names |
| `bps:unit` on an element with content | a numbered unit that never crosses structure (a numbered section, a Bekker section, a verse that is one paragraph): the unit is the element's content | the unit's canonical address as the attribute's value; `bps:scheme` beside it where a title has more than one scheme; one address to an element |
| `bps:unit` on an anchor | a point in the scheme, and with `bps:role` the place a unit that crosses structure starts or ends, because such units cross paragraph and line boundaries | the anchor is the empty `span.anchor`, with its `id`, and may stand anywhere in flow content; a `bps:role` of `start` or `end`; a start has its end later in the same document, at an anchor of the same address and scheme; a unit that would cross from one document into the next ends at the end of the first and starts again, with the same address, at the beginning of the next, so that each document is whole |
| a cross-reference to a unit | a link to the unit's element or anchor by its `id`, its text filled from the target (`extensions.md` §5) | the target exists, as for every link; a reference that names its target by address or range, not by `id`, is not yet in the base |
| alias tables (profile data) | per language and house style: canonical identifier, titles, abbreviations, recognition patterns | a vendor's own numbering or id scheme is a separate mapping, never the identity |
| versification or numbering data (profile data) | the counts per level per edition (chapters per book, verses per chapter, titles as unit 0) taken from a public source | validation of every address against it; splits per edition recorded |

The generic shape covers Bible references (the double hierarchy of book, chapter and verse against book, section and paragraph), classical paginations and section numbers, and legal or liturgical numbering, with one address form and one set of checks: a scheme and a role stand beside an address, a role is an anchor's, and a unit that starts ends.
