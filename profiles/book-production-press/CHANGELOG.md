# Book Production Press changelog

## 0.2.0 (unreleased)

The house complete, for its one title, the exemplar.

- **The entry format revised with the base** (7 November 2026): the house's thirteen entries become seventeen in the new shape, with `listing-caption`, `conformance-title`, `advanced-title` and `specimen-title` as caption and heading entries, `specification-excerpt` a `group` carrying `cite: true`, and the `Specification Excerpt` shortcut now `Specification Text`. The house inherits the base's bold and italic shortcuts. The exemplar is now the house's specimen, `exemplar/book-production-press/` in the standard, generated from the resolved profile over Moxon's *Mechanick Exercises* and using every entry; the documentation book it replaces is to be written by hand. Package hash of the specimen: `f9f02d5d6baa7539ac303acf29e8f8601c6cc4015f8d17b0f73547ba9f9244f1`.
- **Extends bps-base 0.4.0** and keeps every base entry, so that its one book uses the whole standard. The base's removal of `weight` changes the house's content address with it.
- **Vocabulary**: thirteen house entries for a technical book: `code-listing`, `listing`, `code-inline`, `code-name`, `code-path`, `term`, `specification-excerpt` with `specification-text`, `conformance` with `conformance-text`, `advanced` with `advanced-text`, and `specimen`.
- **Rules**: `bpp.listing.language`, `bpp.listing.structure` and `bpp.specification.cited`, citing the house's style guide (`README.md`).
- **Metadata**: the publisher and the Apache 2.0 rights statement required; the house's accessibility summary and hazard by patch.
- **Judgement**: `cover.alt` raised to a failure; the landmarks must name the contents, the body and the index. An image over Apple Books' pixel limit (`fig.image.pixels`) must be reviewed. So must a table over Kindle's published table limits (`table.as-text`).
- **Conditions**: the edition `edition-1`.
- **Grammar**: `grammar/house.rnc`, the house's `pre`, `code` and `dfn` in place of the base's empty include point, named by `grammar.house` with its hash; `grammar/classes.rnc` and `grammar/schematron/house.sch` generated for the resolved profile.
- **Stylesheet and fonts**: `css/house.scss` compiles the base's partials under the house's settings (`css/house/_settings.scss`: line 1.35, measure 33em, a monospace stack, a specimen rule, a margin mark) with partials for the house's entries (`_code`, `_terms`, `_specification`, `_conformance`, `_advanced`, `_specimen`), to the complete `css/house.css` (`book-production-press.css 0.2.0 2026-11-03`). `css/fonts.css` declares the base's two families and Source Code Pro, whose four WOFF2 files and licence are in `css/fonts/`. `stylesheets.house` and `.fonts` name them with their hashes. The README's "The house's look" gives the reason for each setting.
- **Word templates**: `templates.word` names `templates/word/book-production-press.dotx`, generated from the standard's saved skeleton with every style of the resolved profile, and lists five keyboard shortcuts for `Code Listing`, `Code`, `Code Name`, `Term` and `Specification Excerpt`: Ctrl+Alt+Shift on Windows and Command+Option+Shift on a Mac, with P, C, N, T and X. They are written as Word's key map into `book-production-press-windows.dotx` and `book-production-press-mac.dotx`; `templates/word/manifest.yaml` lists the styles and the shortcuts, and `templates/word/README.md` tells an editor which template to use.
- **Documents**: `docs/` holds the house's schema pages (one per entry of the resolved profile, 218, and an index), conversion specification, vocabulary reference and editorial guide, generated from the resolved profile. The editorial guide is complete: the house's own text, written by hand in `editorial-guide/` (how the house marks sections and conditional content; its notes and queries; what not to type; its index entries; its code listings, terms, excerpts and conformance statements), is placed in it.
- **The exemplar**: the documentation of the standard as a book under this house, `exemplar/package/` in the standard's root, using every entry of the resolved profile. Its package hash at this release is `1d071d0fe79f5b0bf62d63d203251f102cdce0f5feb56fe322e03fe31ecfbfc3` (`docs/package.md`).

## 0.1.0 (1 November 2026, not released)

The first draft: four entries, the publisher, and placeholders for the stylesheet and the template.
