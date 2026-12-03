# The principles of the base vocabulary

*The rules the vocabulary of the base profile is built on: what every entry keeps, how a style name is formed, why some entries are shaped as they are, what the base prohibits, and how cross-references are made. The entries themselves are in `profiles/base/base.yaml`, the authority for every spelling; [`vocabulary-reference.md`](vocabulary-reference.md) and [`schema/`](schema/README.md) are generated from it. The `bps:` extensions are in [`extensions.md`](extensions.md).*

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
10. **A cross-reference is a link** to its target's `id`, with its text filled from the target (§5). The base has no reference scheme for numerically indexed content.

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
- **A page marker stands at the beginning of the page it names.** Its number is that of the page that is starting, and it stands before the first of that page's content: between two paragraphs, inside a paragraph where the page turns within one, and, where the page begins with a heading, before the heading, as the first thing in the heading's section, never inside the heading, where the number would be read as part of the section's name. The first page of a chapter is marked at the very start of the chapter. Two things follow, and they are the only exception to what an entry's `structure` says (`profile-format.md` §3.4): a section still opens with its heading, the page markers before the heading being passed over and nothing else; and a page marker may stand in any section, as its `header` and its heading do, whatever the section's `allowed` lists, since the print page falls where print puts it. (DAISY Accessible Publishing Knowledge Base, "Page Break Markers", <https://kb.daisy.org/publishing/docs/navigation/pagebreaks.html>: "The page number always reflects the page that is starting"; "page break markers are always placed at the start of the page's content"; "do not put page breaks inside headings … Put the page break number before the heading tag.")
- **The landmarks and page-list navs are the navigation document's.** They are generated into the navigation document and never appear in a content document.
- **Boxed matter is one element.** The base gives boxed matter one element, `aside`, and one entry, `aside.box`. Every kind of box is a house's entry, with its own class and styles: the kinds the public vocabulary names (`tip`, `notice`, `warning`, the pedagogical kinds of the SSV), with the `epub:type` it gives them, and a house's own (a worked example, a checklist). The `sidebar` and `complementary` pair is set by the profile, and only where current public guidance recommends it for boxed matter, since a reading system announces it.
- **A figure holds one image; a table has a figure of its own.** A table is never inside a figure of class `figure`: its caption, wrapper and data stay together in a `table` figure, so the data table is read as a table and not as an image.
- **A caption is its paragraphs, and its title is marked in it.** A `figcaption` holds the caption as paragraphs, each a `p`, and never words of its own beside them, so a caption of one paragraph and a caption of three are the same thing and a second paragraph needs no other style. The label and the number are generated at the head of the first paragraph. The title follows them, marked by a character style (`Caption Title`, `span.title`), and the caption's other words follow the title in the same paragraph; a caption need have no title. Whether the title is run in or set on a line of its own is a house's design, made in its stylesheet and at typesetting from the same markup, and is not something a manuscript says. A list of illustrations or of tables lists a caption by its label, its number and its marked title; a caption with no title marked is listed by its first paragraph whole. A note under a figure or a table (`Figure Note`, `Table Note`) is the figure's or the table's own footnote: it is no part of the caption and is not in the lists.
- **A long description follows its figure.** `details` comes immediately after the figure it describes, the figure points at it with `aria-details`, and it never holds a data table.
- **A URL's text is a span inside its link,** so a long URL can break; a URL a house does not link (a host it blocks, an address given for print) is an entry of the house's own.
- **Cross-references point at the container,** the section or figure, not the heading inside it, and index locators carry no role.
- **An equation is MathML,** the source of every rendering: MathML in the EPUB, an image with its alternative text where a reading system lacks MathML, an anchored image in InDesign with the MathML kept beside it ([`extensions.md`](extensions.md) §8).
- **Two epigraphs, two entries.** The book's epigraph is a page of the front matter, `epigraph-page`, a section; a chapter's epigraph is `epigraph`, a `blockquote` under the chapter title, inferred from the run of its members' styles as every group is. Both carry `epub:type="epigraph"` and `role="doc-epigraph"`; they are two entries because they are set differently and marked differently, and one style name means one thing.
- **Left to house profiles until a house needs them in the base:** the composed table-appearance classes (`shade-even top left`, principle 2).

## 4. Prohibited in the base

The `style` element and attribute (beyond the documented head exception); the `title` attribute; `h7` and beyond; `hidden` on a nav; named character entities other than the XML five; ligature code points; `table` inside a `figure` of class `figure`; `details` containing a data table; a one-child `header`; nested styled spans.

## 5. Cross-references, and numerically indexed content

A cross-reference is a link to its target by `id` whose text is filled from the target: its title, its number or its page (`extensions.md` §5). The target is any element with an `id`, or, where the target is a point and not an element, an anchor: the empty `span.anchor`, which carries its `id` and no content. The target exists, as for every link.

Many texts are addressed by a numeric hierarchy that runs across the structural one: Bible verses within chapters within books; Stephanus pages and sections for Plato; Bekker numbers for Aristotle; book and line for epic; chapter and section for legal and patristic texts. The base has no reference scheme for them in this release: no attribute states a unit's address, and no reference names its target by address or by range. A house whose texts are addressed this way marks its units with its own entries (a verse number as a character style, an anchor where a unit starts) and refers to them by link.
