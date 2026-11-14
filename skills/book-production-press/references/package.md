<!-- Generated from book-production-press 0.2.0 and the standard's `docs/package.md`; regenerate, do not edit. -->

# The package

*A publication in the Book Production Schema is one package: a control file plus the content documents and assets it lists, hashed as a whole. The grammar of the control file is `grammar/package.rnc`; the content documents follow `grammar/base.rnc`.*

## 1. The parts

```
package.xml              the control file
text/ch01.xhtml          content documents, XHTML in the base grammar
text/ch01-s1.xhtml       a document included by another (XInclude)
css/base.css             the stylesheets the documents link
images/figure-1.png      the assets
```

A content document is XHTML with its document-level metadata in `head` (`title`, `meta charset`, the stylesheet `link`). Book-level metadata is in the control file only, so it is stated once.

## 2. The control file

`package.xml` is in the Book Production Schema namespace and has the shape of the EPUB package document, so that the EPUB build derives the OPF from it:

```xml
<package xmlns="https://bookproductionschema.org/ns" xmlns:dc="http://purl.org/dc/elements/1.1/"
         version="0.2" unique-identifier="pub-id" xml:lang="en">
  <metadata>
    <dc:identifier id="pub-id">urn:uuid:…</dc:identifier>
    <dc:title>…</dc:title>
    <dc:language>en</dc:language>
    <meta property="dcterms:modified">2026-11-02T00:00:00Z</meta>
    <meta property="schema:accessMode">textual</meta>
    …
  </metadata>
  <profile name="bps-base" version="0.2.0" hash="…"/>
  <manifest>
    <item id="ch01" href="text/ch01.xhtml" media-type="application/xhtml+xml" sha256="…"/>
    <item id="css" href="css/base.css" media-type="text/css" sha256="…"/>
  </manifest>
  <spine>
    <itemref idref="ch01"/>
  </spine>
</package>
```

| Part | What it holds |
|---|---|
| `metadata` | Dublin Core elements, `meta` properties and `link`s, as in EPUB 3.3; governed by the profile's metadata policy (`profile-format.md` §4), the same policy the audit applies to the built OPF, so a finding about metadata is the same finding before and after the build |
| `profile` | the profile the package was authored under: its name and version, its content address once released, and `edition`, the edition of the house's this book is, where the house has editions: one of the profile's conditions of kind `edition`. A rendering declares the book's edition beside its medium, so what is conditioned on that edition is in it, and another edition's content is not (`extensions.md` §3.1) |
| `manifest` | every file of the package except the control file, each with an id, a path relative to the package root, a media type and the SHA-256 of its bytes |
| `spine` | the content documents in reading order, by manifest id; an included document is in the manifest and not in the spine |

The hashes are written by the tooling (the converter, the build), never by hand.

## 3. Includes

A content document may include another with XInclude (`<xi:include href="ch01-s1.xhtml"/>`, namespace `http://www.w3.org/2001/XInclude`), the `href` relative to the including file. The included document's root element (a `section`, say) takes the include's place. Includes nest; a document that includes itself, directly or not, is an error. An include is how a book is assembled from chapter files and how a story produced after typesetting, a figure or a sidebar, is pulled into the digital flow; an `xi:include` may carry `bps:cond` ([`extensions.md`](extensions.md) §3) like any element, so such a story is included under the conditions that want it. There is no include of the standard's own. Validation sees the documents with their includes resolved, and an include that cannot be resolved is a failure (`pkg.xinclude.resolved`) naming the including file and line. Only `href` is supported.

## 4. The package hash

The package hash is the SHA-256 of the RFC 8785 canonical JSON of the list of `{ path, media_type, sha256 }` for every manifest item and for the control file itself (media type `application/vnd.bookproductionschema.package+xml`), in path order. Any change to any file, the control file's metadata included, changes the package hash, and the hash is reproducible from the files and their media types alone. A record names a package by this hash.

## 5. What a package check finds

| Rule | What it means |
|---|---|
| `pkg.manifest.missing` | a manifest item names a file that does not exist |
| `pkg.manifest.hash` | a file's hash is not the manifest's (failure), or the manifest states none (warning) |
| `pkg.manifest.unlisted` | a file is in the package and not in the manifest |
| `pkg.manifest.duplicate` | an id or a path is listed twice |
| `pkg.spine.reference` | the spine is empty, refers to an id not in the manifest, or to an item that is not a content document |
| `pkg.metadata.identifier` | `unique-identifier` does not name a `dc:identifier`'s id |
| `pkg.metadata.required`, `pkg.metadata.prohibited` | the profile's metadata policy, rule by rule, with each rule's id and citation |
| `struct.grammar` | the control file does not follow `grammar/package.rnc`, or a content document does not follow `grammar/base.rnc` |

A package check that follows this document runs every rule above but `struct.grammar` and reports the package hash; a file's hash is its `sha256sum` (or `shasum -a 256`). The grammar is checked with Jing: `jing -c grammar/package.rnc package.xml` for the control file, and `jing -c grammar/base.rnc` over each content document in the spine, its XIncludes expanded first.
