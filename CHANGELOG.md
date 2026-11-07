# Changelog

All notable changes to the Book Production Schema. The base profile is versioned here; a house profile pins the base version it extends by hash.

## Unreleased

- The standard stands alone: no file names a tool, repository or plan of its maintainer; a document that says how to do something states the requirement or names a public tool. The repository has no build file; the generated files name the profile they are generated from.
- `docs/vocabulary-principles.md` (the vocabulary's principles, style names, prohibitions and reference scheme) and `docs/extensions.md` (the `bps:` production extensions) join the documents.
- `profiles/profile.schema.json`, the JSON Schema of a profile document; the profiles name it in their first line for editors that validate YAML.
- **Taking an id out of a union set.** The profile format gains `audit.determination.must_review_removed` and `audit.override_vocabulary_removed`, each an optional list of ids. Resolution takes the union of the parent's set and the child's, then removes what the child's removal list names; removing an id the parent's resolved set lacks is an error, and so is naming one id both in a set and in its removal list. Layers follow the same rule. The lists are consumed by resolution, so no resolved profile carries them and every existing content address is unchanged: the base, Book Production Press and every release in `profiles/releases/` resolve to the hashes they had (`profile-format.md` §8). The exemplar says so in chapters 3 and 10, and records the documents' new hashes.
- **No `weight`.** The profile format drops `weight` from vocabulary entries, checks, `vocabulary_patches` and `check_patches`: it was stated "for measurement" and nothing read it, and it returns with the design that reads it. `profile-format.md` §3.4 says which findings an entry's `severity` covers.
- **The ISBN policy under `extends`.** The merge table in `profile-format.md` §8 gains its row for `audit.determination.isbn`: the child's when set, else the parent's. `required` is the default and counts as not set, so a child cannot make a parent's `optional` required again. No profile in the standard sets it, so no content address changes. The exemplar's chapter 3 says so and records the document's new hash; its package hash is `e00cb6f90f0c399087ee944d8bb1a890e09ed9de7fa80c77b110b77ecad3fb35`.

## bps-base 0.2.0 (2 November 2026)

- The base profile complete, with its grammar, Schematron, stylesheet, Word template, check catalogue, generated documents and open agent skill: `profiles/base/CHANGELOG.md`.

## 1 November 2026

- Repository skeleton; first drafts of `profiles/base/base.yaml` and the Book Production Press house profile.
