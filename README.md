# The Book Production Schema

An open schema for book production, maintained by Kruxia at `bookproductionschema.org`.

The Book Production Schema (BPS) is a house-profile system for publishers: a base profile that names the parts of a book and their semantics, a grammar (RELAX NG and Schematron) that validates the canonical XML, a master stylesheet, Word and InDesign templates whose style names come from the profile, the base audit section (checks, severities, the per-tool map) with public citations, and vendor rendering targets held as dated data. A publisher's own standard is a house profile that extends the base. Kruxia Production is the reference implementation; a publisher may run any tooling that reads these files.

## Layout

```
profiles/base/               base.yaml, versioned; CHANGELOG
profiles/book-production-press/  the demonstration house profile (Book Production Press, the standard's own imprint; its one title is the exemplar)
grammar/                     base.rnc (hand-written, with include points), classes.rnc and schematron/base.sch (generated), package.rnc
css/                         base.scss and its partials, the compiled base.css, fonts.css and the fonts
templates/word/              the skeleton, the generated bps-base.dotx and its style manifest
templates/indesign/          the base .indt and its IDML style manifest (M4)
checks/                      the check catalogue (D39): one folder per check id with its specification and its failing and passing fixtures; conformance is defined here, and any implementation may implement it
targets/                     vendor rendering targets (kindle.yaml first): downgrade rules citing each vendor's guidelines, each dated
docs/                        the profile format and the package (by hand); the field reference, schema pages, vocabulary reference, conversion specification and editorial guide (generated)
justfile                     a maintainer's convenience: `just regenerate` and `just check` with kruxia-production's `pubstandard` beside this repository; nothing here is needed to use the standard
exemplar/                    the open-access exemplar title: manuscript, canonical XML package, EPUB, ICML, PDF, reports
```

## Namespace

Production extensions live in `https://bookproductionschema.org/ns`, prefix `bps`, with no version in the URI.

## Licence

Apache License 2.0 (see `LICENSE`): the profiles, grammar, stylesheets, templates, targets and documentation may be used, modified and redistributed by anyone, with attribution and a patent grant. Apache 2.0 for the whole repository, prose included, is the decision (D8, confirmed 2 November 2026); a dual licence with CC BY for the prose, as TEI uses, was considered and not taken for now.

## Status

M0 (November 2026): repository skeleton and first profile drafts. The base profile, grammar and templates are built in M1 to M3 of the Kruxia Production engineering plan.
