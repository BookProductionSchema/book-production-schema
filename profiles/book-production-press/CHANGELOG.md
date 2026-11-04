# Book Production Press changelog

## 0.2.0 (unreleased, M3)

The house complete, for its one title, the exemplar.

- **Extends bps-base 0.4.0** and keeps every base entry (M3 settled point 5).
- **Vocabulary**: thirteen house entries for a technical book: `code-listing`, `listing`, `code-inline`, `code-name`, `code-path`, `term`, `specification-excerpt` with `specification-text`, `conformance` with `conformance-text`, `advanced` with `advanced-text`, and `specimen`.
- **Rules**: `bpp.listing.language`, `bpp.listing.structure` and `bpp.specification.cited`, citing the house's style guide (`README.md`).
- **Metadata**: the publisher and the Apache 2.0 rights statement required; the house's accessibility summary and hazard by patch.
- **Judgement**: `cover.alt` raised to a failure; the landmarks must name the contents, the body and the index.
- **Conditions**: the edition `edition-1`.
- **Grammar** (M3-S02): `grammar/house.rnc`, the house's `pre`, `code` and `dfn` in place of the base's empty include point, named by `grammar.house` with its hash; `grammar/classes.rnc` and `grammar/schematron/house.sch` generated for the resolved profile.

## 0.1.0 (M0)

The first draft: four entries, the publisher, and placeholders for the stylesheet and the template.
