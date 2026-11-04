# The exemplar's twins through the API

Each of the house exemplar's 93 degraded twins (`just fixtures`, `fixtures/epub/exemplar-degraded/` in `kruxia-production`; M3-S10), submitted one at a time on 4 November 2026 through `POST /api/v1/submissions` with the test ISBN `9780000000019` under the house by name, `book-production-press` (resolved profile `ef75f5bf…`), with `just api` and `just worker` against the compose cluster (M3-S12). The rules are those the report clusters by; a row's own rule, or for `struct.section.labelled` and `struct.semantics.required` the generated rule it owns (`vocab.pagebreak.labelled`, `vocab.subtitle.meaning`), is among them for every twin.

The twins were made from the exemplar as it was packed before its last rebuild, which changed only the source hashes in seven documents' heads. The `cover.alt` twin is the one made after its degradation became an `alt` of "Cover" rather than an empty one, which `fig.img.alt` also reported, and was run then (submission `01a1a6abce95…`).

Determinations: 57 `failed`, 2 `conditional`, 33 `clean` (a warning or notice shown), 1 `error`.

| Row | Determination | Failures | Warnings | Notices | Rules reported |
|---|---|---|---|---|---|
| `av.audio.transcript` | failed | 2 | 1 | 0 | `ace.epub-type-has-matching-role`, `av.audio.transcript`, `av.transcript.pairing` |
| `av.transcript.pairing` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `av.transcript.pairing` |
| `av.video.captions` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `av.video.captions` |
| `bpp.listing.language` | clean | 0 | 2 | 0 | `ace.epub-type-has-matching-role`, `bpp.listing.language` |
| `bpp.listing.structure` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `bpp.listing.structure` |
| `bpp.specification.cited` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `bpp.specification.cited` |
| `cover.alt` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `cover.alt` |
| `cover.document` | failed | 2 | 1 | 0 | `ace.epub-type-has-matching-role`, `cover.document`, `vocab.cover-image.meaning` |
| `cover.dpi` | clean | 0 | 1 | 1 | `ace.epub-type-has-matching-role`, `cover.dpi` |
| `cover.format` | clean | 0 | 2 | 0 | `ace.epub-type-has-matching-role`, `cover.format` |
| `cover.manifest` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `cover.manifest` |
| `cover.pixels.max` | clean | 0 | 2 | 0 | `ace.epub-type-has-matching-role`, `cover.pixels.max` |
| `cover.pixels.min` | conditional | 0 | 2 | 0 | `ace.epub-type-has-matching-role`, `cover.pixels.min` |
| `css.identity` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `css.identity` |
| `css.inline` | failed | 3 | 1 | 0 | `ace.epub-type-has-matching-role`, `css.inline`, `struct.attributes.prohibited`, `struct.grammar` |
| `css.per-title` | clean | 0 | 1 | 1 | `ace.epub-type-has-matching-role`, `css.per-title` |
| `css.units` | clean | 0 | 2 | 1 | `ace.epub-type-has-matching-role`, `css.per-title`, `css.units` |
| `css.vendor-extra` | failed | 1 | 1 | 2 | `ace.epub-type-has-matching-role`, `css.per-title`, `css.vendor-extra` |
| `css.version-comment` | clean | 0 | 2 | 0 | `ace.epub-type-has-matching-role`, `css.version-comment` |
| `fig.details.no-table` | clean | 0 | 2 | 0 | `ace.epub-type-has-matching-role`, `fig.details.no-table` |
| `fig.details.pairing` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `fig.details.pairing` |
| `fig.figure.structure` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `fig.figure.structure` |
| `fig.image.dpi` | failed | 2 | 1 | 0 | `ace.epub-type-has-matching-role`, `epubcheck.PKG-021`, `fig.image.dpi` |
| `fig.image.format` | failed | 2 | 2 | 0 | `ace.epub-type-has-matching-role`, `epubcheck.OPF-029`, `epubcheck.PKG-022`, `fig.image.format` |
| `fig.image.mode` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `fig.image.mode` |
| `fig.image.pixels` | conditional | 0 | 2 | 0 | `ace.epub-type-has-matching-role`, `fig.image.pixels` |
| `fig.image.svg-fonts` | clean | 0 | 2 | 0 | `ace.epub-type-has-matching-role`, `fig.image.svg-fonts` |
| `fig.img.alt` | failed | 3 | 1 | 0 | `ace.epub-type-has-matching-role`, `ace.image-alt`, `fig.img.alt`, `pkg.metadata.claims-vs-findings` |
| `index.generated` | clean | 0 | 2 | 0 | `ace.epub-type-has-matching-role`, `index.generated` |
| `index.links` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `index.links` |
| `index.structure` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `index.structure` |
| `link.adjacent` | clean | 0 | 2 | 0 | `ace.epub-type-has-matching-role`, `link.adjacent` |
| `link.cross-reference.target` | clean | 0 | 2 | 0 | `ace.epub-type-has-matching-role`, `link.cross-reference.target` |
| `link.external.wrapped` | clean | 0 | 2 | 0 | `ace.epub-type-has-matching-role`, `link.external.wrapped` |
| `link.internal.resolve` | failed | 2 | 1 | 0 | `ace.epub-type-has-matching-role`, `epubcheck.RSC-012`, `link.internal.resolve` |
| `nav.backlinks` | clean | 0 | 2 | 0 | `ace.epub-type-has-matching-role`, `nav.backlinks` |
| `nav.landmarks.present` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `nav.landmarks.present` |
| `nav.loi-lot.required` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `nav.loi-lot.required` |
| `nav.pagelist.labels` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `nav.pagelist.labels` |
| `nav.pagelist.order` | clean | 0 | 25 | 0 | `ace.epub-type-has-matching-role`, `nav.pagelist.order` |
| `nav.pagelist.present` | failed | 2 | 1 | 0 | `ace.epub-pagelist-missing-pagebreak`, `ace.epub-type-has-matching-role`, `nav.pagelist.present` |
| `nav.toc.complete` | failed | 1 | 2 | 0 | `ace.epub-type-has-matching-role`, `nav.toc.complete`, `nav.toc.mirrors-interior` |
| `nav.toc.hidden` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `nav.toc.hidden` |
| `nav.toc.hierarchy` | failed | 1 | 3 | 0 | `ace.epub-toc-order`, `ace.epub-type-has-matching-role`, `epubcheck.NAV-011`, `nav.toc.hierarchy` |
| `nav.toc.mirrors-interior` | clean | 0 | 2 | 0 | `ace.epub-type-has-matching-role`, `nav.toc.mirrors-interior` |
| `nav.toc.present` | error | 3 | 0 | 0 | `epubcheck.OPF-096`, `epubcheck.RSC-005`, `nav.toc.present` |
| `nav.toc.targets` | failed | 3 | 1 | 0 | `ace.epub-toc-order`, `ace.epub-type-has-matching-role`, `epubcheck.RSC-012`, `nav.toc.targets` |
| `note.backlink` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `note.backlink` |
| `note.body.structure` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `note.body.structure` |
| `note.orphans` | failed | 1 | 2 | 0 | `ace.epub-type-has-matching-role`, `note.backlink`, `note.orphans` |
| `note.ref.role` | failed | 1 | 2 | 0 | `ace.epub-type-has-matching-role`, `note.ref.role` |
| `pkg.guide.consistent` | clean | 0 | 1 | 1 | `ace.epub-type-has-matching-role`, `pkg.guide.consistent` |
| `pkg.manifest.fonts` | clean | 0 | 3 | 0 | `ace.epub-type-has-matching-role`, `pkg.manifest.fonts` |
| `pkg.metadata.claims-vs-findings` | failed | 1 | 3 | 0 | `ace.epub-type-has-matching-role`, `pkg.metadata.claims-vs-findings`, `struct.whitespace-paragraph` |
| `pkg.metadata.conformsTo` | failed | 1 | 2 | 0 | `ace.epub-type-has-matching-role`, `ace.metadata-conformsto-invalid`, `pkg.metadata.conformsTo` |
| `pkg.metadata.date` | failed | 1 | 2 | 0 | `ace.epub-type-has-matching-role`, `epubcheck.RSC-005`, `pkg.metadata.date` |
| `pkg.metadata.identifier` | failed | 3 | 1 | 0 | `ace.epub-type-has-matching-role`, `epubcheck.OPF-030`, `epubcheck.RSC-005`, `pkg.metadata.identifier` |
| `pkg.metadata.language` | failed | 2 | 1 | 0 | `ace.epub-lang`, `ace.epub-type-has-matching-role`, `pkg.metadata.language` |
| `pkg.metadata.meta-property` | failed | 2 | 1 | 0 | `ace.epub-type-has-matching-role`, `epubcheck.OPF-027`, `pkg.metadata.meta-property` |
| `pkg.metadata.modified` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `pkg.metadata.modified` |
| `pkg.metadata.required` | failed | 2 | 1 | 0 | `ace.epub-type-has-matching-role`, `ace.metadata-accessmode`, `pkg.metadata.required` |
| `pkg.metadata.summary` | clean | 0 | 3 | 0 | `ace.epub-type-has-matching-role`, `pkg.metadata.required`, `pkg.metadata.summary` |
| `pkg.pagelist-source` | failed | 2 | 1 | 0 | `ace.epub-pagesource`, `ace.epub-type-has-matching-role`, `pkg.pagelist-source` |
| `pkg.spine.cover-first` | failed | 1 | 3 | 0 | `ace.epub-toc-order`, `ace.epub-type-has-matching-role`, `epubcheck.NAV-011`, `pkg.spine.cover-first` |
| `struct.aside.label-unique` | clean | 0 | 3 | 0 | `ace.epub-type-has-matching-role`, `struct.aside.label-unique` |
| `struct.attributes.prohibited` | failed | 2 | 1 | 0 | `ace.epub-type-has-matching-role`, `epubcheck.RSC-005`, `struct.attributes.prohibited` |
| `struct.dir` | clean | 0 | 2 | 0 | `ace.epub-type-has-matching-role`, `struct.dir` |
| `struct.entities` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `struct.entities` |
| `struct.frontmatter.order` | clean | 0 | 2 | 0 | `ace.epub-type-has-matching-role`, `struct.frontmatter.order` |
| `struct.grammar` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `struct.grammar` |
| `struct.heading.as-paragraph` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `struct.heading.as-paragraph` |
| `struct.heading.format` | clean | 0 | 2 | 0 | `ace.epub-type-has-matching-role`, `struct.heading.format` |
| `struct.heading.one-per-section` | clean | 0 | 2 | 0 | `ace.epub-type-has-matching-role`, `struct.heading.one-per-section` |
| `struct.heading.sequence` | failed | 1 | 2 | 0 | `ace.epub-type-has-matching-role`, `ace.heading-order`, `struct.heading.sequence` |
| `struct.ids.unique` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `struct.ids.unique` |
| `struct.lang.document` | failed | 2 | 1 | 0 | `ace.epub-type-has-matching-role`, `epubcheck.RSC-005`, `struct.lang.document` |
| `struct.lang.spans` | failed | 1 | 2 | 0 | `ace.epub-type-has-matching-role`, `epubcheck.RSC-005`, `struct.lang.spans` |
| `struct.list.as-divs` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `struct.list.as-divs` |
| `struct.scripts` | clean | 0 | 2 | 0 | `ace.epub-type-has-matching-role`, `struct.scripts` |
| `struct.section.labelled` | failed | 1 | 3 | 0 | `ace.epub-type-has-matching-role`, `ace.pagebreak-label`, `epubcheck.RSC-005`, `vocab.pagebreak.labelled` |
| `struct.semantics.prohibited` | failed | 1 | 2 | 1 | `ace.aria-allowed-role`, `ace.epub-type-has-matching-role`, `epubcheck.RSC-005`, `struct.semantics.prohibited` |
| `struct.semantics.required` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `vocab.subtitle.meaning` |
| `struct.spans.nesting` | clean | 0 | 2 | 0 | `ace.epub-type-has-matching-role`, `struct.spans.nesting` |
| `struct.title.matches` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `struct.title.matches` |
| `struct.whitespace-paragraph` | clean | 0 | 2 | 0 | `ace.epub-type-has-matching-role`, `struct.whitespace-paragraph` |
| `table.as-text` | clean | 0 | 1 | 1 | `ace.epub-type-has-matching-role`, `table.as-text` |
| `table.caption` | clean | 0 | 2 | 0 | `ace.epub-type-has-matching-role`, `table.caption` |
| `table.data-vs-layout` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `table.data-vs-layout` |
| `table.rowgroups` | clean | 0 | 2 | 0 | `ace.epub-type-has-matching-role`, `table.rowgroups` |
| `table.skip-link` | clean | 0 | 2 | 0 | `ace.epub-type-has-matching-role`, `table.skip-link` |
| `table.summary` | clean | 0 | 2 | 0 | `ace.epub-type-has-matching-role`, `table.summary` |
| `table.th.scope` | failed | 1 | 1 | 0 | `ace.epub-type-has-matching-role`, `table.th.scope` |
| `table.wrapper` | clean | 0 | 2 | 0 | `ace.epub-type-has-matching-role`, `table.wrapper` |
