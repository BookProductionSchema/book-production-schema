# The BPS production extensions

*The production extensions of the canonical XML: what each is for, how it renders in EPUB and InDesign, what carries it in ICML, and the rules every extension follows. The grammar of the extensions a content document may carry is `grammar/bps.rnc`; the vocabulary they extend is `profiles/base/base.yaml`, with its principles in [`vocabulary-principles.md`](vocabulary-principles.md).*

The canonical XML is the house grammar's XHTML plus a small set of production-only extensions in the Book Production Schema namespace, `https://bookproductionschema.org/ns`, prefix `bps`, with no version in the URI. The extensions cover what publishing needs that XHTML, EPUB and OPF do not provide. Every extension has a defined rendering in EPUB (as the audit sees it), a rendering in InDesign, and a **carrier in ICML**: Condition, Footnote, CrossReferenceSource, Bookmark, Note or Label. InDesign Notes are the invisible carrier of production markup: they travel with the text, InDesign never interprets them, and production systems that round-trip books through InDesign have converged on them.

`bps:` markup is written by the tooling that converts and exports a book: the converter, the normaliser's passes, the exporters and importers. Editors and typesetters work in their tools' native features; a house's typed codes or InDesign Notes are inputs the tooling reads, not the authoring form of `bps:`. The "Written by" column of each table names the stage of that tooling that writes the extension.

## 1. Root and provenance

| Extension | Purpose | Attributes | EPUB rendering | InDesign rendering | ICML carrier | Written by |
|---|---|---|---|---|---|---|
| `bps:version` on the root | the extension vocabulary version the document uses | version string | none (metadata) | none | Note on the first story | converter |
| `bps:src` on the root | which manuscript file and version a document came from | path, content hash, revision | `dc:source`-style metadata where the profile wants it | none | Note | converter |
| `bps:key` on sections, asides, figures, tables, notes | the key: the stable identity a unit keeps through every output and back | an opaque key, unique across the title | the element's `id` | hyperlink destination named by the key; the structure Note (§4) | Note and destination | normaliser |

## 2. Notes

| Extension | Purpose | Attributes | EPUB rendering | InDesign rendering | ICML carrier | Written by |
|---|---|---|---|---|---|---|
| `bps:footnote`, `bps:endnote` (inline note bodies) | notes authored in place, numbered and placed per output | `id`; `number` after the numbering pass | `aside[@epub:type="footnote"]` with the reference as `a[@role="doc-noteref"]` and a `doc-backlink`; or the endnote list | InDesign footnotes; or an endnotes section emulated by cross-references where the template needs it | Footnote; or Note plus CrossReferenceSource | converter (from Word footnotes and endnotes) |
| `bps:note-ref` inside a note body | where the number renders inside the body | none | the number | the number | inside the Footnote | converter |
| `bps:endnote-placement` | where the notes of a section are typeset: per chapter, in back matter; unplaced notes go to a separate notes story | `scope` | the collected notes section | the placement point or a sibling ICML | Note | converter or house profile |
| `bps:note-numbering` on a section | format, start and restart, taken from Word's own values | `format` (`decimal`, `lowerLetter`, `upperLetter`, `lowerRoman`, `upperRoman`, `chicago`); `start`; `restart` (`continuous`, `eachSect`, `eachPage`) | applied at build | applied at export | Note | converter |

## 3. Conditions

| Extension | Purpose | Attributes | EPUB rendering | InDesign rendering | ICML carrier | Written by |
|---|---|---|---|---|---|---|
| `bps:cond` on any element | the element appears only under the named conditions | a space-separated token list | each rendering declares the conditions it satisfies and drops what it does not, keeping any anchors inside dropped text | InDesign Conditions named by the token, which match the model exactly: content excluded from the current edition stays in the story under its Condition, hidden and never removed, and the IDML export shows every Condition, so a returned story is complete | Condition | converter (from a house's marking), normaliser |
| `bps:condlink` on `a` | the link is kept only under these conditions, its text always | a token list | the link unwrapped where the condition fails | the hyperlink removed, text kept | Condition on the hyperlink | converter |

### 3.1 The conditions token vocabulary (draft for review)

Three facets, each a closed set in the profile. A token is matched **whole, never by substring**: matched by substring, an edition token `uk` would also select `uk-large-print`. Output kinds (`epub`, `html`) are not a medium (`print`, `digital`), and Word and InDesign do not need different syntaxes; the facets below keep them apart and there is one syntax.

| Facet | Base tokens | Meaning | Example |
|---|---|---|---|
| medium | `print`, `digital` | the medium of the output; the only facet every house uses | a URL that appears only in digital; a page reference that appears only in print |
| edition | house-defined, declared in the profile (for example `student`, `instructor`; `us`, `uk`; a translation code) | an edition of the same content | a note that appears only in the instructor edition |
| target | `kindle`, `adobe`, `nook`, `kobo`, `app`, and house-defined | a rendering target | a workaround line only Kindle needs |

Rules:

1. A `bps:cond` value lists tokens from any facet; an element is kept when every facet it names has at least one token the rendering declares. Tokens within one facet are alternatives; facets combine as all-of.
2. A rendering declares the conditions it satisfies: the base EPUB declares `digital`; a Kindle rendering declares `digital kindle`; the ICML export for a print edition declares `print` plus the edition; a house's app export declares `digital app` plus the edition.
3. The Print and Digital pair is the example of the medium facet and the only pair the InDesign templates need as named Conditions by default; edition and target tokens become InDesign Conditions when a house uses them in print.
4. Content excluded from the current edition stays in the story under its InDesign Condition, hidden rather than removed, so the returned story is complete and the import does not see a deletion; the IDML export shows every Condition.
5. The audit checks that every `cond` group within a unit covers the edition set or declares which editions it omits, and that the conditions visible at export agree with the edition exported.

## 4. Embedded identity for the return path

The exporter writes each unit's key and structure into non-printing InDesign Notes in a reserved syntax, and every anchor as a hyperlink destination, so the typeset document can be read back as the source with no positional or textual matching. Production systems have used the technique for whole books and for index entries and anchors.

**The reserved form.** Notes are the identity carrier of the first release: the form is proven in production at one house over several years, and whether a later release carries identity in InDesign XML tags or hyperlink destinations instead, which editors cannot see or delete, is an open question with a spike to settle it. A Note's text is one code in a double-brace syntax, which InDesign never interprets:

```
{{bps <kind> name="value" name="value"}}     a start
{{/bps <kind>}}                              an end
```

- **One code is the whole of its Note's text**: a start or an end, with nothing before or after it but white space.
- **The kind** follows `bps` after white space, and is one of `unit`, `cond`, `xe`, `image`, `page` and `include`.
- **An attribute** is a name, `=`, and a value between straight double quotes. Attributes are parted by white space, in any order, and a name is stated once in a code. A name is a lower-case letter followed by lower-case letters, digits and hyphens.
- **In a value** `&` is written `&amp;` and `"` is written `&quot;`. A typographer's double quote (`“`, `”`, `„`, `‟`, `«`, `»`) and a control character are written as numeric character references (`&#x201C;`, `&#xA;`). A reader also takes `&lt;`, `&gt;`, `&apos;` and any numeric reference.
- **Straight quotes only.** A program that writes a code into a document switches the document's typographer's quotes off while it writes. No typographer's quote is ever written in a code, so one found in a code is damage, and is told from every other kind.
- **An end** states its kind and nothing else. A start that holds content is closed by the end of its kind. A start that marks a point has no end, and neither has a `unit`, which ends with its paragraph.

| Kind | What it carries | Attributes | Where it stands |
|---|---|---|---|
| `unit` | a unit's identity | `key`, the unit's key; `element` and `class`, what the unit is in the canonical XML, which the style it is set in need not then say; `hash`, the SHA-256 of the unit as the exported source holds it | at the first insertion point of the unit's paragraph. Inside a footnote, where InDesign allows no Note, a unit's Note stands immediately before the footnote, one for each of the footnote's paragraphs, in their order |
| `cond` | content of another edition, whole, where the carrier has no Condition to hold it under | `tokens`, the `bps:cond` token list | a start before the content and an end after it. In InDesign the content stays in the story under its Condition (§3), and no `cond` code is written |
| `xe` | an index entry, as data (§5, `bps:index-entry`) | `text`, `sub`, `sort`, `bold`, `italic`, `range-start`, `range-end`, `see`, `see-also`, `index`, `yomi` | at the entry's place in the text; a point |
| `image` | an image's place and its print layout, where a house prefers a Note to an anchored placeholder frame | `src`, `alt`, `placement`, `width`, `height` (§6) | at the image's place; a point |
| `page` | a page's folio | `n` | at the first insertion point of each frame of the page, written after pagination when a house uses the scripted page map; one for each page after de-duplication; a point |
| `include` | where a story made after typesetting belongs in the digital flow | `src` | a point |

```
{{bps unit key="ch03.12" element="p" class="text-first" hash="9f2c…"}}
{{bps xe text="Dressing-Block" sub="Carriage" index="general"}}
{{bps page n="iv"}}
```

**Units and their keys.** A unit is one paragraph of the canonical XML: an element whose content is inline alone (`p`, a heading, `dt`, `summary`, `pre`), or a run of inline content that stands directly in any other element (a list item's words beside the list the item holds, the words of a cell that holds no paragraph). A caption is its paragraphs, and each is a unit as any paragraph is. What stands between paragraphs and shows nothing, an anchor or a page marker, is no unit and belongs with the unit that follows it. A unit's key is unique across the title, is made from the unit's place and never from its text, and is the unit's identity within the one version of the source that was exported: an exporter may form it from the name of the content document and the unit's place among that document's units (`ch03.12`). A reader takes a key as it stands and finds it in the export manifest.

**Anchors.** An `id` on any element becomes a `HyperlinkTextDestination` object named by the id, so cross-references and the anchors that page markers are aligned to survive and come back by name. A print page marker itself is not exported (§6): the pages are the return path's to give.

**Damage.** A code that comes back is damaged when a typographer's quote stands in it; when it is cut short, at either end or inside a value; when its kind is none of the six; when it does not parse for any other reason; or, for a `unit`, when its key is one the export manifest does not hold. A reader reports each as the kind it is, with the unit where it can tell which, and never guesses at what a damaged code meant. A Note that is no code, one that neither begins `{{bps` or `{{/bps` nor ends `}}`, is a person's comment (§7).

**Labels as the alternative carrier.** InDesign Labels (`insertLabel` / `extractLabel`), carried in IDML as key-value pairs, can hold the unit key and the MathML of an equation beside human-readable Note text, with no risk of an editor altering them in InCopy. Identity may ride in the Note text, in a Label, or both; the importer's check that the Notes came back intact applies either way.

**The export manifest.** Every export writes a manifest beside its files: the title, the version of the source that was exported and its hash, the hash of the profile the export was made under, each file written with its hash, and each unit written, by its key, with the unit's hash and the destinations written with it. It holds no text of the book. The import counts the returned Notes and destinations against it, and refuses when a unit's Note is missing, damaged or doubled, and when the source has moved since the export.

## 5. Cross-references and generated lists

| Extension | Purpose | Attributes | EPUB rendering | InDesign rendering | ICML carrier | Written by |
|---|---|---|---|---|---|---|
| `bps:format` on a link | a cross-reference: a link whose text is filled from its target after the numbering pass, "see Figure 3.2", "Chapter 7", a page | `text`, `number` or `page`, on an `a` with an `href` to the target's `id` | the link as it stands, the attribute dropped | `CrossReferenceSource` with a format definition and a placeholder, updated after placement | CrossReferenceSource | converter (from Word `REF`, `PAGEREF`), normaliser |
| `bps:field` | a generated list: contents, list of figures, list of tables, index | `kind` (`toc`, `loi`, `lot`, `index`); `depth`; `scope` | the generated nav and content | generated as styled paragraphs with hyperlinks, or placed as a static list | paragraphs | normaliser; the converter recognises Word-generated lists and replaces them |
| `bps:index-entry` | an index marker carried from the manuscript | the Word XE switches as attributes: `text`, `sub` (`:` subentry), `sort` (`;` sort key), `bold`, `italic`, `range-start`, `range-end`, `see`, `see-also`, `index` (which index), `yomi` | the index generated from the entries; locators are page markers in print and section or figure labels in digital | the index generated as paragraphs; the native indexer only as a per-house option | Note (`{{bps xe …}}`) | converter |
| `bps:number` and `bps:ordinal` attributes | the materialised numbers of chapters, sections, figures, tables, equations, problems, footnotes and list items, each with its scope | `scope`, `value`, `label` | the label and ordinal spans | the label and ordinal text | text | normaliser (the numbering pass) |

## 6. Pages, placement and typesetting intent

| Extension | Purpose | Attributes | EPUB rendering | InDesign rendering | ICML carrier | Written by |
|---|---|---|---|---|---|---|
| `bps:page` | the print page marker: the typeset page number, distinct from the page-break hint. It stands at the beginning of the page it names, before the first of that page's content, and before a heading where the page begins with one (`vocabulary-principles.md`; DAISY Knowledge Base, navigation/pagebreaks) | `n` (the folio) | `span[@epub:type="pagebreak"][@role="doc-pagebreak"][@aria-label=n]` with an id | not emitted on export; produced by the return path from the print PDF (first) or the page Notes | none (an import product) | importer, page-map pass |
| `bps:page-break`, `bps:column-break`, `bps:section-break` | typesetting intent: force a new page, column or section, with the break type | `kind` (`next`, `odd`, `even`, `continuous`) | ignored or mapped to CSS | InDesign paragraph start attributes and section breaks | paragraph attributes | converter (from Word section breaks and page breaks) |
| `bps:keep` | keep-with-next and keep-together intent | `with-next`, `together` | CSS `break-inside: avoid` where a target honours it | `KeepWithNext`, `KeepLinesTogether` | paragraph attributes | converter; deferred in the base |
| `bps:tab` | a tab with alignment, including indent-to-here and right-indent tabs | `align` (`left`, `right`, `center`, `decimal`, `here`) | a space or CSS | the InDesign tab or special character | character | converter |
| production characters, no extension: the Unicode character itself, written as a numeric character reference where it is invisible (`&#x00A0;` no-break space, `&#x2009;` thin space, `&#x200A;` hair space, `&#x2002;` en space, `&#x2003;` em space, `&#x2007;` figure space, `&#x202F;` narrow no-break space, `&#x200B;` zero-width space, `&#x00AD;` soft hyphen, `&#x2011;` non-breaking hyphen); a forced line break is XHTML's `br` | special spaces, discretionary and non-breaking hyphens, the zero-width space and the forced line break are characters, and travel as characters; an element for each would break runs, searching and reading aloud for the sake of one importer | none | the character, or omitted where a reading system mishandles it (per target) | the InDesign special character: a conforming exporter maps each code point to InDesign's own before import normalises it away, and the importer maps it back | character | the author or converter; the exporter and importer map |
| `bps:width`, `bps:height` on `img` | the size an image is drawn at in print, where the manuscript draws it at a size other than its own (larger than its pixels, or out of their proportion); an image drawn at its own size, or fitted to the page in its own proportions, states none | a length in points (`144pt`) | ignored: the house stylesheet sizes images | the placed frame's size | Note (`{{bps image …}}`) | converter (from the drawing's extent) |
| `bps:placement` on `img` | the side of the text an image floats to in print | `left` or `right` | ignored, or the profile's entry that states the same placement (`image-left`, `image-right`), whose class the stylesheet floats | an anchored frame aligned to that side of the column, the text wrapping round it | Note (`{{bps image …}}`) | converter (from a floating drawing's alignment) |
| `bps:widths` on `table` | the widths of a table's columns in print, where the manuscript lays it out at fixed widths; a table fitted to its contents states none | a width in points for each column, in order, separated by spaces | ignored: the house stylesheet sets column widths | the columns' widths | table attributes | converter (from the table's grid) |
| `bps:adjust` on a paragraph | a typesetting adjustment of the paragraph's style, where the typeset document sets it in a variant of the style its entry maps to: the words that follow the style's name in the variant's (`Tight` for a paragraph set in `Text Tight`, a tighter `Text`). It says nothing of what the paragraph is, which its element and class say | the adjustment's words | ignored | the variant style, named for the entry's style and the adjustment | paragraph style name | importer (from the typeset document's paragraph style) |
| `bps:timestamp` | a visible build time on the digital copyright page, for support | none | text at build | a text variable | text variable | builder |

## 7. Editorial provenance

| Extension | Purpose | Attributes | EPUB rendering | InDesign rendering | ICML carrier | Written by |
|---|---|---|---|---|---|---|
| `bps:comment`, `bps:comment-ref` | an editorial comment and its anchor range: `bps:comment` stands where Word's comment reference does, its body inline; `bps:comment-ref` holds the run it is anchored to; a comment with no `bps:comment-ref` is anchored at its place (`grammar/bps.rnc`) | `bps:comment`: `id`, `author`, `date`; `bps:comment-ref`: `target`, the comment's id | omitted; the count reported as a finding | an InDesign Note where the house wants comments to travel; otherwise omitted | Note | converter (from Word comments); importer (from InDesign Notes that are not `bps` Notes) |
| `ins`, `del` (XHTML) with `bps:author`, `bps:date` | tracked changes, carried between formats and applied at rendering | `author`, `date` | changes accepted, counts reported; never refused, in a release rendering too | InDesign tracked changes where the carrier allows; otherwise applied | Change | converter (from Word revisions); importer (from InDesign Changes) |

## 8. Mathematics

| Extension | Purpose | Attributes | EPUB rendering | InDesign rendering | ICML carrier | Written by |
|---|---|---|---|---|---|---|
| MathML `math` (its own namespace) | an equation as source, from Word's native equations, MathType or LaTeX | `display`, `alttext`; `bps:number` after numbering | MathML in the base EPUB; a fallback image with `alt` in vendor renderings, with the renderer's metrics for size and baseline | an anchored SVG with its baseline offset set from the metrics and the MathML source and hash in the object's script label; or the plug-in path for a house that owns it | anchored object with Label | converter; renderer; exporter |

## 9. Rules that apply to every extension

- Every `bps:` attribute and element has a rendering in both outputs or an explicit "ignored" in one; nothing is silently dropped.
- Any `bps:` attribute an output cannot carry is folded into a carrier (a Note, a Label, a condition) rather than lost, so the return path restores it.
- The audit checks the extensions as it sees them in EPUB, never the `bps:` form itself; the `bps:` form is validated on ingest by the grammar.
- A house profile may add `bps:` tokens (conditions, placement codes, box kinds) but not `bps:` elements or attributes; new ones enter through the base, because the production namespace is the standard's. A house that needs elements or attributes of its own binds a namespace it owns in its profile (`profile-format.md` §5) and defines them in its house grammar.
