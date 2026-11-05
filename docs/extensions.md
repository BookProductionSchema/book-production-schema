# The BPS production extensions

*The production extensions of the canonical XML: what each is for, how it renders in EPUB and InDesign, what carries it in ICML, and the rules every extension follows. The grammar of the extensions a content document may carry is `grammar/bps.rnc`; the vocabulary they extend is `profiles/base/base.yaml`, with its principles in [`vocabulary-principles.md`](vocabulary-principles.md).*

The canonical XML is the house grammar's XHTML plus a small set of production-only extensions in the Book Production Schema namespace, `https://bookproductionschema.org/ns`, prefix `bps`, with no version in the URI. The extensions cover what publishing needs that XHTML, EPUB and OPF do not provide. Every extension has a defined rendering in EPUB (as the audit sees it), a rendering in InDesign, and a **carrier in ICML**: Condition, Footnote, CrossReferenceSource, Bookmark, Note or Label. InDesign Notes are the invisible carrier of production markup: they travel with the text, InDesign never interprets them, and production systems that round-trip books through InDesign have converged on them.

`bps:` markup is written by the tooling that converts and exports a book: the converter, the normaliser's passes, the exporters and importers. Editors and typesetters work in their tools' native features; a house's typed codes or InDesign Notes are inputs the tooling reads, not the authoring form of `bps:`. The "Written by" column of each table names the stage of that tooling that writes the extension.

## 1. Root and provenance

| Extension | Purpose | Attributes | EPUB rendering | InDesign rendering | ICML carrier | Written by |
|---|---|---|---|---|---|---|
| `bps:version` on the root | the extension vocabulary version the document uses | version string | none (metadata) | none | Note on the first story | converter |
| `bps:src` on the root | which manuscript file and version a document came from | path, content hash, revision | `dc:source`-style metadata where the profile wants it | none | Note | converter |
| `bps:unit` on sections, asides, figures, tables, notes | the unit key: the stable identity a unit keeps through every output and back | an opaque key, unique across the title | the element's `id` | hyperlink destination named by the key; the structure Note (§4) | Note and destination | normaliser |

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
| `bps:cond` on any element | the element appears only under the named conditions | a space-separated token list | each rendering declares the conditions it satisfies and drops what it does not, keeping any anchors inside dropped text | InDesign Conditions named by the token; content excluded from the current edition is wrapped whole in a Note so a returned story is still complete | Condition; Note for excluded content | converter (from a house's marking), normaliser |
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
4. Content excluded from the current edition travels in the ICML as a Note (§4) so the returned story is complete and the import does not see a deletion.
5. The audit checks that every `cond` group within a unit covers the edition set or declares which editions it omits, and that the conditions visible at export agree with the edition exported.

## 4. Embedded identity for the return path

The exporter writes each unit's key and structure into non-printing InDesign Notes in a reserved syntax, and every anchor as a hyperlink destination, so the typeset document can be read back as the source with no positional or textual matching. Production systems have used the technique for whole books and for index entries and anchors.

**The reserved form (proposal, for review).** A Note's text is one element in a double-brace syntax, `{{bps <kind> key="value" …}}` … `{{/bps <kind>}}`, which InDesign never interprets. The kinds are `unit`, `cond`, `xe`, `image`, `page` and `include`.

```
{{bps unit key="ch03-s02" element="section" class="chapter" id="ch03" title="…"}}
…typeset text…
{{/bps unit}}
```

- `{{bps unit …}}` opens a unit and carries its key, its element and class, its id, and any `bps:` attributes (numbering, placement) the typeset text cannot carry; `{{/bps unit}}` closes it. Attributes are quoted; the syntax is the same for every unit kind.
- `{{bps cond tokens="…"}} … {{/bps cond}}` wraps content excluded from the current edition, so the returned story is complete.
- `{{bps xe text="…" sub="…" sort="…" index="…"}}` is an index entry marker (§5, `bps:index-entry`).
- `{{bps image src="…" alt="…" placement="…"}}` is the image placeholder Note.
- `{{bps page n="iv"}}` is the page Note a script writes at the first insertion point of each frame, when a house uses the scripted page map; one per page after de-duplication.
- `{{bps include src="…"}}` marks where an included story belongs.
- Anchors (`id` on any element) become `HyperlinkTextDestination` objects named by the id, so cross-references and page-list anchors survive and come back by name.

**Labels as the alternative carrier.** InDesign Labels (`insertLabel` / `extractLabel`), carried in IDML as key-value pairs, can hold the unit key and the MathML of an equation beside human-readable Note text, with no risk of an editor altering them in InCopy. Identity may ride in the Note text, in a Label, or both; the importer's check that the Notes came back intact applies either way.

**The export manifest.** Every export writes a manifest of the units and anchors it emitted, by key, with hashes; the import counts the returned Notes and destinations against it and refuses when one is missing or damaged.

## 5. Cross-references and generated lists

| Extension | Purpose | Attributes | EPUB rendering | InDesign rendering | ICML carrier | Written by |
|---|---|---|---|---|---|---|
| `bps:ref` | a cross-reference resolved by target after the numbering pass: "see Figure 3.2", "Chapter 7", a page | `target` (id); `format` (`text`, `number`, `page`); `scheme` for a reference-addressed link (`vocabulary-principles.md` §5) | a hyperlink with generated text; `page` format omitted | `CrossReferenceSource` with a format definition and a placeholder, updated after placement | CrossReferenceSource | converter (from Word `REF`, `PAGEREF`), normaliser |
| `bps:field` | a generated list: contents, list of figures, list of tables, index | `kind` (`toc`, `loi`, `lot`, `index`); `depth`; `scope` | the generated nav and content | generated as styled paragraphs with hyperlinks, or placed as a static list | paragraphs | normaliser; the converter recognises Word-generated lists and replaces them |
| `bps:index-entry` | an index marker carried from the manuscript | the Word XE switches as attributes: `text`, `sub` (`:` subentry), `sort` (`;` sort key), `bold`, `italic`, `range-start`, `range-end`, `see`, `see-also`, `index` (which index), `yomi` | the index generated from the entries; locators are page markers in print and section or figure labels in digital | the index generated as paragraphs; the native indexer only as a per-house option | Note (`{{bps xe …}}`) | converter |
| `bps:number` and `bps:ordinal` attributes | the materialised numbers of chapters, sections, figures, tables, equations, problems, footnotes and list items, each with its scope | `scope`, `value`, `label` | the label and ordinal spans | the label and ordinal text | text | normaliser (the numbering pass) |

## 6. Pages, placement and typesetting intent

| Extension | Purpose | Attributes | EPUB rendering | InDesign rendering | ICML carrier | Written by |
|---|---|---|---|---|---|---|
| `bps:page` | the print page marker: the typeset page number, distinct from the page-break hint | `n` (the folio) | `span[@epub:type="pagebreak"][@role="doc-pagebreak"][@aria-label=n]` with an id | not emitted on export; produced by the return path from the print PDF (first) or the page Notes | none (an import product) | importer, page-map pass |
| `bps:page-break`, `bps:column-break`, `bps:section-break` | typesetting intent: force a new page, column or section, with the break type | `kind` (`next`, `odd`, `even`, `continuous`) | ignored or mapped to CSS | InDesign paragraph start attributes and section breaks | paragraph attributes | converter (from Word section breaks and page breaks) |
| `bps:keep` | keep-with-next and keep-together intent | `with-next`, `together` | CSS `break-inside: avoid` where a target honours it | `KeepWithNext`, `KeepLinesTogether` | paragraph attributes | converter; deferred in the base |
| `bps:tab` | a tab with alignment, including indent-to-here and right-indent tabs | `align` (`left`, `right`, `center`, `decimal`, `here`) | a space or CSS | the InDesign tab or special character | character | converter |
| production characters as elements: `bps:nbsp`, `bps:thinsp`, `bps:hairsp`, `bps:ensp`, `bps:emsp`, `bps:figsp`, `bps:nnbsp`, `bps:zwsp`, `bps:shy`, `bps:nbhy`, `bps:line-break` | special spaces, discretionary and non-breaking hyphens, zero-width space, a forced line break, which InDesign import normalises away if left as characters | none | the Unicode character, or omitted where a reading system mishandles it (per target) | the InDesign special character | character | converter, normaliser |
| `bps:image` attributes on `img`: `width-physical`, `placement` | the physical width as the invariant from which pixels are derived per output; a placement code for art set by hand | `width-physical` (mm or in); `placement` | pixels derived from the physical width and the target | a placement Note; anchored frames through the scripting component | Note (`{{bps image …}}`) | converter, normaliser |
| `bps:include` | a book assembled from chapter files; a story produced after typesetting (figures, sidebars) pulled into the flow for digital | `src` (file and optional fragment); `cond` | resolved at build | resolved at export | the included story | normaliser |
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

## 9. Exercises and apparatus

| Extension | Purpose | Attributes | EPUB rendering | InDesign rendering | ICML carrier | Written by |
|---|---|---|---|---|---|---|
| `bps:exercise`, `bps:solution` | paired question and answer with ids and symmetric links; answers relocated per book type; numbering scope per container | `id`, `pair`, `scope` | sections and links | sections and cross-references | Note and CrossReferenceSource | converter, normaliser |

## 10. Rules that apply to every extension

- Every `bps:` attribute and element has a rendering in both outputs or an explicit "ignored" in one; nothing is silently dropped.
- Any `bps:` attribute an output cannot carry is folded into a carrier (a Note, a Label, a condition) rather than lost, so the return path restores it.
- The audit checks the extensions as it sees them in EPUB, never the `bps:` form itself; the `bps:` form is validated on ingest by the grammar.
- A house profile may add `bps:` tokens (conditions, placement codes, box kinds) but not elements; new elements enter through the base.
