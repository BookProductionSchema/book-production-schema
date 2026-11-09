<!-- Generated from book-production-press 0.2.0 and the standard's `grammar/bps.rnc`; regenerate, do not edit. -->

# The `bps:` extension namespace

The canonical XML is XHTML in the BPS vocabulary plus a small set of production extensions in the namespace `https://bookproductionschema.org/ns`, prefix `bps`. They carry what publishing needs that XHTML and EPUB do not: conditional content (`bps:cond`), the reference scheme for numbered units, the marks a converter keeps from Word (index entries, cross-references, comments and tracked changes) and the provenance of a document. Tooling writes them; an author or editor does not type them, and the EPUB a package builds to carries none of them. Each extension's purpose, renderings and rules are in the standard's `docs/extensions.md`.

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
  attribute bps:unit { xsd:string { pattern = "\S+" } }?,
  attribute bps:scheme { xsd:NCName }?,
  attribute bps:number { text }?,
  attribute bps:ordinal { text }?,
  attribute bps:scope { text }?

# Attributes of the root element: the vocabulary version and the manuscript a document came from.
bps.root.attributes =
  attribute bps:version { text }?,
  attribute bps:src { text }?

# The reference scheme for numerically indexed content (docs/vocabulary-principles.md §5). A
# unit is stated by bps:unit, its address, one word with no spaces, with bps:scheme where a
# title has more than one scheme: on an element with content the unit is that content, and on an anchor it is a point,
# or with a role the place a unit that crosses structure starts or ends.
bps.role = attribute bps:role { "start" | "end" }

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
```
