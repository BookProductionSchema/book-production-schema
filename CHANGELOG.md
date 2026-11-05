# Changelog

All notable changes to the Book Production Schema. The base profile is versioned here; a house profile pins the base version it extends by hash.

## Unreleased

- The standard stands alone: no file names a tool, repository or plan of its maintainer; a document that says how to do something states the requirement or names a public tool. The repository has no build file; the generated files name the profile they are generated from.
- `docs/vocabulary-principles.md` (the vocabulary's principles, style names, prohibitions and reference scheme) and `docs/extensions.md` (the `bps:` production extensions) join the documents.
- `profiles/profile.schema.json`, the JSON Schema of a profile document; the profiles name it in their first line for editors that validate YAML.

## bps-base 0.2.0 (2 November 2026)

- The base profile complete, with its grammar, Schematron, stylesheet, Word template, check catalogue, generated documents and open agent skill: `profiles/base/CHANGELOG.md`.

## 1 November 2026

- Repository skeleton; first drafts of `profiles/base/base.yaml` and the Book Production Press house profile.
