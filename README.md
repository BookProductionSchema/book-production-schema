# The Book Production Schema

An open schema for book production, maintained by Kruxia at bookproductionschema.org.

The Book Production Schema (BPS) is a house-profile system for publishers: a base profile that names the parts of a book and their semantics, a grammar (RELAX NG and Schematron) that validates the canonical XML, a master stylesheet, Word and InDesign templates whose style names come from the profile, the base audit section (checks, severities, the per-tool map) with public citations, and vendor rendering targets held as dated data. A publisher's own standard is a house profile that extends the base. Everything here is complete as it stands and is read and checked with public tools: the grammar with Jing, the Schematron with SchXslt2 and Saxon-HE, a built EPUB with EPUBCheck and Ace, the stylesheet with a Sass compiler, hashes with `sha256sum`. Any tooling that reads these files may implement the standard.

## Layout

```
profiles/base/               base.yaml, versioned; CHANGELOG
profiles/releases/           each released profile, every reference pinned, named by its content
                             address
profiles/profile.schema.json the JSON Schema of a profile document
profiles/book-production-press/  the demonstration house profile (Book Production Press, the
                             standard's own imprint; its specimen is under exemplar/)
grammar/                     base.rnc (hand-written, with include points), classes.rnc and
                             schematron/base.sch (generated), package.rnc
css/                         base.scss and its partials, the compiled base.css, fonts.css and the
                             fonts
templates/word/              the skeleton, the generated bps-base.dotx and its style manifest
templates/indesign/          the base .indt and its IDML style manifest (not yet published)
checks/                      the check catalogue: one folder per check id with its specification and
                             its failing and passing fixtures; conformance is defined here, and any
                             implementation may implement it
targets/                     vendor rendering targets (kindle.yaml first): downgrade rules citing
                             each vendor's guidelines, each dated
certifiers/                  layers for a certifier's requirements beyond the public specifications
docs/                        the profile format, the package, the vocabulary's principles and the
                             extensions (by hand); the field reference, schema pages, vocabulary
                             reference, conversion specification and editorial guide (generated)
skills/                      the agent skills: book-production-schema, the open skill, and one per
                             house (book-production-press), generated
exemplar/                    the specimens, the base's and each house's: a book generated from the
                             profile, using every entry, as a package, an EPUB and a Word
                             manuscript; the corpus they are set in and the media they embed
```

## Namespace

Production extensions live in `https://bookproductionschema.org/ns`, prefix `bps`, with no version in the URI.

## Licence

Apache License 2.0 (see `LICENSE`): the profiles, grammar, stylesheets, templates, targets and documentation may be used, modified and redistributed by anyone, with attribution and a patent grant. Apache 2.0 covers the whole repository, prose included (confirmed 2 November 2026); a dual licence with CC BY for the prose, as TEI uses, was considered and not taken for now.

## Status

`bps-base` 0.4.0 (November 2026), unreleased: the base profile, with its grammar, stylesheet, Word template and the 49 checks of its catalogue that can be audited on an EPUB, each specified in `checks/` with its repair; the house profile Book Production Press 0.2.0, which keeps what a plain nonfiction book needs of the base, with its grammar, stylesheet, Word templates, documents and skill; the open agent skill; and the exemplars, a specimen generated from each profile, whose EPUBs pass EPUBCheck, Ace and an audit under their profiles. The exemplar's ISBN is a test ISBN, its recordings are placeholders, and its voice and about-the-author text await review; `exemplar/README.md` lists what remains. The InDesign templates and the exemplar's typeset edition are not yet published. The changes are in `CHANGELOG.md` and `profiles/base/CHANGELOG.md`.

The files marked generated are generated from the profile they belong to, the base's or a house's, and name it in their first line; each release regenerates them.
