# Changelog

All notable changes to the Book Production Schema. The base profile is versioned here; a house profile pins the base version it extends by hash.

## Unreleased

- **The profile format revised** (7 November 2026): the vocabulary entry restated as `within`, `xhtml`, `style`, `structure` and `levels` with `heading` and `group` kinds, value sets and namespaces at the top level, `assertions` for `asserts`, `*_disabled` for `*_removed` (kept in the resolved profile), `windows`/`mac` shortcuts the base now states, `package.xml` for `book.xml`, and `since` and `weight` dropped; `docs/profile-format.md` is rewritten to it, `docs/vocabulary-principles.md` §2 and `docs/extensions.md` (production characters as characters, `bps:include` and the exercise extension dropped, conditions carried as InDesign Conditions, Notes the identity carrier of the first release) follow. The base and house profiles, grammar, Schematron, templates, documents and skills are regenerated; the exemplar's XHTML is rewritten to the collapsed lists and the single index entry class, and its text awaits replacement by the generated specimen. The bps-base 0.2.0 release is withdrawn from `profiles/releases/`, since a profile in the former format cannot be read by this version.
- The standard stands alone: no file names a tool, repository or plan of its maintainer; a document that says how to do something states the requirement or names a public tool. The repository has no build file; the generated files name the profile they are generated from.
- `docs/vocabulary-principles.md` (the vocabulary's principles, style names, prohibitions and reference scheme) and `docs/extensions.md` (the `bps:` production extensions) join the documents.
- `profiles/profile.schema.json`, the JSON Schema of a profile document; the profiles name it in their first line for editors that validate YAML.
- **Taking an id out of a union set.** The profile format gains `audit.determination.must_review_removed` and `audit.override_vocabulary_removed`, each an optional list of ids. Resolution takes the union of the parent's set and the child's, then removes what the child's removal list names; removing an id the parent's resolved set lacks is an error, and so is naming one id both in a set and in its removal list. Layers follow the same rule. The lists are consumed by resolution, so no resolved profile carries them and every existing content address is unchanged: the base, Book Production Press and every release in `profiles/releases/` resolve to the hashes they had (`profile-format.md` §8). The exemplar says so in chapters 3 and 10, and records the documents' new hashes.
- **No `weight`.** The profile format drops `weight` from vocabulary entries, checks, `vocabulary_patches` and `check_patches`: it was stated "for measurement" and nothing read it, and it returns with the design that reads it. `profile-format.md` §3.4 says which findings an entry's `severity` covers.
- **The ISBN policy under `extends`.** The merge table in `profile-format.md` §8 gains its row for `audit.determination.isbn`: the child's when set, else the parent's. `required` is the default and counts as not set, so a child cannot make a parent's `optional` required again. No profile in the standard sets it, so no content address changes. The exemplar's chapter 3 says so and records the document's new hash; its package hash is `1d071d0fe79f5b0bf62d63d203251f102cdce0f5feb56fe322e03fe31ecfbfc3`.

## bps-base 0.2.0 (2 November 2026)

- The base profile complete, with its grammar, Schematron, stylesheet, Word template, check catalogue, generated documents and open agent skill: `profiles/base/CHANGELOG.md`.

## 1 November 2026

- Repository skeleton; first drafts of `profiles/base/base.yaml` and the Book Production Press house profile.
