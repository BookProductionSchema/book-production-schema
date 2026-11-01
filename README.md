# The Book Production Schema

An open schema for book production, maintained by Kruxia at `bookproductionschema.org`.

The Book Production Schema (BPS) is a house-profile system for publishers: a base profile that names the parts of a book and their semantics, a grammar (RELAX NG and Schematron) that validates the canonical XML, a master stylesheet, Word and InDesign templates whose style names come from the profile, the base audit section (checks, severities, the per-tool map) with public citations, and vendor rendering targets held as dated data. A publisher's own standard is a house profile that extends the base. Kruxia Production is the reference implementation; a publisher may run any tooling that reads these files.

## Layout

```
profiles/base/               base.yaml, versioned; CHANGELOG
profiles/book-production-press/  the demonstration house profile (Book Production Press, the standard's own imprint; its one title is the exemplar)
grammar/                     base .rnc (modular, with include points); Schematron per rule with citation and stable rule id
css/                         base.css, fonts
templates/word/              base .dotx and its style manifest
templates/indesign/          base .indt and its IDML style manifest (paragraph, character, object, table and cell styles)
checks/                      the check catalogue (D39): one folder per check id with its specification and its failing and passing fixtures; conformance is defined here, and any implementation may implement it
targets/                     vendor rendering targets (kindle.yaml first): downgrade rules citing each vendor's guidelines, each dated
docs/                        the public explanation, generated schema docs, conversion spec, editorial guide
exemplar/                    the open-access exemplar title: manuscript, canonical XML package, EPUB, ICML, PDF, reports
```

## Namespace

Production extensions live in `https://bookproductionschema.org/ns`, prefix `bps`, with no version in the URI.

## Licence

Apache License 2.0 (see `LICENSE`): the profiles, grammar, stylesheets, templates, targets and documentation may be used, modified and redistributed by anyone, with attribution and a patent grant. Choosing Apache 2.0 for the whole repository is a proposal recorded in the Kruxia decision register, pending confirmation; the licence is open either way.

## Status

M0 (November 2026): repository skeleton and first profile drafts. The base profile, grammar and templates are built in M1 to M3 of the Kruxia Production engineering plan.
