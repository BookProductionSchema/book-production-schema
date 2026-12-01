# grammar

The base grammar of a content document: a RELAX NG compact schema for the strict XHTML subset the base allows, with Schematron for everything a grammar cannot state.

| File | Written | What it says |
|---|---|---|
| `base.rnc` | by hand | what may contain what: the frame, sections, blocks, tables, inline content. Attributes are the few the vocabulary needs, each on the elements that carry them: `id`, `lang`, `dir` and the `bps:` attributes everywhere; `epub:type` and `role` on the elements the vocabulary gives a meaning; `aria-label` and `aria-labelledby` on sections, asides, navs and quotations; `aria-details` on a figure; `aria-level` on a paragraph standing as a deep heading |
| `classes.rnc` | generated | one class-choice pattern per element (`bps.class.p = "text" \| "text-first" \| …`), from the profile's vocabulary; and for every entry with `structure.allowed` its own content model (`bps.entry.copyright`), offered per container element as `bps.specific.section`; and the profile's print page marker (`bps.pagebreak`), which `base.rnc` takes before a section's heading and every section's own content model takes among its children (`docs/vocabulary-principles.md`) |
| `house.rnc` | by hand | the include point for a house's own elements; empty in the base. A house that adds XHTML elements names its own `house.rnc` in its profile (`grammar.house`), and a validation under that house composes the base's `base.rnc`, `bps.rnc` and `package.rnc` with the house's `house.rnc` and its generated `classes.rnc` and Schematron, which live under `profiles/<house>/grammar/`. A house that adds no element names none and has the generated two alone, composed with this file as it is (`profiles/book-production-press/grammar/` is the example) |
| `bps.rnc` | by hand | the Book Production Schema extension namespace in content documents ([`docs/extensions.md`](../docs/extensions.md)) |
| `schematron/base.sch` | generated | one pattern per rule: a rule for each attribute of `xhtml` and each `structure` field of each entry (`vocab.<entry>.<aspect>`) and one for each assertion in the profile, each with its id, its severity as `role`, its citation and catalogue check as properties |

The generated files name the profile they come from in their first line, and the next release regenerates them. They are committed and complete as they stand; a fork may maintain them by any means.

**Validating a document.** A content document is valid when Jing finds nothing against `base.rnc` and the Schematron, compiled with SchXslt2 and run with Saxon-HE, reports no failed assertion. A grammar violation is `struct.grammar`; a Schematron finding carries its rule's id, its severity as `role`, and its citation. With the public tools:

```sh
jing -c grammar/base.rnc chapter.xhtml
saxon -xsl:schxslt2/transpile.xsl -s:grammar/schematron/base.sch -o:base.xsl
saxon -xsl:base.xsl -s:chapter.xhtml -o:chapter.svrl
```

**Validating under a house.** A house's grammar is the base's `base.rnc`, `bps.rnc` and `package.rnc` in one directory with the house's own `house.rnc` (the base's, where the house names none) and `classes.rnc` from `profiles/<house>/grammar/`; Jing runs over that `base.rnc`, and the house's `schematron/house.sch` runs in place of the base's. The house skill carries the grammar composed this way, and its `scripts/validate.sh` runs the same tools over a package (`skills/book-production-press/` for Book Production Press). The house's `classes.rnc` and `schematron/house.sch` are generated for its resolved profile, the base's entries and rules included, so they stand in for the base's rather than adding to them.

Content documents are validated after XInclude resolution. XPath in the profile's assertions binds `h` to XHTML (`docs/profile-format.md` §3.6). The open agent skill's `skills/book-production-schema/scripts/validate.sh` runs all of this over a package.
