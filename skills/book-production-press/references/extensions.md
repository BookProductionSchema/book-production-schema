<!-- Generated from book-production-press 0.2.0 and the standard's `grammar/bps.rnc`; regenerate, do not edit. -->

# The `bps:` extension namespace

The canonical XML is XHTML in the BPS vocabulary plus a small set of production extensions in the namespace `https://bookproductionschema.org/ns`, prefix `bps`. They carry what publishing needs that XHTML and EPUB do not: conditional content (`bps:cond`), the marks a converter keeps from Word (index entries, cross-references, comments and tracked changes) and the provenance of a document. Tooling writes them; an author or editor does not type them, and the EPUB a package builds to carries none of them. Each extension's purpose, renderings and rules are in the standard's `docs/extensions.md`.

The grammar that defines them, `grammar/bps.rnc`:

```rnc
# The Book Production Schema extension namespace in content documents, prefix bps,
# https://bookproductionschema.org/ns, no version in the URI. The extensions are written by
# the tooling that converts and exports a book, never typed by an editor; their renderings are
# in docs/extensions.md.
# What a content document may carry; extensions an output cannot carry travel in its carriers.

namespace bps = "https://bookproductionschema.org/ns"

# Attributes any element in the body may carry.
bps.attributes =
  attribute bps:cond { list { xsd:NCName+ } }?,
  attribute bps:condlink { list { xsd:NCName+ } }?,
  attribute bps:key { xsd:NCName }?,
  attribute bps:number { text }?,
  attribute bps:ordinal { text }?,
  attribute bps:scope { text }?,
  bps.layout.attributes

# What a manuscript states of the print layout (docs/extensions.md §6): an image's drawn size
# and the side it floats to, a table's columns' widths. Every length is in points. And what a
# typeset document states of it: a typesetting adjustment of a paragraph's style, in words.
bps.length = xsd:token { pattern = "[0-9]+(\.[0-9]+)?pt" }
bps.layout.attributes =
  attribute bps:width { bps.length }?,
  attribute bps:height { bps.length }?,
  attribute bps:placement { "left" | "right" }?,
  attribute bps:widths { list { bps.length+ } }?,
  attribute bps:adjust { xsd:token { minLength = "1" } }?

# Attributes of the root element: the vocabulary version and the manuscript a document came from.
bps.root.attributes =
  attribute bps:version { text }?,
  attribute bps:src { text }?

# A cross-reference (docs/extensions.md §5) is a link whose text is filled from its target: its
# title, its number or its page.
bps.format = attribute bps:format { "text" | "number" | "page" }

# Editorial provenance (docs/extensions.md §7): a comment and the run it is anchored to, and the
# attributes of a tracked change (XHTML's ins and del, in base.rnc). A comment stands where
# Word's comment reference does, after the run its bps:comment-ref holds; one with no
# bps:comment-ref is anchored at its place. Every rendering drops the comments and accepts the
# changes; a converter writes them from Word's comments and revisions, and a writer of Word
# manuscripts writes Word's from them.
bps.comment =
  element bps:comment {
    attr.id,
    attribute author { text }?,
    attribute date { xsd:dateTime }?,
    inline*
  }

bps.comment-ref =
  element bps:comment-ref {
    attribute target { xsd:NCName },
    inline*
  }

bps.revision.attributes =
  attribute bps:author { text }?,
  attribute bps:date { xsd:dateTime }?

# Typesetting intent carried from the manuscript (docs/extensions.md §6): a forced break of the
# page, the column or the section, with its type, and a tab. Each stands in the line where the
# manuscript has it, empty. A rendering that has no use for a break leaves it out, and renders a
# tab as a space.
bps.break.kind = attribute kind { "next" | "odd" | "even" | "continuous" }?
bps.hint =
  element bps:page-break { bps.break.kind }
  | element bps:column-break { bps.break.kind }
  | element bps:section-break { bps.break.kind }
  | element bps:tab { attribute align { "left" | "right" | "center" | "decimal" | "here" }? }
```
