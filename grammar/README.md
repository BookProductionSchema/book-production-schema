# grammar

The base grammar of a content document: a RELAX NG compact schema for the strict XHTML subset the base allows, with Schematron for everything a grammar cannot state (D41).

| File | Written | What it says |
|---|---|---|
| `base.rnc` | by hand | what may contain what: the frame, sections, blocks, tables, inline content. Attributes are the few the vocabulary needs, each on the elements that carry them: `id`, `lang`, `dir` and the `bps:` attributes everywhere; `epub:type` and `role` on the elements the vocabulary gives a meaning; `aria-label` and `aria-labelledby` on sections, asides, navs and quotations; `aria-details` on a figure; `aria-level` on a paragraph standing as a deep heading |
| `classes.rnc` | generated | one class-choice pattern per element (`bps.class.p = "text" \| "text-first" \| …`), from the profile's vocabulary; and for every entry with `structure.allowed_children` its own content model (`bps.entry.copyright`), offered per container element as `bps.specific.section` |
| `house.rnc` | by hand | the include point for a house's own elements; empty in the base. A house that adds XHTML elements names its own `house.rnc` in its profile (`grammar.house`), and a validation under that house composes the base's `base.rnc`, `bps.rnc` and `package.rnc` with the house's `house.rnc` and its generated `classes.rnc` and Schematron, which live under `profiles/<house>/grammar/` (`profiles/book-production-press/grammar/` is the example) |
| `bps.rnc` | by hand | the Book Production Schema extension namespace in content documents (`kruxia-production/docs/knowledge/extensions.md`) |
| `schematron/base.sch` | generated | one pattern per rule: a rule for each `meaning` and `structure` field of each entry (`vocab.<entry>.<aspect>`) and one for each assertion in the profile, each with its id, its severity as `role`, its citation and catalogue check as properties |

The generated files name the profile they come from in their first line. They are committed and complete as they stand: generating them from the profile is how Kruxia maintains them (D44), and `just regenerate` in this repository does it with `kruxia-production` beside it; a fork may maintain them by any means. `kruxia-production`'s tests fail when a committed file is out of date with the profile.

**Validating a document.** `pubcli validate <package-dir> --profile profiles/base/base.yaml -o <out>` runs Jing over `base.rnc` and the compiled Schematron (SchXslt2 on Saxon-HE) in the `kruxia/xmltools` image and writes the findings, each with its rule id, file, line and XPath, to `stage.json` in `<out>`. A grammar violation is `struct.grammar`; a Schematron finding carries its rule's id. The same tools can be run by hand:

```sh
jing -c grammar/base.rnc chapter.xhtml
saxon -xsl:schxslt2/transpile.xsl -s:grammar/schematron/base.sch -o:base.xsl
saxon -xsl:base.xsl -s:chapter.xhtml -o:chapter.svrl
```

**Validating under a house.** `pubcli validate <package-dir> --profile profiles/book-production-press/book-production-press.yaml -o <out>` composes the house's grammar in its work directory as above and runs the same tools once over every document. The house's `classes.rnc` and `schematron/house.sch` are generated for its resolved profile, the base's entries and rules included, so they stand in for the base's rather than adding to them.

Content documents are validated after XInclude resolution. XPath in the profile's assertions binds `h` to XHTML (`docs/profile-format.md` §3.6).
